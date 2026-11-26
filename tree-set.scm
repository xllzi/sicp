;; SICP 2.3.3, Sets as binary trees (sicp.txt, lines 5993–6030).

(define (entry tree) (car tree))
(define (left_branch tree) (cadr tree))
(define (right_branch tree) (caddr tree))

(define (make_tree entry left right)
  (list entry left right))

(define (element_of_set? x set)
  (cond ((null? set) false)
        ((= x (entry set)) true)
        ((< x (entry set))
         (element_of_set? x (left_branch set)))
        ((> x (entry set))
         (element_of_set? x (right_branch set)))))

(define (adjoin_set x set)
  (cond ((null? set) (make_tree x '() '()))
        ((= x (entry set)) set)
        ((< x (entry set))
         (make_tree (entry set)
                    (adjoin_set x (left_branch set))
                    (right_branch set)))
        ((> x (entry set))
         (make_tree (entry set)
                    (left_branch set)
                    (adjoin_set x (right_branch set))))))

;; Exercise 2.63: the two tree-to-list procedures supplied by the textbook.
(define (tree_to_list tree_to_list_2))

(define (tree_to_list_1 tree)
  (if (null? tree)
      '()
      (append (tree_to_list_1 (left_branch tree))
              (cons (entry tree)
                    (tree_to_list_1 (right_branch tree))))))

(define (tree_to_list_2 tree)
  (define (copy_to_list tree result_list)
    (if (null? tree)
        result_list
        (copy_to_list (left_branch tree)
                      (cons (entry tree)
                            (copy_to_list (right_branch tree)
                                          result_list)))))
  (copy_to_list tree '()))
;; tree_to_list_2 growth in O(n) better than tree_to_list_1 O(nlogn)
;; because tree_to_list_2 maintain a intermidian result_list
;; for every recursion, cons the entry of the tree to result list
;; it cause O(n) times cons
;; tree_to_list_1 construct 2 branch and use append to cons each element of first branch
;; into the second
;; for every recursion, cons half of element on current depth 
;; it cause O(nlogn) times cons

;; Exercise 2.64: construct a balanced tree from an ordered list.

(define (list_to_tree elements)
  (car (partial_tree elements (length elements))))

;; compute the balanced number of element on both branch on every recursion
;; and make tree at leaves bottom-up, total count for n times make_tree operaiton
;; so it growth on O(n)
(define (partial_tree elts n)
  (if (= n 0)
      (cons '() elts)
      (let ((left_size (quotient (- n 1) 2)))
        (let ((left_result (partial_tree elts left_size)))
          (let ((left_tree (car left_result))
                (non_left_elts (cdr left_result))
                (right_size (- n (+ left_size 1))))
            (let ((this_entry (car non_left_elts))
                  (right_result (partial_tree (cdr non_left_elts)
                                              right_size)))
              (let ((right_tree (car right_result))
                    (remaining_elts (cdr right_result)))
                (cons (make_tree this_entry left_tree right_tree)
                      remaining_elts))))))))
