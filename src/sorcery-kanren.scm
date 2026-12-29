(define-library (sorcery-kanren)
  (import (scheme base)
          (only (faster-minikanren mk-guile)
                defrel
                ==
                fresh
                conde))
  (export <o
          <=o
          alist
          lookupo
          make-square
          natural->peano
          peano->natural
          pred
          pluso
          pzero
          squareo
          succ
          succo
          zeroo)
  (begin
    (define-syntax alist
      (syntax-rules ()
        [(_) '()]
        [(_ k v rest ...)
         (cons (cons k v) (alist rest ...))]))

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

    (defrel (pluso x y sum)
      (conde
        [(zeroo x) (== y sum)]
        [(fresh (x-1 sum-1)
           (succo x-1 x)
           (succo sum-1 sum)
           (pluso x-1 y sum-1))]))

    (defrel (<o x y)
      (fresh (k sk)
        (succo k sk)
        (pluso x sk y)))

    (defrel (<=o x y)
      (conde
        [(== x y)]
        [(<o x y)]))

    (defrel (lookupo al k v)
      (fresh (ck cv rest)
        (== al (cons (cons ck cv) rest))
        (conde
          [(== ck k) (== cv v)]
          [(lookupo rest k v)])))

    (defrel (squareo state sq)
      (fresh (realm w h x y)
        (lookupo state 'realm realm)
        (lookupo realm 'width w)
        (lookupo realm 'height h)
        (<o x w)
        (<o y h)
        (== sq (make-square x y))))

    (define (make-square x y)
      `(square ,x ,y))

    (define (make-initial-state)
      (alist 'sites '()
             'entities '()
             'players '()
             'storyline '()
             'meta (alist 'turn 1
                          'active-player 'player-1
                          'phase 'start)
             'realm (alist 'width 5 'height 4)))))
