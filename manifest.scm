(use-modules (guix profiles))

(concatenate-manifests
 (list (package->development-manifest (load "guix.scm"))
       (specifications->manifest '("guile-lsp-server"))))
