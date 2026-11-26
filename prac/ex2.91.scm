;;; Exercise 2.91
;;; Implement polynomial division using long division algorithm

;; Scaffolding: operations we assume exist from previous work

;; Term list operations (from lines 7765-7776)
(define (adjoin_term term term_list)
  (if (=zero? (coeff term))
      term_list
      (cons term term_list)))

(define (the_empty_termlist) '())
(define (first_term term_list) (car term_list))
(define (rest_terms term_list) (cdr term_list))
(define (empty_termlist? term_list) (null? term_list))

(define (make_term order coeff) (list order coeff))
(define (order term) (car term))
(define (coeff term) (cadr term))

;; From mul-terms implementation (lines 7707-7714)
(define (mul_term_by_all_terms t1 L)
  (if (empty_termlist? L)
      (the_empty_termlist)
      (let ((t2 (first_term L)))
        (adjoin_term
         (make_term (+ (order t1) (order t2))
                    (mul (coeff t1) (coeff t2)))
         (mul_term_by_all_terms t1 (rest_terms L))))))

;; Exercise 2.88: Subtraction (needed for division)
;; TODO: Implement sub-terms
;; Hint: Can use add-terms with negated second argument
;; assume generic operation negate is install in polynomial package as well as other packages
(define (negate_term t)
  (make_term (order t) (negate (coeff t))))

(define (negate_terms L)
  (cond ((empty_termlist? L) '())
        (else (adjoin_term (negate_term (first_term L))
                    (negate_terms (rest_terms L)))))))

(define (sub_terms L1 L2) (add_terms L1 (negate_terms L2)))

;; Exercise 2.91: Division

(define (div_terms L1 L2)
  (if (empty_termlist? L1)
      (list (the_empty_termlist) (the_empty_termlist))
      (let ((t1 (first_term L1))
            (t2 (first_term L2)))
        (if (> (order t2) (order t1))
            (list (the_empty_termlist) L1)
            (let ((new_c (div (coeff t1) (coeff t2)))
                  (new_o (- (order t1) (order t2))))
              (let ((rest_of_result
                     ;; TODO: Fill in the recursive computation
                     ;; 1. Create the new quotient term: (make-term new-o new-c)
                     ;; 2. Multiply it by L2: (mul-term-by-all-terms ...)
                     ;; 3. Subtract from L1: (sub-terms L1 ...)
                     ;; 4. Recursively divide: (div-terms ... L2)
                     (let ((quotion_term (make_term new_o new_c)))
                       (let ((subtraend (mul_term_by_all_terms quotion_term L2)))
                         (let ((next_dividend (sub_terms L1 subtraend)))
                           (div_terms next_dividend L2))))))
                ;; TODO: Form the complete result
                ;; rest-of-result is (quotient-terms remainder-terms)
                ;; - Extract quotient: (car rest-of-result)
                ;; - Extract remainder: (cadr rest-of-result)
                ;; - Adjoin current term to quotient
                ;; - Return (list complete-quotient remainder)
                (list (adjoin_term quotient_term (car rest_of_result))
                      (cddr rest_of_result))
                ))))))

(define (div_poly p1 p2)
  ;; TODO: Implement div-poly following the pattern of add-poly and mul-poly
  ;; 1. Check (same-variable? (variable p1) (variable p2))
  ;; 2. Call div-terms on the term lists
  ;; 3. Result is (quotient-terms remainder-terms)
  ;; 4. Wrap both in make-poly with the variable
  ;; 5. Return (list quotient-poly remainder-poly)
  (if (same_variable? (variable p1) (variable p2))
    (let ((result ((div_terms (term_list p1)
                             (term_list p2)))))
      (list (make_poly (variable p1) (car result))
            (make_poly (variable p1) (cddr result))))
    (error "Polys not in same var -- DIV_POLY")))


;; Test cases (conceptual - requires full generic arithmetic)

;; Example from text:
;; Divide: 5x^3 + x + 1  by  x^2 + 1
;; Expected: quotient = 5x, remainder = -4x + 1

;; (define dividend (make-polynomial 'x '((3 5) (1 1) (0 1))))
;; (define divisor (make-polynomial 'x '((2 1) (0 1))))
;; (define result (div-poly dividend divisor))
;; quotient should be: (polynomial x (1 5))  ; 5x
;; remainder should be: (polynomial x (1 -4) (0 1))  ; -4x + 1
