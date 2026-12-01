;;; Load Project Functions
(LOAD "orion_project3.lisp")

(DEFparameter students
  '((101 (1 85) (2 90) (3 78))
    (102 (1 92) (3 88))
    (103 (2 75) (3 95))
    (104 (1 80) (2 85))))

;;; Test helper function
(DEFUN run-test (name input expected actual)
    (FORMAT t "~%Test: ~A~%" name)
    (FORMAT t "Input: ~S~%" input)
    (FORMAT t "Expected: ~S~%" expected)
    (FORMAT t "Actual: ~S~%" actual)
    (FORMAT t "Result: ~A~%"
            (IF (EQUAL expected actual)
                "PASS"
                "FAIL"))
)

;;; 3. SET OPERATIONS

(FORMAT T "~%~a~%" "========== SET OPERATIONS TESTS ==========")

;; 3.a: set-member - Tests (6 total)

(run-test "set-member - Element Exists"
    '((1 2 3) 2)
    T
    (set-member '(1 2 3) 2)
)

(run-test "set-member - Element Does Not Exists"
    '((1 2 3) 5)
    NIL
    (set-member '(1 2 3) 5)
)

(run-test "set-member - Empty Set"
    '(() 1)
    NIL
    (set-member '() 1)
)

(run-test "set-member - First Element"
    '((1 2 3) 1)
    T
    (set-member '(1 2 3) 1)
)

(run-test "set-member - Last Element"
    '((1 2 3) 3)
    T
    (set-member '(1 2 3) 3)
)

(run-test "set-member - Single Element"
    '((5) 5)
    T
    (set-member '(5) 5)
)

;; 3.b: set-union - Tests (6 total)
(run-test "set-union - Overlapping Sets"
    '((1 2) (2 3))
    '(1 2 3)
    (set-union '(1 2) '(2 3))
)

(run-test "set-union - No Overlapping Elements"
    '((1 3) (2 4))
    '(1 3 2 4)
    (set-union '(1 3) '(2 4))
)

(run-test "set-union - First Set Empty"
    '(() (1 2))
    '(1 2)
    (set-union '() '(1 2))
)

(run-test "set-union - Second Set Empty"
    '((1 2) ())
    '(1 2)
    (set-union '(1 2) '())
)

(run-test "set-union - Both Sets Empty"
    '(() ())
    NIL
    (set-union '() '())
)

(run-test "set-union - Identical Sets"
    '((1 2 3) (1 2 3))
    '(1 2 3)
    (set-union '(1 2 3) '(1 2 3))
)

;; 3.c: set-intersection - Tests (6 total)
(run-test "set-intersection - Overlapping Sets"
    '((1 2 3) (2 4 3))
    '(2 3)
    (set-intersection '(1 2 3) '(2 4 3))
)

(run-test "set-intersection - No Common Elements"
    '((1 2) (3 4))
    NIL
    (set-intersection '(1 2) '(3 4))
)

(run-test "set-intersection - First Set Empty"
    '(() (1 2))
    NIL
    (set-intersection '() '(1 2))
)

(run-test "set-intersection - Second Set Empty"
    '((1 2) ())
    NIL
    (set-intersection '(1 2) '())
)

(run-test "set-intersection - Identical Sets"
    '((1 2 3) (1 2 3))
    '(1 2 3)
    (set-intersection '(1 2 3) '(1 2 3))
)

(run-test "set-intersection - Preserve First Set Order"
    '((3 1 2) (1 3 4))
    '(3 1)
    (set-intersection '(3 1 2) '(1 3 4))
)

;; 3.d: set-diff - Tests (6 total)
(run-test "set-diff - Partial Difference"
    '((1 2 3) (2 4))
    '(1 3)
    (set-diff '(1 2 3) '(2 4))
)

(run-test "set-diff - Identical Sets"
    '((1 2) (1 2))
    NIL
    (set-diff '(1 2) '(1 2))
)

(run-test "set-diff - No Common Elements"
    '((1 2) (3 4))
    '(1 2)
    (set-diff '(1 2) '(3 4))
)

(run-test "set-diff - First Set Empty"
    '(() (1 2))
    NIL
    (set-diff '() '(1 2))
)

(run-test "set-diff - Second Set Empty"
    '((1 2) ())
    '(1 2)
    (set-diff '(1 2) '())
)

(run-test "set-diff - Preserve First Set Order"
    '((4 1 2 3) (1 3))
    '(4 2)
    (set-diff '(4 1 2 3) '(1 3))
)

;; 3.e: set-symmetric-diff - Tests (6 total)
(run-test "set-symmetric-diff - Partial Overlap"
    '((1 2 3) (2 4))
    '(1 3 4)
    (set-symmetric-diff '(1 2 3) '(2 4))
)

(run-test "set-symmetric-diff - Identical Sets"
    '((1 2) (1 2))
    NIL
    (set-symmetric-diff '(1 2) '(1 2))
)

(run-test "set-symmetric-diff - No Common Elements"
    '((1 2) (3 4))
    '(1 2 3 4)
    (set-symmetric-diff '(1 2) '(3 4))
)

(run-test "set-symmetric-diff - First Set Empty"
    '(() (1 2))
    '(1 2)
    (set-symmetric-diff '() '(1 2))
)

(run-test "set-symmetric-diff - Second Set Empty"
    '((1 2) ())
    '(1 2)
    (set-symmetric-diff '(1 2) '())
)

(run-test "set-symmetric-diff - Preserve Required Order"
    '((3 1 2) (2 4 5))
    '(3 1 4 5)
    (set-symmetric-diff '(3 1 2) '(2 4 5))
)

;;; 4. BOOLEAN LOGIC

(FORMAT t "~%~a~%" "========== BOOLEAN LOGIC TESTS ==========")

;; 4.a: boolean-xor - Tests (4 total)

(run-test "boolean-xor - First Operand True"    ; Function and case
          '(T NIL)                              ; Input
          T                                     ; Expected
          (boolean-xor T NIL))                  ; Actual

(run-test "boolean-xor - Second Operand True"
          '(NIL T)
          T
          (boolean-xor NIL T))

(run-test "boolean-xor - Both Operands True"
          '(T T)
          NIL
          (boolean-xor T T))

(run-test "boolean-xor - Both Operands False"
          '(NIL NIL)
          NIL
          (boolean-xor NIL NIL))

;; 4.b: boolean-implies - Tests (4 total)
(run-test "boolean-implies - Both True"
          '(T T)
          T
          (boolean-implies T T))

(run-test "boolean-implies - True Implies False"
          '(T NIL)
          NIL
          (boolean-implies T NIL))

(run-test "boolean-implies - False Implies True"
          '(NIL T)
          T
          (boolean-implies NIL T))

(run-test "boolean-implies - Both False"
          '(NIL NIL)
          T
          (boolean-implies NIL NIL))

;; 4.c: boolean-iff - Tests (4 total)

(run-test "boolean-iff - Both True"
          '(T T)
          T
          (boolean-iff T T))

(run-test "boolean-iff - Both False"
          '(NIL NIL)
          T
          (boolean-iff NIL NIL))

(run-test "boolean-iff - First True, Second False"
          '(T NIL)
          NIL
          (boolean-iff T NIL))

(run-test "boolean-iff - First False, Second True"
          '(NIL T)
          NIL
          (boolean-iff NIL T))

;; 4.d: boolean-eval - Tests (5 total)

(run-test "boolean-eval - True Constant"
          T
          T
          (boolean-eval T))

(run-test "boolean-eval - False Constant"
          NIL
          NIL
          (boolean-eval NIL))

(run-test "boolean-eval - NOT and AND"
          '(NOT (AND T NIL))
          T
          (boolean-eval '(NOT (AND T NIL))))

(run-test "boolean-eval - XOR with Nested OR"
          '(XOR T (OR NIL T))
          NIL
          (boolean-eval '(XOR (OR NIL T) T)))

(run-test "boolean-eval - IMPLIES with Nested IFF"
          '(IMPLIES (IFF NIL NIL) (NOT T))
          NIL
          (boolean-eval '(IMPLIES (IFF NIL NIL) (NOT T))))

;; 4.e: boolean-simplify - Tests (8 total)
(run-test "boolean-simplify - Variable"
          'A
          'A
          (boolean-simplify 'A))

(run-test "boolean-simplify - Nested Identities"
          '(AND (OR A NIL) T)
          'A
          (boolean-simplify '(AND (OR A NIL) T)))

(run-test "boolean-simplify - Double NOT"
          '(NOT (NOT (AND T NIL)))
          'NIL
          (boolean-simplify '(NOT (NOT (AND T NIL)))))

(run-test "boolean-simplify - AND with Matching Operands"
          '(AND (NOT A) (NOT A))
          '(NOT A)
          (boolean-simplify '(AND (NOT A) (NOT A))))

(run-test "boolean-simplify - OR with Matching Operands"
          '(OR A A)
          'A
          (boolean-simplify '(OR A A)))

(run-test "boolean-simplify - OR with True"
          '(OR T A)
          T
          (boolean-simplify '(OR T A)))

(run-test "boolean-simplify - AND with False"
          '(AND A NIL)
          NIL
          (boolean-simplify '(AND A NIL)))

(run-test "boolean-simplify - Preserve Other Operands"
          '(IFF (XOR (AND T A) B) (IMPLIES C (OR NIL D)))
          '(IFF (XOR A B) (IMPLIES C D))
          (boolean-simplify '(IFF (XOR (AND T A) B) (IMPLIES C (OR NIL D)))))

          
;;; 5. RECURSIVE LIST PROCESSING (20 total tests)

(FORMAT t "~%~a~%" "========== RECURSIVE LIST PROCESSING TESTS ==========")

;; 5.a: list-reverse - Tests (5 total)

(run-test "list-reverse - Basic"        ; Name
          '(1 2 3 4)                    ; Input
          '(4 3 2 1)                    ; Expected
          (list-reverse '(1 2 3 4)))    ; Actual

(run-test "list-reverse - Empty List"
          NIL
          NIL
          (list-reverse NIL))

(run-test "list-reverse - Single Element"
          '(9)
          '(9)
          (list-reverse '(9)))

(run-test "list-reverse - Duplicates"
          '(1 3 2 2 1 3)
          '(3 1 2 2 3 1)
          (list-reverse '(1 3 2 2 1 3)))

(run-test "list-reverse - Nested Lists"
          '((1 2) 3 (4 5))
          '((4 5) 3 (1 2))
          (list-reverse '((1 2) 3 (4 5))))


;; 5.b: list-flatten - Tests (5 total)

(run-test "list-flatten - Basic"              ; Name
          '(1 (2 (3 4)) 5)                    ; Input
          '(1 2 3 4 5)                        ; Expected
          (list-flatten '(1 (2 (3 4)) 5)))    ; Actual

(run-test "list-flatten - Empty List"
          NIL
          NIL
          (list-flatten NIL))

(run-test "list-flatten - Empty Sublists"
          '(1 () (2 ()) 3)
          '(1 2 3)
          (list-flatten '(1 () (2 ()) 3)))

(run-test "list-flatten - Deep Nesting"
          '(((((1)))) ((2 (3))))
          '(1 2 3)
          (list-flatten '(((((1)))) ((2 (3))))))

(run-test "list-flatten - Mixed Elements"
          '(a (b 2) ((c c) 3))
          '(a b 2 c c 3)
          (list-flatten '(a (b 2) ((c c) 3))))


;; 5.c: list-remove-duplicates - Tests (5 total)

(run-test "list-remove-duplicates - Basic"            ; Name
          '(1 2 2 3 1 4)                              ; Input
          '(1 2 3 4)                                  ; Expected
          (list-remove-duplicates '(1 2 2 3 1 4)))    ; Actual

(run-test "list-remove-duplicates - Empty List"
          NIL
          NIL
          (list-remove-duplicates NIL))

(run-test "list-remove-duplicates - Single Element"
          '(9)
          '(9)
          (list-remove-duplicates '(9)))

(run-test "list-remove-duplicates - Oops! All duplicates"
          '(7 7 7 7 7 7)
          '(7)
          (list-remove-duplicates '(7 7 7 7 7 7)))

(run-test "list-remove-duplicates - Mixed and Nested"
          '(a (1 2) b a (1 2) 3 b)
          '(a (1 2) b 3)
          (list-remove-duplicates '(a (1 2) b a (1 2) 3 b)))


;; 5.d: list-palindrome - Tests (5 total)

(run-test "list-palindrome - Basic Palindrome"  ; Name
          '(1 2 3 2 1)                          ; Input
          T                                     ; Expected
          (list-palindrome '(1 2 3 2 1)))       ; Actual

(run-test "list-palindrome - Not a Palindrome"
          '(1 2 3 4 5)
          NIL
          (list-palindrome '(1 2 3 4 5)))

(run-test "list-palindrome - Empty List"
          NIL
          T
          (list-palindrome NIL))

(run-test "list-palindrome - Single Element"
          '(9)
          T
          (list-palindrome '(9)))

(run-test "list-palindrome - Nested Palindrome"
          '((1 2) a a (1 2))
          T
          (list-palindrome '((1 2) a a (1 2))))


;;; 6. MERGE SORT (15 total tests)

(FORMAT t "~%~a~%" "========== MERGE SORT TESTS ==========")

;; merge-sort - Tests (15 total)

(run-test "merge-sort - Basic (Ascending)"          ; Name
          '((2 1 5 0 4 3) <)                ; Input
          '(0 1 2 3 4 5)                    ; Expected
          (merge-sort '(2 1 5 0 4 3) #'<))  ; Actual

(run-test "merge-sort - Basic (Descending)"
          '((2 1 5 0 4 3) >)
          '(5 4 3 2 1 0)
          (merge-sort '(2 1 5 0 4 3) #'>))

(run-test "merge-sort - Odd Length List (Ascending)"
          '((4 5 1 3 2 7 9 8 6) <)
          '(1 2 3 4 5 6 7 8 9)
          (merge-sort '(4 5 1 3 2 7 9 8 6) #'<))

(run-test "merge-sort - Odd Length List (Descending)"
          '((4 5 1 3 2 7 9 8 6) >)
          '(9 8 7 6 5 4 3 2 1)
          (merge-sort '(4 5 1 3 2 7 9 8 6) #'>))

(run-test "merge-sort - Already Sorted List (Ascending)"
          '((1 2 3 4 5) <)
          '(1 2 3 4 5)
          (merge-sort '(1 2 3 4 5) #'<))

(run-test "merge-sort - Already Sorted List (Descending)"
          '((1 2 3 4 5) >)
          '(5 4 3 2 1)
          (merge-sort '(1 2 3 4 5) #'>))

(run-test "merge-sort - Duplicates (Ascending)"
          '((3 1 3 2 1 2) <)
          '(1 1 2 2 3 3)
          (merge-sort '(3 1 3 2 1 2) #'<))

(run-test "merge-sort - Duplicates (Descending)"
          '((3 1 3 2 1 2) >)
          '(3 3 2 2 1 1)
          (merge-sort '(3 1 3 2 1 2) #'>))

(run-test "merge-sort - Negatives (Ascending)"
          '((-2 0 3 2 -3 1 -1) <)
          '(-3 -2 -1 0 1 2 3)
          (merge-sort '(-2 0 3 2 -3 1 -1) #'<))

(run-test "merge-sort - Negatives (Descending)"
          '((-2 0 3 2 -3 1 -1) >)
          '(3 2 1 0 -1 -2 -3)
          (merge-sort '(-2 0 3 2 -3 1 -1) #'>))

(run-test "merge-sort - Non-Sequential Numbers (Ascending)"
          '((24 -9 32 0 7 2 19 -2 9 12 -5) <)
          '(-9 -5 -2 0 2 7 9 12 19 24 32)
          (merge-sort '(24 -9 32 0 7 2 19 -2 9 12 -5) #'<))

(run-test "merge-sort - Non-Sequential Numbers (Descending)"
          '((24 -9 32 0 7 2 19 -2 9 12 -5) >)
          '(32 24 19 12 9 7 2 0 -2 -5 -9)
          (merge-sort '(24 -9 32 0 7 2 19 -2 9 12 -5) #'>))

(run-test "merge-sort - Empty List"
          '(NIL <)
          NIL
          (merge-sort NIL #'<))

(run-test "merge-sort - Single Element"
          '((19) <)
          '(19)
          (merge-sort '(19) #'<))

; Test to verify that the original input is not modified:
(LET ((original '(4 1 3 2)))
  (merge-sort original #'<)
  (run-test "merge-sort - Input Unchanged"
            original
            '(4 1 3 2)
            original))

;;; 7. STUDENT COURSE ANALYZER

(FORMAT t "~%~a~%" "========== STUDENT COURSE ANALYZER TESTS ==========")

;;; 7.a: get-student-courses

(run-test "get-student-courses - First Student"
          '(students 101)
          '(1 2 3)
          (get-student-courses students 101))

(run-test "get-student-courses - Second Student"
          '(students 102)
          '(1 3)
          (get-student-courses students 102))

(run-test "get-student-courses - Student Does Not Exist"
          '(students 999)
          NIL
          (get-student-courses students 999))

;; 7.b: student-average - Tests (4 total)

(run-test "student-average - Exact Fraction"
          '(((101 (1 85) (2 90) (3 78))) 101)
          253/3
          (student-average '((101 (1 85) (2 90) (3 78))) 101))

(run-test "student-average - Second Student"
          '(((101 (1 70)) (102 (1 92) (3 88))) 102)
          90
          (student-average '((101 (1 70)) (102 (1 92) (3 88))) 102))

(run-test "student-average - Single Course"
          '(((103 (2 75))) 103)
          75
          (student-average '((103 (2 75))) 103))

(run-test "student-average - All 0 Grades"
          '(((104 (1 0) (2 0))) 104)
           0
          (student-average '((104 (1 0) (2 0))) 104))

;;; 7.c: common-courses

(run-test "common-courses - Students 101 and 104"
          '(students 101 104)
          '(1 2)
          (common-courses students 101 104))

(run-test "common-courses - Students 102 and 103"
          '(students 102 103)
          '(3)
          (common-courses students 102 103))

(run-test "common-courses - Students 102 and 104"
          '(students 102 104)
          '(1)
          (common-courses students 102 104))