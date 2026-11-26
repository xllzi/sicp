(define (union_tree_set set1 set2)
  (list_to_tree (union_set (tree_to_list set1) (tree_to_list set2))))

(define (intersection_tree_set set1 set2)
  (list_to_tree (intersection_set (tree_to_list set1)) (intersection_set (tree_to_list set2))))
