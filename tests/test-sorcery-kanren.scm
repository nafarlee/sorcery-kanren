(use-modules (srfi srfi-64)
             (sorcery-kanren))

(set! test-log-to-file #f)

(test-begin "sorcery-kanren")

(test-assert "the library module loads"
  (resolve-module '(sorcery-kanren) #:ensure #f))

(test-end "sorcery-kanren")
