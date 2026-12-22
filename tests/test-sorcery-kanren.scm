(import (srfi srfi-64)
        (only (faster-minikanren mk-guile)
              run*)
        (sorcery-kanren))

(define one '(s z))
(define two '(s (s z)))
(define three '(s (s (s z))))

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
  (test-equal one (succ pzero))
  (test-equal two (succ (succ pzero))))

(test-group "pred"
  (test-error (pred pzero))
  (test-equal pzero (pred one)))

(test-group "natural->peano"
  (test-equal pzero (natural->peano 0))
  (test-equal three (natural->peano 3)))

(test-group "peano->natural"
  (test-equal 0 (peano->natural pzero))
  (test-equal 2 (peano->natural two)))

(test-group "zeroo"
  (test-equal '()
              (run* (q)
                (zeroo 'junk)))
  (test-equal '(_.0)
              (run* (q)
                (zeroo pzero))))

(test-group "succo"
  (test-equal '(z)
              (run* (q)
                (succo q one)))
  (test-equal (list two)
              (run* (q)
                (succo one q))))

(test-group "pluso"
  (test-equal (list three)
              (run* (q)
                (pluso one two q)))
  (test-equal (list two)
              (run* (q)
                (pluso one q three)))
  (test-equal (list one)
              (run* (q)
                (pluso q two three))))

(test-group "<o"
  (test-equal '()
              (run* (q)
                (<o one one)))
  (test-equal '(_.0)
              (run* (q)
                (<o one two))))

(test-group "<=o"
  (test-equal '()
              (run* (q)
                (<=o one pzero)))
  (test-equal '(_.0)
              (run* (q)
                (<=o one one))))

(test-end)
