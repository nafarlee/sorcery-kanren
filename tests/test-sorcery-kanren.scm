(use-modules (srfi srfi-64)
             (sorcery-kanren))

(set! test-log-to-file #f)

(test-runner-factory
  (lambda ()
    (let ((runner (test-runner-null)))
      (test-runner-on-test-end!
       runner
       (lambda (r)
         (case (test-result-kind r)
           ((fail)
            (format #t "FAIL: ~s~%" (test-runner-group-path r))
            (format #t "  expected: ~a~%" (test-result-ref r 'expected-value))
            (format #t "    actual: ~a~%" (test-result-ref r 'actual-value))))))
      runner)))

(test-begin "sorcery-kanren")

(test-group "succ works for zero"
  (test-equal '(s z) (succ 'z)))

(test-group "succ works for non-zero"
  (test-equal '(s (s z)) (succ (succ 'z))))

(test-group "pred doesn't work for zero"
  (test-error (pred 'z)))

(test-group "pred works for non-zero"
  (test-equal 'z (pred '(s z))))

(test-group "natural->peano works for zero"
  (test-equal 'z (natural->peano 0)))

(test-group "natural->peano works for non-zero"
  (test-equal '(s (s (s z))) (natural->peano 3)))

(test-group "peano->natural works for zero"
  (test-equal 0 (peano->natural 'z)))

(test-group "peano->natural works for non-zero"
  (test-equal 2 (peano->natural '(s (s z)))))

(test-group "the library module loads"
  (test-assert (resolve-module '(sorcery-kanren) #:ensure #f)))

(test-end)
