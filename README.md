# CS3210 – Project 3

## Team Information

**Team Name:** Orion
**Team Members:**
1. Sharif Islam
2. Angel Castillo
3. Wendy Hielo

## Project Overview

This project explores the functional programming paradigm using Common Lisp. It implements mathematical set operations, Boolean logic, recursive list processing, and sorting algorithms. These functions are then applied to a Student Course Analyzer application.

The implementation emphasizes recursion, functional composition, and avoiding modifications to existing data.

## Requirements

- SBCL (Steel Bank Common Lisp)
- A terminal or command-line environment
- Project source files:
  - `orion_project3.lisp`
  - `test.lisp`

## Running the Program

### Run the automated tests

Navigate to the project directory:

```bash
cd ~/CS3210_Project3
```

Run the test file:

```bash
sbcl --script test.lisp
```

This loads the implementation and executes the automated test cases.

### Run the program interactively

Start SBCL:

```bash
sbcl
```

Load the implementation:

```lisp
(load "orion_project3.lisp")
```

You can now call functions directly. For example:

```lisp
(set-union '(1 2 3) '(2 3 4))
(set-intersection '(1 2 3) '(2 3 4))
(set-diff '(1 2 3) '(2 3 4))
(set-symmetric-diff '(1 2 3) '(2 3 4))
```

Exit SBCL:

```lisp
(exit)
```

---

## Implemented Functions

### 3. Set Operations

These functions perform mathematical set operations using Common Lisp lists. They avoid built-in set operations and preserve the required element ordering.

- **`set-member`** – Checks whether an item exists in a set. Returns `T` if found and `NIL` otherwise.
- **`set-union`** – Combines two sets, preserving the original order of the first set and adding elements from the second set that are not already present.
- **`set-intersection`** – Returns elements that appear in both sets, preserving the order of the first set.
- **`set-diff`** – Returns elements in the first set that do not appear in the second set.
- **`set-symmetric-diff`** – Returns elements that belong to exactly one of the two sets. Preserves the order of unique elements from the first set, followed by unique elements from the second set.

### 4. Boolean Logic

These functions implement Boolean operations using `T` and `NIL` as Boolean values.

- **`boolean-xor`** – Performs exclusive OR. Returns `T` when exactly one operand is true.
- **`boolean-implies`** – Implements logical implication. Returns `NIL` only when the first operand is true and the second operand is false.
- **`boolean-iff`** – Implements logical equivalence. Returns `T` when both operands have the same Boolean value.
- **`boolean-eval`** – Recursively evaluates Boolean expressions. Supports `NOT`, `AND`, `OR`, `XOR`, `IMPLIES`, and `IFF`, including nested expressions.
- **`boolean-simplify`** – Recursively simplifies Boolean expressions using the specified simplification rules. It handles nested expressions and repeatedly applies applicable rules without modifying the original expression.

### 5. Recursive List Processing

These functions perform list operations through recursion rather than built-in list-processing functions.

- **`list-reverse`** – Returns a new list containing the elements of the original list in reverse order.
- **`list-flatten`** – Converts a nested list of arbitrary depth into a single-level list. Empty sublists contribute no elements.
- **`list-remove-duplicates`** – Removes duplicate elements while preserving the first occurrence of each element.
- **`list-palindrome`** – Checks whether a list reads the same forward and backward. Returns `T` for a palindrome and `NIL` otherwise.

### 6. Merge Sort

- **`merge-sort`** – Implements the recursive merge sort algorithm using divide and conquer. It splits a list into smaller sublists, recursively sorts them, and merges the sorted results.
  - Accepts a list and a comparison predicate.
  - Supports ascending and descending order.
  - Preserves duplicate elements.
  - Does not modify the original list.

### 7. Student Course Analyzer

This section applies the previously implemented functions to student enrollment and grade data.

Each student record contains a student ID followed by course-and-grade pairs.

- **`get-student-courses`** – Finds a specified student and returns a list of their course IDs. Returns `NIL` if the student does not exist.
- **`student-average`** – Calculates the average grade for a specified student by summing their grades and dividing by the number of enrolled courses. Exact rational results are supported.
- **`common-courses`** – Finds the course IDs shared by two students. Preserves the order of the first student's courses and reuses the student lookup and set intersection functions.

---

## Program Structure

The project is organized into sections corresponding to the assignment requirements.

### `orion_project3.lisp`

Contains the implementations of all required functions, organized into the following sections:

1. Set Operations
2. Boolean Logic
3. Recursive List Processing
4. Merge Sort
5. Student Course Analyzer

The program uses recursion to process lists and evaluate expressions. Helper functions are used to divide complex operations into smaller tasks.

Local helper functions are defined using `LABELS` where appropriate. This keeps supporting functions within the scope of the main function that uses them.

The implementation also reuses previously completed functions where appropriate, such as using set operations to implement symmetric difference and common course lookup.

### `test.lisp`

Contains automated test cases for the implemented functions.

The test file loads `orion_project3.lisp` and checks the functions using expected results. Tests include normal inputs, empty lists, missing student IDs, and other edge cases.

---

## Programming Restrictions and Approach

The implementation follows the assignment's functional programming restrictions:

- Uses recursion instead of iteration.
- Avoids `LOOP`, `DO`, `DOLIST`, and `DOTIMES`.
- Avoids `SETQ`, `SETF`, and destructive modifications.
- Does not use built-in set operations or sorting functions.
- Avoids prohibited built-in list-processing and higher-order functions.
- Does not modify original input lists.
- Uses helper functions and previously implemented functions when appropriate.

---

## Known Limitations

- Set operations assume input lists contain no duplicate elements, as specified in the assignment.
- Set membership uses `EQUAL` for element comparisons.
- The Boolean evaluator assumes expressions are well-formed and follow the specified operand counts.
- Boolean simplification applies only the rules listed in the assignment and does not evaluate symbolic variables.
- Student course analysis expects the dataset to follow the specified student record structure.
- `student-average` assumes the requested student exists and has at least one course.
- The program is designed to run through SBCL and does not include a graphical user interface.