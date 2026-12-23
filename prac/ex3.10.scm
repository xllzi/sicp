(define (make_withdraw initial_amount)
  (let ((balance initial_amount))
    (lambda (amount)
      (if (>= balance amount)
          (begin (set! balance (- balance amount))
                 balance)
          "Insufficient funds"))))

;;; let is equivalent to eval a lambda expression and call it
;;; it create a frame to bound balance to the value of initial_amount
