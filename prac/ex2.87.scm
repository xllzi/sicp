;;; Exercise 2.87
;;; Install =zero? for polynomials in the generic arithmetic package

;; This goes inside the polynomial package installation:

(define (install_polynomial_package)
  ;; internal procedures
  ;; representation of poly
  (define (make_poly variable term_list)
    (cons variable term_list))
  (define (variable p) (car p))
  (define (term_list p) (cdr p))

  ;; representation of terms and term lists (sparse)
  (define (the_empty_termlist) '())
  (define (empty_termlist? term_list) (null? term_list))
  (define (first_term term_list) (car term_list))
  (define (rest_terms term_list) (cdr term_list))
  (define (make_term order coeff) (list order coeff))
  (define (order term) (car term))
  (define (coeff term) (cadr term))

  ;; Exercise 2.87: =zero? for polynomials
  ;; A polynomial is zero if its term list is empty
  (define (=zero_poly? p)
    (empty_termlist? (term_list p)))

  ;; interface to rest of the system
  (define (tag p) (attach_tag 'polynomial p))

  ;; Register =zero? for polynomial type
  (put '=zero? '(polynomial) =zero_poly?)

  'done)

;; Tests (conceptual - requires full generic arithmetic infrastructure)

;; Test 1: Zero polynomial has empty term list
;; (make-polynomial 'x '())  -> should return true for =zero?

;; Test 2: Non-zero polynomial
;; (make-polynomial 'x '((2 1) (0 1)))  -> should return false for =zero?

;; Test 3: Polynomial with nested polynomial coefficient that is zero
;; Coefficient (poly in y with empty terms) should be detected as zero
;; and not added to the x term list by adjoin-term
