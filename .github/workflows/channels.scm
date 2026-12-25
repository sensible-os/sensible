(list (channel
        (name 'nonguix)
        (url "https://gitlab.com/nonguix/nonguix")
        (branch "master")
        (introduction
         (make-channel-introduction
          "897c1a470da759236cc11798f4e0a5f7d4d59fbc"
          (openpgp-fingerprint
           "2A39 3FFF 68F4 EF7A 3D29  12AF 6F51 20A0 22FB B2D5"))))
      (channel
        (name 'guix)
        (url "https://github.com/sensible-os/sensible.git")
        (branch "ai/main"))
      (channel
        (name 'sensible-packages)
        (url "https://github.com/sensible-os/sensible-packages")
        (branch "ai/main")))
