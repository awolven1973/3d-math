(in-package :3dm-def)

(declaim (inline clampf) (ftype (function (real) single-float) clampf))
(defun clampf (number)
  "Convert to single-float, saturating overflow and rounding tiny values
to the nearest representable magnitude (ties to even at zero).
Preserve the sign of floating-point zero and of values rounded to zero."
  (etypecase number
    (single-float number)
    (double-float
     (let ((magnitude (abs number)))
       (cond
         ((<= magnitude
              (load-time-value (/ (coerce least-positive-single-float
                                          'double-float)
                                  2.0d0)))
          (if (minusp (float-sign number)) -0.0f0 0.0f0))
         ((< magnitude least-positive-single-float)
          (if (minusp number)
              least-negative-single-float
              least-positive-single-float))
         ((> number most-positive-single-float) most-positive-single-float)
         ((< number most-negative-single-float) most-negative-single-float)
         (t (coerce number 'single-float)))))
    (integer
     (cond
       ((> number (load-time-value (rational most-positive-single-float)))
        most-positive-single-float)
       ((< number (load-time-value (rational most-negative-single-float)))
        most-negative-single-float)
       (t (coerce number 'single-float))))
    (rational
     ;; Use exact rational bounds: do not round NUMBER before comparing.
     (let ((magnitude (abs number)))
       (cond
         ((<= magnitude (load-time-value
                          (/ (rational least-positive-single-float) 2)))
          (if (minusp number) -0.0f0 0.0f0))
         ((< magnitude (load-time-value (rational least-positive-single-float)))
          (if (minusp number)
              least-negative-single-float
              least-positive-single-float))
         ((> number (load-time-value (rational most-positive-single-float)))
          most-positive-single-float)
         ((< number (load-time-value (rational most-negative-single-float)))
          most-negative-single-float)
         (t (coerce number 'single-float)))))))

(defun expand-mycoerce (number type)
  (ecase type
    (cl:single-float `(clampf ,number))
    (cl:double-float `(coerce ,number 'cl:double-float))
    (cl:fixnum `(round ,number))
    (cl:rational `(rationalize ,number))))

(defun mycoerce (number type)
  (expand-mycoerce number type))

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defvar *matrix-limit* (min (floor (sqrt array-dimension-limit))
                              (floor (sqrt most-positive-fixnum)))))

(deftype mat-dim ()
  '(integer 0 #.(1- *matrix-limit*)))

(defmacro defsealed (name lambda-list &body body)
  `(progn
     (defmethod ,name ,lambda-list
       #+SBCL
       (declare (sealable-metaobjects:method-properties fast-generic-functions:inlineable))
       ,@body)
     #+SBCL
     (fast-generic-functions:seal-domain #',name ',(mapcar #'(lambda (arg)
							       (if (second arg)
								   (second arg)
								   t)) lambda-list))))

(defmacro define-with-fast-matref (element-type)
  (let ((matrix-types (mapcar (lambda (name) (intern name *package*))
                              '("MAT2" "MAT3" "MAT4" "MATN"))))
    `(defmacro ,(intern "WITH-FAST-MATREF" *package*) ((3dm::accessor 3dm::mat 3dm::width) &body 3dm::body)
       (let* ((w (gensym "WIDTH")) (arr (gensym "ARRAY"))
              (x (gensym "X")) (y (gensym "Y"))
              (storage-form
                (case 3dm::width
                  (2 (list ',(intern "MARR2" *package*) 3dm::mat))
                  (3 (list ',(intern "MARR3" *package*) 3dm::mat))
                  (4 (list ',(intern "MARR4" *package*) 3dm::mat))
                  (otherwise
                   ;; Evaluate MAT once, then expose its concrete type
                   ;; to the MARR compiler macro in each branch.
                   (let ((m (gensym "MATRIX")))
                     (list 'let (list (list m 3dm::mat))
                           (list* 'etypecase m
                                  (loop for type in ',matrix-types
                                        collect (list type
                                                      (list '3dm:marr
                                                            (list 'the type m)))))))))))
         `(let ((,w ,3dm::width)
                (,arr ,storage-form))
            (declare (ignorable ,w)
                     (type (simple-array ,',element-type (*)) ,arr))
            (macrolet ((,3dm::accessor (,x &optional ,y) ;; column major
                         `(the ,',',element-type
                               (aref ,',arr ,(if ,x
                                                 `(+ ,,x (* ,,y ,',(if (constantp 3dm::width) 3dm::width w)))
                                                 ,y)))))
              ,@3dm::body))))))

(defmacro define-with-fast-matrefs ()
  `(defmacro ,(intern "WITH-FAST-MATREFS" *package*) (3dm::bindings &body 3dm::body)
     (if 3dm::bindings
	 `(,',(intern "WITH-FAST-MATREF" *package*) ,(first 3dm::bindings)
           (,',(intern "WITH-FAST-MATREFS" *package*) ,(rest 3dm::bindings)
            ,@3dm::body))
	 `(progn ,@3dm::body))))

(defmacro define-with-fast-matcase ()
  `(defmacro ,(intern "WITH-FAST-MATCASE" *package*) ((3dm::accessor 3dm::mat) &body 3dm::body)
  (let ((mat2 (cdr (assoc ',(intern "MAT2" *package*) 3dm::body)))
        (mat3 (cdr (assoc ',(intern "MAT3" *package*) 3dm::body)))
        (mat4 (cdr (assoc ',(intern "MAT4" *package*) 3dm::body)))
        (matn (cdr (assoc ',(intern "MATN" *package*) 3dm::body))))
    `(etypecase ,3dm::mat
       ,@(when mat2
           `((,',(intern "MAT2" *package*) (,',(intern "WITH-FAST-MATREF" *package*) (,3dm::accessor ,3dm::mat 2)
                     ,@mat2))))
       ,@(when mat3
           `((,',(intern "MAT3" *package*) (,',(intern "WITH-FAST-MATREF" *package*) (,3dm::accessor ,3dm::mat 3)
                     ,@mat3))))
       ,@(when mat4
           `((,',(intern "MAT4" *package*) (,',(intern "WITH-FAST-MATREF" *package*) (,3dm::accessor ,3dm::mat 4)
                     ,@mat4))))
       ,@(when matn
           `((,',(intern "MATN" *package*) ,@matn)))))))



(defmacro define-do-mat-diag-macro ()
  `(defmacro ,(intern "DO-MAT-DIAG" *package*) ((3dm::i 3dm::el 3dm::mat &optional 3dm::result) &body 3dm::body)
     (let ((arr (gensym "ARRAY"))
           (s (gensym "SIZE"))
           (m (gensym "MATRIX"))
           (iter (gensym "ITERATOR")))
       `(flet ((,iter (,arr ,s)
		 (dotimes (,3dm::i ,s ,3dm::result)
                   (declare (ignorable ,3dm::i))
                   (symbol-macrolet ((,3dm::el (aref ,arr (+ ,3dm::i (* ,3dm::i ,s)))))
                     ,@3dm::body))))
	  (declare (inline ,iter))
	  (let ((,m ,3dm::mat))
            (etypecase ,m
              (,(intern "MAT2" *package*) (,iter (,(intern "MARR2" *package*) ,m) 2))
              (,(intern "MAT3" *package*) (,iter (,(intern "MARR3" *package*) ,m) 3))
              (,(intern "MAT4" *package*) (,iter (,(intern "MARR4" *package*) ,m) 4))
              (,(intern "MATN" *package*) (,iter (,(intern "MARRN" *package*) ,m) (min (,(intern "MROWS" *package*) ,m) (,(intern "MCOLS" *package*) ,m))))))))))

(defmacro binary-m*-simple-array (a b a-array-element-type b-array-element-type result-array-element-type)
  (let ((a-sym (gensym))
	(b-sym (gensym)))
    `(let ((,a-sym ,a)
	   (,b-sym ,b))
       (declare (type (simple-array ,a-array-element-type) ,a-sym))
       (declare (type (simple-array ,b-array-element-type) ,b-sym))
       (let* ((adims (array-dimensions ,a-sym))
	      (bdims (array-dimensions ,b-sym))
	      (m (first adims))
	      (n (second adims)))
	 (assert (= (cl:the fixnum n) (cl:the fixnum (first bdims))))
	 (let* ((p (second bdims))
		(result (make-array (list m p) :element-type ',result-array-element-type)))
	   (loop for i from 0 below m
		 do (loop for j from 0 below p
			  do (setf (aref result i j)
				   (loop for k from 0 below n
					 with sum of-type ,result-array-element-type
					   = ,(if (eq t result-array-element-type)
						  0
						  (mycoerce 0 result-array-element-type))
					 
					 
					 do (incf sum (* (cl:the ,a-array-element-type (aref ,a-sym i k))
							 (cl:the ,b-array-element-type (aref ,b-sym k j))))
					 finally (return sum))))
		 finally (return result)))))))
