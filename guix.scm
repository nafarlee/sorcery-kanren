(use-modules (guix build-system guile)
             (guix gexp)
             (guix git-download)
             (guix hash)
             ((guix licenses) #:prefix license:)
             (guix packages)
             (gnu packages guile)
             (srfi srfi-13))

(define-public guile-faster-minikanren
  (let ((commit "a25c70209800ab781983ace5c6840784bb32b4da")
        (revision "0"))
    (package
      (name "guile-faster-minikanren")
      (version (git-version "0.0.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/michaelballantyne/faster-minikanren")
               (commit commit)))
         (file-name (git-file-name name commit))
         (sha256 (base32 "0fpdbiybw97raz3ak855i8fcbwbzjimg3pwgixcs5960gfi5r2b8"))
         (snippet
          '(begin
             (for-each (lambda (file)
                         (install-file file "modules/faster-minikanren"))
                       '("mk-vicare.scm" "mk.scm" "matche.scm" "mk-guile.scm"))))
         (modules '((guix build utils)))))
      (build-system guile-build-system)
      (arguments
       (list #:source-directory "modules"
             #:not-compiled-file-regexp "(mk-vicare|mk|matche)\\.scm$"))
      (propagated-inputs (list guile-3.0))
      (home-page "https://github.com/michaelballantyne/faster-minikanren")
      (synopsis "Fast miniKanren implementation for Guile")
      (description "This package provides faster-minikanren as the Guile module
                   (faster-minikanren mk-guile).  It supports unification, disequality, symbolo,
                   numbero, stringo, and absento constraints.")
      (license license:expat))))

(define (project-file? file stat)
  (and (not (vcs-file? file stat))
       (not (string=? (basename file) "guix.scm"))
       (not (string-suffix? ".go" file))))

(define-public sorcery-kanren
  (package
    (name "sorcery-kanren")
    (version "0.1.0")
    (source (local-file "." "sorcery-kanren-source"
                        #:recursive? #t
                        #:select? project-file?))
    (build-system guile-build-system)
    (arguments
     (list #:source-directory "src"))
    (native-inputs (list guile-3.0))
    (propagated-inputs (list guile-3.0 guile-faster-minikanren))
    (home-page "https://github.com/nafarlee/sorcery-kanren")
    (synopsis "Sorcery: Contested Realm rules engine in Guile Scheme")
    (description "A relational rules engine for Sorcery: Contested Realm, implemented in Guile
                 Scheme with faster-minikanren.")
    (license license:asl2.0)))

sorcery-kanren
