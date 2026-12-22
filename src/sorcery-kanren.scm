(define-library (sorcery-kanren)
  (import (scheme base)
          (faster-minikanren mk-guile))
  (export natural->peano peano->natural pred succ succo zeroo)
  (begin
    (define pzero 'z)

    (define (succ n)
      `(s ,n))

    (define (pred n)
      (if (eq? pzero n)
        (error "pred on zero is undefined")
        (cadr n)))

    (define (natural->peano n)
      (if (zero? n)
        pzero
        (succ (natural->peano (- n 1)))))

    (define (peano->natural p)
      (cond
        [(eq? pzero p) 0]
        [else (+ 1 (peano->natural (pred p)))]))

    (defrel (zeroo n)
      (== pzero n))

    (defrel (succo s sn)
      (== sn `(s ,s)))

    (define (make-initial-state)
      `((meta . ((turn . 1)
                 (active-player . player-1)
                 (phase . start)))
        (realm . ((width . 5)
                  (height . 4)))
        (sites . ())
        (entities . ())
        (players . ())
        (storyline ())))))
