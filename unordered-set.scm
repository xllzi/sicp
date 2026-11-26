;; SICP 2.3.3, Sets as unordered lists (sicp.txt, lines 5858–5887).

(define (element_of_set? x set)
  (cond ((null? set) false)
        ((equal? x (car set)) true)
        (else (element_of_set? x (cdr set)))))

(define (adjoin_set x set)
  (if (element_of_set? x set)
      set
      (cons x set)))

(define (intersection_set set1 set2)
  (cond ((or (null? set1) (null? set2)) '())
        ((element_of_set? (car set1) set2)
         (cons (car set1)
               (intersection_set (cdr set1) set2)))
        (else (intersection_set (cdr set1) set2))))
