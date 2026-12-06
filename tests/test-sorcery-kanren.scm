(use-modules (srfi srfi-64)
             (sorcery-kanren))

(set! test-log-to-file #f)

(test-begin "sorcery-kanren")

(test-group "the library module loads"
  (test-assert (resolve-module '(sorcery-kanren) #:ensure #f)))

(test-end)
