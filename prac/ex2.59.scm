(define (union_set set1 set2)
  (cond ((null? set1) set2)
        ((null? set2) set1)
        (else (union_set (cdr set1) (adjoin_set (car set1) set2)))))
