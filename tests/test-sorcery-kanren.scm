(use-modules (srfi srfi-64)
             (sorcery-kanren))

(set! test-log-to-file #f)

(test-begin "sorcery-kanren")

(test-group "natural->peano works for zero"
  (test-equal 'z (natural->peano 0)))

(test-group "natural->peano works for non-zero"
  (test-equal '(s (s (s z))) (natural->peano 3)))

(test-group "the library module loads"
  (test-assert (resolve-module '(sorcery-kanren) #:ensure #f)))

(test-end)
