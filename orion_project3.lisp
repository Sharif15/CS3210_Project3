;;; 3. SET OPERATIONS

;; 3.a: set-member
(DEFUN set-member (set item)
    (COND
        ((null set) NIL)
        ((EQUAL (CAR set) item) T)
        (T (set-member (CDR set) item))
    )
)

;; 3.b: set-union
(DEFUN set-union (set-1 set-2)
    (LABELS 
        ((add-elements (remaining result)
            (COND
                ((null remaining) result)
                ((set-member result (CAR remaining)) (add-elements (CDR remaining) result))
                
                (T
                    (add-elements(CDR remaining)
                        (append-helper result (CAR remaining))
                    )
                )
            ))

            (append-helper (lst item)
                (COND
                    ((null lst) (LIST item))
                    (T (CONS (CAR lst)
                    (append-helper (CDR lst) item)))
                )
            )
        )

        (add-elements set-2 set-1)
  )
)


;; 3.c: set-intersection
(DEFUN set-intersection (set-1 set-2)
    (COND 
        ((null set-1) NIL)
        ((set-member set-2 (CAR set-1))
            (CONS (CAR set-1)
                (set-intersection (CDR set-1) set-2)
        )

        (T 
        
            (set-intersection (CDR set-1) set-2)

        )
    
    )

)

;; 3.d: set-diff
(DEFUN set-diff (set-1 set-2)
    (COND 
        ((null set-1) NIL)
        ((NOT (set-member set-2(CAR set-1))
            (CONS (CAR set-1)
                (set-diff (CDR set-1) set-2)
            )
        ))

        (T 
        (set-diff (CDR set-1) set-2)
        )
    )
)

;; 3.e: set-symmetric-diff
(DEFUN set-symmetric-diff (set-1 set-2)

    (set-union 
        (set-diff set-1 set-2)
        (set-diff set-1 set-2)
    )
)

;;; 4. BOOLEAN LOGIC

;; 4.a: boolean-xor
(DEFUN boolean-xor (a b)
    ;; Returns T when exactly one operand is true.
    (NOT (EQUAL a b))
)

;; 4.b: boolean-implies
(DEFUN boolean-implies (a b)
    ;; Returns NIL only when a is true and b is false.
    (OR (NOT a) b)
)

;; 4.c: boolean-iff
(DEFUN boolean-iff (a b)
    ;; Returns T when both operands are the same Boolean value
    (EQUAL a b)
)

;; 4.d: boolean-eval
(DEFUN boolean-eval (expr)
    ;; Evaluates a Boolean expression and returns T or NIL.
    (COND
      ; Base Case: A Boolean constant already has its final value
      ((OR (EQUAL expr T) (EQUAL expr NIL)) expr)
      (T
      (LET ((operator (FIRST expr))
        (left (boolean-eval (SECOND expr))))
        (COND
          ; NOT has one operand.
          ((EQUAL operator 'NOT) (NOT left))
          (T
           ; The remaining operators have two operands.
           (LET ((right (boolean-eval (THIRD expr))))
             (COND
               ((EQUAL operator 'AND) (AND left right))
               ((EQUAL operator 'OR) (OR left right))
               ((EQUAL operator 'XOR) (boolean-xor left right))
               ((EQUAL operator 'IMPLIES) (boolean-implies left right))
               ((EQUAL operator 'IFF) (boolean-iff left right))))))))))

;; 4.e: boolean-simplify
;; 4.e: boolean-simplify
(DEFUN boolean-simplify (expr)
    ;; Simplifies the operands before applying the outer operator's rule.
    (LABELS ((boolean-leaf-p (item)
               (OR (EQUAL item NIL)
                   (EQUAL (list-flatten (LIST item)) (LIST item)))))
      (IF (boolean-leaf-p expr)
          expr
          (LET ((operator (FIRST expr))
                (left (boolean-simplify (SECOND expr))))
            (IF (EQUAL operator 'NOT)
                ; Two consecutive NOT operators cancel each other.
                (IF (AND (NOT (boolean-leaf-p left))
                         (EQUAL (FIRST left) 'NOT))
                    (SECOND left)
                    (LIST operator left))
                (LET ((right (boolean-simplify (THIRD expr))))
                  (COND
                    ((EQUAL operator 'AND)
                     (COND
                       ((OR (EQUAL left NIL) (EQUAL right NIL)) NIL)
                       ((EQUAL left T) right)
                       ((OR (EQUAL right T) (EQUAL left right)) left)
                       (T (LIST operator left right))))
                    ((EQUAL operator 'OR)
                     (COND
                       ((OR (EQUAL left T) (EQUAL right T)) T)
                       ((EQUAL left NIL) right)
                       ((OR (EQUAL right NIL) (EQUAL left right)) left)
                       (T (LIST operator left right))))
                    ; Keep the other operators with their simplified operands.
                    (T (LIST operator left right))))))))
)

;;; 5. RECURSIVE LIST PROCESSING

;; 5.a: list-reverse
(DEFUN list-reverse (lst)
    ;; Returns a list containing the elements of the input list in reverse order.
    ; Uses a helper function and an accumulator variable, `acc`, which naturally 
    ; stores elements from the input list in reverse order using `CONS`
    (LABELS ((reverse-helper (remaining acc)
                ; Base Case: If input list is empty, return the accumulator list
                (IF (EQUAL remaining NIL)
                    acc
                    ; Otherwise, recursively append with `CAR` and iterate with `CDR`
                    (reverse-helper 
                      (CDR remaining) 
                      (CONS (CAR remaining) acc)))))
    (reverse-helper lst NIL))
)


;; 5.b: list-flatten
(DEFUN list-flatten (lst)
    ;; Converts a nested list into a single level list.
    ; Uses a helper function to combine lists as they are being flattened
    (LABELS ((join-lists (a b)
                ; Base Case: If a is empty, return b
                (IF (EQUAL a NIL)
                    b
                    ; Otherwise, append the first element of a to the recursive
                    ; result of joining the remainder of a with b, using `CONS`
                    (CONS (CAR a)
                          (join-lists (CDR a) b)))))
      (COND
        ; Base Case: If the input list is empty or exhausted, return `NIL`
        ((EQUAL lst NIL) NIL)
        ; If there's an empty sublist, skip it so it doesn't get appended
        ((EQUAL (CAR lst) NIL)
         (list-flatten (CDR lst)))
        ; If the first element is an atom, append it to our result
        ((ATOM (CAR lst))
         (CONS (CAR lst)
               (list-flatten (CDR lst))))
        ; Otherwise, the first element is a nested list, so we recusively
        ; flatten it, and everything that comes after it, then join them together.
        (T
         (join-lists
           (list-flatten (CAR lst))
           (list-flatten (CDR lst))))))
)


;; 5.c: list-remove-duplicates
(DEFUN list-remove-duplicates (lst)
    ;; Removes duplicate elements from a list.
    ; First helper function recursively checks whether an element has appeared before
    (LABELS ((seen-helper (element seen)
               (COND
                 ; If the 'seen' list is empty/exhausted, return `NIL`
                 ((EQUAL seen NIL) NIL)
                 ; If the element is in the 'seen' list, return true
                 ((EQUAL element (CAR seen)) T)
                 ; Otherwise, recusively check the remainder of the 'seen' list
                 (T
                  (seen-helper element (CDR seen)))))
             
             ; Second helper function recursively removes duplicate
             ; elements, and builds the final, resulting list
             (remove-helper (remaining seen)
               (COND
                 ; If the input list is empty/exhausted, return `NIL`
                 ((EQUAL remaining NIL) NIL)
                 ; If the current element has been seen before, skip it
                 ((seen-helper (CAR remaining) seen)
                  (remove-helper (CDR remaining) seen))
                 ; Otherwise, append the current element to the recursive result of
                 ; the next element; also append the current element to the 'seen' list
                 (T
                  (CONS (CAR remaining)
                        (remove-helper
                          (CDR remaining)
                          (CONS (CAR remaining) seen)))))))
    
    (remove-helper lst NIL))
)


;; 5.d: list-palindrome
(DEFUN list-palindrome (lst)
    ;; Returns `T` if a list reads the same forward and backward, or `NIL` otherwise
    (EQUAL lst (list-reverse lst)) ; Reverse the input list, compare, and return result
)


;;; 6. MERGE SORT

(DEFUN merge-sort (lst predicate)
    ;; Sorts a given list using divide-and-conquer technique.
    (LABELS
        ; First helper function recursively splits lists in half using two pointers
        ; The accumulator 'left' stores the values of the left split
        ((split-helper (slow fast left)
           ; If the list is exhausted, return a list with both halves as sublists
           (IF (OR (EQUAL fast NIL)
                   (EQUAL (CDR fast) NIL))
               (LIST (list-reverse left) slow)
               ; Otherwise, append to the the 'left' list and continue traversing
               (split-helper (CDR slow)
                             (CDR (CDR fast))
                             (CONS (CAR slow) left))))
                             
         ; Second helper function merges two already sorted lists based on the predicate
         (merge-helper (left right)
           (COND
             ; If the left list is exhausted, return the right
             ((EQUAL left NIL) right)
             ; If the right list is exhausted, return the left
             ((EQUAL right NIL) left)
             ; If the right element should come first (according to the predicate),
             ; attach it to the recursive result of the next element using `CONS`
             ((FUNCALL predicate (CAR right) (CAR left))
              (CONS (CAR right)
                    (merge-helper left (CDR right))))
             ; Otherwise, the left element should come first, so do the opposite 
             (T
              (CONS (CAR left)
                    (merge-helper (CDR left) right)))))
                    
         ; Third helper function coordinates splitting and merging to sort the input list
         (sort-helper (items)
           ; Base Case: If the input list is empty/exhausted, return it
           (IF (OR (EQUAL items NIL)
                   (EQUAL (CDR items) NIL))
               items
               ; Otherwise, recursively split, sort, and merge the input list
               (LET* ((halves (split-helper items items NIL))
                      (left (sort-helper (FIRST halves)))
                      (right (sort-helper (SECOND halves))))
                 (merge-helper left right)))))
                 
    (sort-helper lst))
)

;;; 7. STUDENT COURSE ANALYZER



;; 7.a: get-student-courses
(DEFUN get-student-courses (students student-id)
    ;; Finds the student and returns the course IDs they are enrolled in.
    (LABELS
        ((find-student (remaining)
           (COND
               ;; Base Case: No more students means the student was not found.
               ((EQUAL remaining NIL) NIL)

               ;; If the student ID matches, extract their course IDs.
               ((EQUAL (FIRST (CAR remaining)) student-id)
                (extract-course-ids (CDR (CAR remaining))))

               ;; Otherwise, search the remaining student records.
               (T (find-student (CDR remaining)))))

         (extract-course-ids (courses)
           (COND
               ;; Base Case: No more courses to extract.
               ((EQUAL courses NIL) NIL)

               ;; Add the current course ID and process the remaining courses.
               (T
                (CONS (FIRST (CAR courses))
                      (extract-course-ids (CDR courses)))))))

        (find-student students))
)


;; 7.b: student-average
(DEFUN student-average (students student-id)
    ;; Returns the average grade for the specified student.
    (LABELS ((find-courses (remaining)
               ; If the first record matches, return its course and grade
               (IF (EQUAL (FIRST (CAR remaining)) student-id)
                   (CDR (CAR remaining))
                   (find-courses (CDR remaining))))
           (sum-grades (courses)
             ; Base Case: An empty list of courses has a sum of 0
             (IF (EQUAL courses NIL)
                 0
                 (+ (SECOND (CAR courses))
                    (sum-grades (CDR courses))))))
      (LET ((courses (find-courses students)))
        (/ (sum-grades courses) (LENGTH courses))))



;; 7.c: common-courses
(DEFUN common-courses (students student-1 student-2)
    ;; Finds the courses shared by two students.
    ;; Uses set-intersection to preserve the first student's course order.
    (set-intersection
        (get-student-courses students student-1)
        (get-student-courses students student-2))
)

)