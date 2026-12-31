;; -*- mode: scheme; -*-
;; Sensible OS live USB image.
;;
;; Build in CI with:
;;   guix system image --image-type=iso9660 --root=sensible-live.iso \
;;     .github/workflows/live-iso.scm
;;
;; The 'iso9660' image type builds a volatile live root (rootfs on top of a
;; compressed squashfs) with GRUB's hybrid BIOS/UEFI bootloader, so the ISO
;; boots straight into a usable Xfce desktop from USB -- no installer step.
;; Service list is deliberately minimal (no %desktop-services, which pulls
;; GNOME/GDM, CUPS, Sane and guix-artwork) to keep the image small enough for
;; GitHub's 2 GB release-asset limit and quick to build on hosted runners.

(use-modules (gnu)
             (gnu system)
             (gnu system file-systems)
             (gnu system install)      ; %installation-initrd-modules
             (gnu system nss)
             (srfi srfi-1))

(use-service-modules dbus desktop networking xorg)
(use-package-modules base certs curl fontutils fonts gnome version-control vim xfce)

(operating-system
  (host-name "sensible-live")
  (timezone "Asia/Dhaka")
  (locale "en_GB.utf8")
  (name-service-switch %mdns-host-lookup-nss)

  ;; USB/storage modules needed to boot the live root on lab hardware.
  (initrd-modules (%installation-initrd-modules))
  (kernel-arguments '("quiet"))

  ;; The iso9660 image builder replaces the root file system with a live
  ;; volatile one and switches to grub-mkrescue-bootloader (BIOS + UEFI).
  (bootloader (bootloader-configuration
                (bootloader grub-bootloader)
                (targets '("/dev/sda"))))

  (file-systems
   (append %base-live-file-systems
           (list %pseudo-terminal-file-system
                 %shared-memory-file-system
                 %efivars-file-system
                 %immutable-store)))

  (users (list (user-account
                 (name "guest")
                 (comment "Sensible OS Live")
                 (group "users")
                 (supplementary-groups '("wheel" "netdev" "audio" "video"))
                 (password ""))))

  ;; Allow the empty password for the live guest account (SLiM + Xfce).
  (pam-services (base-pam-services #:allow-empty-passwords? #t))

  (packages
   (append (list glibc               ; tzselect & co.
                 fontconfig font-dejavu font-gnu-unifont
                 git vim curl
                 xfce4-terminal)
           %base-packages))

  (services
   (append
    (list ;; Xfce desktop session: adds xfce to the system profile, where
          ;; SLiM's xinitrc finds share/xsessions/xfce.desktop.
          (service xfce-desktop-service-type)

          ;; Boot straight into the Xfce desktop as 'guest'.
          (service slim-service-type
                   (slim-configuration
                     (auto-login? #t)
                     (default-user "guest")))

          ;; Networking for a usable live session (wired + Wi-Fi).
          (service network-manager-service-type)
          (service wpa-supplicant-service-type)
          (simple-service 'network-manager-applet
                          profile-service-type
                          (list network-manager-applet))

          ;; Minimal desktop session support.
          (service polkit-service-type)
          polkit-wheel-service
          (service elogind-service-type)
          (service dbus-root-service-type)
          (service x11-socket-directory-service-type))
    %base-services)))
