(define-module (sorcery-kanren)
 #:export (natural->peano))

(define (natural->peano n)
  (if (zero? n)
    'z
    `(s ,(natural->peano (- n 1)))))

(define (make-initial-state)
  `((meta . ((turn . 1)
             (active-player . player-1)
             (phase . start)))
    (realm . ((width . 5)
              (height . 4)))
    (sites . ())
    (entities . ())
    (players . ())
    (storyline ())))
