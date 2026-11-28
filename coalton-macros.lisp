;;;; Common Lisp macros that expand into statically typed Coalton expressions.
(cl:in-package #:3dm.coalton)

;;;; Variadic source operators. The binary methods remain first-class functions.
;;;; Two or more operands; arithmetic is left associative.

(cl:defmacro v+ (a b cl:&rest more)
  (cl:reduce (cl:lambda (left right) (cl:list 'binary-v+ left right))
             more :initial-value (cl:list 'binary-v+ a b)))

(cl:defmacro v- (a b cl:&rest more)
  (cl:reduce (cl:lambda (left right) (cl:list 'binary-v- left right))
             more :initial-value (cl:list 'binary-v- a b)))

(cl:defmacro v* (a b cl:&rest more)
  (cl:reduce (cl:lambda (left right) (cl:list 'binary-v* left right))
             more :initial-value (cl:list 'binary-v* a b)))

(cl:defmacro v/ (a b cl:&rest more)
  (cl:reduce (cl:lambda (left right) (cl:list 'binary-v/ left right))
             more :initial-value (cl:list 'binary-v/ a b)))

(cl:eval-when (:compile-toplevel :load-toplevel :execute)
  (cl:defun expand-vector-comparison (operator operands all-pairs)
    ;; Evaluate operands exactly once, in source order, even if a comparison
    ;; short-circuits. V/= requires all pairs; other comparisons use neighbors.
    (cl:if (cl:= (cl:length operands) 2)
        (cl:cons operator operands)
        (cl:let* ((vars (cl:mapcar (cl:lambda (operand)
                                    (cl:declare (cl:ignore operand))
                                    (cl:gensym "VECTOR-"))
                                  operands))
                  (checks (cl:loop for %remaining-operands on vars
                                   while (cl:cdr %remaining-operands)
                                   append (cl:if all-pairs
                                              (cl:loop for right in (cl:cdr %remaining-operands)
                                                       collect (cl:list operator (cl:car %remaining-operands) right))
                                              (cl:list (cl:list operator (cl:car %remaining-operands)
                                                                (cl:cadr %remaining-operands))))))
                  (body (cl:reduce (cl:lambda (left right)
                                     (cl:list 'and left right))
                                   checks :from-end cl:t)))
          (cl:loop for var in (cl:reverse vars)
                   for operand in (cl:reverse operands)
                   do (cl:setf body (cl:list 'let (cl:list (cl:list var operand)) body)))
          body))))

(cl:defmacro v= (a b cl:&rest more)
  (expand-vector-comparison 'binary-v= (cl:list* a b more) cl:nil))

(cl:defmacro v/= (a b cl:&rest more)
  (expand-vector-comparison 'binary-v/= (cl:list* a b more) cl:t))

(cl:defmacro v< (a b cl:&rest more)
  (expand-vector-comparison 'binary-v< (cl:list* a b more) cl:nil))

(cl:defmacro v<= (a b cl:&rest more)
  (expand-vector-comparison 'binary-v<= (cl:list* a b more) cl:nil))

(cl:defmacro v> (a b cl:&rest more)
  (expand-vector-comparison 'binary-v> (cl:list* a b more) cl:nil))

(cl:defmacro v>= (a b cl:&rest more)
  (expand-vector-comparison 'binary-v>= (cl:list* a b more) cl:nil))

;;;; Variadic source-level multiplication; the binary method is first-class.
(cl:defmacro m* (a b cl:&rest more)
  (cl:reduce (cl:lambda (left right) (cl:list 'binary-m* left right))
             more :initial-value (cl:list 'binary-m* a b)))

;;;; Quaternion multiplication follows the Common Lisp Q* arity convention.
(cl:defmacro q* (first cl:&rest more)
  (cl:reduce (cl:lambda (left right) (cl:list 'binary-q* left right))
             more :initial-value first))
