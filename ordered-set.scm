;; SICP 2.3.3, Sets as ordered lists (sicp.txt, lines 5923–5958).

(define (element_of_set? x set)
  (cond ((null? set) false)
        ((= x (car set)) true)
        ((< x (car set)) false)
        (else (element_of_set? x (cdr set)))))

(define (intersection_set set1 set2)
  (if (or (null? set1) (null? set2))
      '()
      (let ((x1 (car set1)) (x2 (car set2)))
        (cond ((= x1 x2)
               (cons x1
                     (intersection_set (cdr set1)
                                       (cdr set2))))
              ((< x1 x2)
               (intersection_set (cdr set1) set2))
              ((< x2 x1)
               (intersection_set set1 (cdr set2)))))))
