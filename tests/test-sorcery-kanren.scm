(import (srfi srfi-64)
        (only (faster-minikanren mk-guile)
              run*)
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

(test-group "succ"
  (test-equal '(s z) (succ 'z))
  (test-equal '(s (s z)) (succ (succ 'z))))

(test-group "pred"
  (test-error (pred 'z))
  (test-equal 'z (pred '(s z))))

(test-group "natural->peano"
  (test-equal 'z (natural->peano 0))
  (test-equal '(s (s (s z))) (natural->peano 3)))

(test-group "peano->natural"
  (test-equal 0 (peano->natural 'z))
  (test-equal 2 (peano->natural '(s (s z)))))

(test-group "zeroo"
  (test-equal '()
              (run* (q)
                (zeroo 'junk)))
  (test-equal '(_.0)
              (run* (q)
                (zeroo 'z))))

(test-group "succo"
  (test-equal '(z)
              (run* (q)
                (succo q (natural->peano 1))))
  (test-equal (list (natural->peano 2))
              (run* (q)
                (succo (natural->peano 1) q))))

(test-group "pluso"
  (test-equal (list (natural->peano 3))
              (run* (q)
                (pluso (natural->peano 1) (natural->peano 2) q)))
  (test-equal (list (natural->peano 2))
              (run* (q)
                (pluso (natural->peano 1) q (natural->peano 3))))
  (test-equal (list (natural->peano 1))
              (run* (q)
                (pluso q (natural->peano 2) (natural->peano 3)))))

(test-group "<o"
  (test-equal '()
              (run* (q)
                (<o (natural->peano 1) (natural->peano 1))))
  (test-equal '(_.0)
              (run* (q)
                (<o (natural->peano 1) (natural->peano 2)))))

(test-end)
