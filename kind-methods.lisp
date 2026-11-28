;;;; Method templates over concrete geometric type kinds.
(in-package :3dm-def)

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defparameter *numeric-kind-packages*
    '((:f . :3dm.f) (:d . :3dm.d) (:r . :3dm.rat) (:fix . :3dm.fix)))

  (defparameter *numeric-type-kinds*
    '(:vec2 :vec3 :vec4 :mat2 :mat3 :mat4 :matn :quat :dquat))

  (defun kind-class (kind precision)
    (intern (symbol-name kind)
            (or (cdr (assoc precision *numeric-kind-packages*))
                (error "Unknown precision ~S" precision))))

  (defun kind-specializers (specializer)
    (cond ((member specializer *numeric-type-kinds*)
           (mapcar (lambda (p) (kind-class specializer (car p)))
                   *numeric-kind-packages*))
          ((eq specializer :real) '(single-float double-float rational))
          ((keywordp specializer) (error "Unknown numerical kind ~S" specializer))
          (t (list specializer))))

  (defun kind-class-precision (class)
    (or (loop for (precision . package) in *numeric-kind-packages*
              when (and (symbolp class)
                        (eq (symbol-package class) (find-package package)))
                return precision)
        (case class
          (single-float :f) (double-float :d) ((rational integer fixnum) :r))))

  (defun kind-class-geometry (class)
    (when (and (symbolp class) (kind-class-precision class))
      (find (symbol-name class) *numeric-type-kinds*
            :key #'symbol-name :test #'string=)))

  (defun kind-element-type (precision)
    (ecase precision (:f 'single-float) (:d 'double-float)
      (:r 'rational) (:fix 'fixnum)))

  (defun kind-numeric-precision (precision)
    (if (eq precision :fix) :r precision))

  (defun kind-promote (&rest precisions)
    ;; Preserve coalton-port's current policy.
    (cond ((member :d precisions) :d) ((member :f precisions) :f) (t :r)))

  (defun kind-field (class index)
    (let ((geometry (kind-class-geometry class)))
      (intern (if (eq geometry :quat)
                  (format nil "Q~C" (char "XYZW" index))
                  (format nil "V~C~C" (char "XYZW" index)
                          (char (symbol-name geometry) 3)))
              (symbol-package class))))

  (defun kind-storage-symbol (class)
    (intern (format nil "MARR~C" (char (symbol-name class) 3))
            (symbol-package class)))

  (defun kind-storage-form (class object)
    `(,(kind-storage-symbol class) ,object))

  (defun kind-dimension (class)
    (digit-char-p (char (symbol-name class) 3)))

  (defun kind-matrix-ref-form (class object row col)
    (let ((n (kind-dimension class)))
      `(aref ,(kind-storage-form class object)
             (+ ,row (* ,col ,(or n `(,(intern "MROWS" (symbol-package class)) ,object)))))))

  (defun kind-coercion-form (x precision)
    (ecase precision
      (:f `(clampf ,x))
      (:d `(coerce ,x 'double-float))
      (:r `(rationalize ,x))
      (:fix `(the fixnum (round ,x)))))

  (defun kind-array-conversion-form (storage precision)
    (let ((src (gensym "STORAGE")) (dst (gensym "RESULT"))
          (i (gensym "INDEX")) (type (kind-element-type precision)))
      `(let* ((,src ,storage)
              (,dst (make-array (length ,src) :element-type ',type)))
         (declare (type (simple-array ,type (*)) ,dst))
         (dotimes (,i (length ,src) ,dst)
           (setf (aref ,dst ,i) ,(kind-coercion-form `(aref ,src ,i) precision))))))

  (defun kind-conversion-form (class object target &optional copy)
    (let* ((from (kind-class-precision class))
           (kind (kind-class-geometry class))
           (dest (and kind (kind-class kind target))))
      (cond
        ((and (eq from target) (not copy)) object)
        ((null kind) (kind-coercion-form object target))
        ((member kind '(:vec2 :vec3 :vec4 :quat))
         (let ((n (if (eq kind :quat) 4 (kind-dimension class))))
           `(,(intern (concatenate 'string "%" (symbol-name dest)) (symbol-package dest))
             ,@(loop for i below n for x = `(,(kind-field class i) ,object)
                     collect (if (eq from target) x (kind-coercion-form x target))))))
        ((eq kind :dquat)
         (let ((qclass (kind-class :quat from)))
           `(,(intern "%DQUAT" (symbol-package dest))
             ,(kind-conversion-form qclass `(,(intern "QREAL" (symbol-package class)) ,object)
                                    target copy)
             ,(kind-conversion-form qclass `(,(intern "QDUAL" (symbol-package class)) ,object)
                                    target copy))))
        (t
         (let* ((storage (kind-storage-form class object))
                (data (if (eq from target) `(copy-seq ,storage)
                          (kind-array-conversion-form storage target))))
           (if (eq kind :matn)
               `(,(intern "%MATN" (symbol-package dest))
                 (,(intern "MROWS" (symbol-package class)) ,object)
                 (,(intern "MCOLS" (symbol-package class)) ,object)
                 ,data)
               `(,(intern (format nil "%~A-DATA" (symbol-name dest)) (symbol-package dest))
                 ,data)))))))

  (defun kind-matn-form (class object target)
    (if (eq (kind-class-geometry class) :matn)
        (kind-conversion-form class object target)
        (let ((n (kind-dimension class)))
          `(,(intern "%MATN" (symbol-package (kind-class :matn target)))
             ,n ,n
             ,(if (eq target (kind-class-precision class))
                  (kind-storage-form class object)
                  (kind-array-conversion-form (kind-storage-form class object) target))))))

  (defun kind-kernel-symbol (name precision)
    (or (find-symbol (format nil "%~A-~A" name (symbol-name precision)) :3dm.coalton)
        (error "No concrete Coalton entry point for ~A/~A" name precision)))

  (defun expand-kind-template (form bindings)
    (labels ((class-of-var (v)
               (or (cdr (assoc v bindings)) (error "No kind binding for ~S" v)))
             (precision (v)
               (or (kind-class-precision (class-of-var v))
                   (error "No numerical precision for ~S" v)))
             (target (spec)
               (if (keywordp spec) spec
                   (destructuring-bind (op &rest vars) spec
                     (let* ((ps (mapcar #'precision vars)) (common (apply #'kind-promote ps)))
                       (ecase op
                         (:same (first ps))
                         (:numeric (kind-numeric-precision (first ps)))
                         (:common common)
                         (:floating (if (eq common :r) :f common))
                         (:floating-d (if (eq common :r) :d common))
                         (:rotation (if (every (lambda (p) (eq p :f)) ps) :f :d)))))))
             (convert (v p &optional copy)
               (kind-conversion-form (class-of-var v) v p copy))
             (broadcast (v kind p)
               (if (kind-class-geometry (class-of-var v))
                   (convert v p)
                   (let* ((n (digit-char-p (char (symbol-name kind) 3)))
                          (val (gensym "SCALAR"))
                          (ctor (intern (concatenate 'string "%" (symbol-name kind))
                                        (symbol-package (kind-class kind p)))))
                     `(let ((,val ,(convert v p)))
                        (,ctor ,@(make-list n :initial-element val))))))
             (field (v i)
               (if (kind-class-geometry (class-of-var v))
                   `(,(kind-field (class-of-var v) i) ,v) v))
             (walk (x)
               (cond
                 ((atom x) x)
                 ((eq (car x) 'quote) x)
                 (t
                  (case (car x)
                    (kind-precision (precision (second x)))
                    (kind-specializer `',(class-of-var (second x)))
                    (kfield (field (second x) (third x)))
                    (kstorage (kind-storage-form (class-of-var (second x)) (second x)))
                    (kref (kind-matrix-ref-form (class-of-var (second x))
                                                (second x) (walk (third x)) (walk (fourth x))))
                    (kconvert (convert (second x) (target (third x)) (fourth x)))
                    (kcall
                     (destructuring-bind (op spec &rest args) (cdr x)
                       (let ((p (target spec)))
                         `(,(kind-kernel-symbol op p) ,@(mapcar (lambda (v) (convert v p)) args)))))
                    (kvector
                     (destructuring-bind (kind op a b) (cdr x)
                       (let ((p (kind-promote (precision a) (precision b))))
                         `(,(kind-kernel-symbol op p) ,(broadcast a kind p) ,(broadcast b kind p)))))
                    (kcompare
                     (destructuring-bind (kind relation a b) (cdr x)
                       (let ((n (digit-char-p (char (symbol-name kind) 3))))
                         `(,(if (eq relation '/=) 'or 'and)
                           ,@(loop for i below n
                                   collect `(,relation ,(field a i) ,(field b i)))))))
                    (kfloat-unary
                     (destructuring-bind (op v fallback) (cdr x)
                       (let ((p (precision v)))
                         (if (member p '(:f :d))
                             `(,(kind-kernel-symbol op p) ,v)
                             (walk fallback)))))
                    (kmutate-mat4
                     (destructuring-bind (op m v) (cdr x)
                       (let* ((p (precision m))
                              (numeric (kind-numeric-precision p))
                              (result (gensym "MATRIX"))
                              (dest (kind-class :mat4 numeric))
                              (src (kind-storage-form dest result))
                              (storage (kind-storage-form (class-of-var m) m)))
                         `(let ((,result (,(kind-kernel-symbol op numeric)
                                          ,(convert m numeric) ,(convert v numeric))))
                            ,(if (eq p :fix)
                                 `(dotimes (i 16 ,m)
                                    (setf (aref ,storage i)
                                          (round (aref ,src i))))
                                 `(progn (replace ,storage ,src) ,m))))))
                    (kmrotate
                     (destructuring-bind (m v angle) (cdr x)
                       (let ((p (target (list :floating m))))
                         `(,(kind-kernel-symbol "MAT4-MM" p) ,(convert m p)
                           (,(kind-kernel-symbol "QUAT-MATRIX" p)
                            (,(kind-kernel-symbol "QUAT-ROTATION" p)
                             ,(convert v p) ,(convert angle p)))))))
                    (korthogonalize
                     (destructuring-bind (a b) (cdr x)
                       (let* ((p (kind-promote (precision a) (precision b)))
                              (fn (kind-kernel-symbol "VEC3-CROSS" p))
                              (av (gensym "A")))
                         `(let ((,av ,(convert a p)))
                            (,fn (,fn ,av ,(convert b p)) ,av)))))
                    (kmultiply
                     (destructuring-bind (op a b) (cdr x)
                       (let ((ap (precision a)) (bp (precision b)))
                         (if (and (member ap '(:f :d)) (member bp '(:f :d))
                                  (not (eq ap bp)))
                             `(,(kind-kernel-symbol op
                                  (intern (format nil "~A~A" ap bp) :keyword)) ,a ,b)
                             (walk `(kcall ,op (:common ,a ,b) ,a ,b))))))
                    (kmatnmultiply
                     (destructuring-bind (a b) (cdr x)
                       (let ((p (kind-promote (precision a) (precision b))))
                         `(,(kind-kernel-symbol "MATN-MM" p)
                           ,(kind-matn-form (class-of-var a) a p)
                           ,(kind-matn-form (class-of-var b) b p)))))
                    (krow
                     (destructuring-bind (m i columnp) (cdr x)
                       (let* ((class (class-of-var m)) (n (kind-dimension class))
                              (dest (kind-class (intern (format nil "VEC~D" n) :keyword)
                                                (precision m))))
                         `(,(intern (concatenate 'string "%" (symbol-name dest)) (symbol-package dest))
                           ,@(loop for j below n collect
                                   (kind-matrix-ref-form class m (if columnp j i)
                                                         (if columnp i j)))))))
                    (ksetrow
                     (destructuring-bind (v m i columnp) (cdr x)
                       (let* ((class (class-of-var m)) (n (kind-dimension class))
                              (p (precision m)))
                         `(progn
                            ,@(loop for j below n collect
                                    `(setf ,(kind-matrix-ref-form class m (if columnp j i)
                                                                 (if columnp i j))
                                           ,(kind-coercion-form (field v j) p)))
                            ,v))))
                    (otherwise (mapcar #'walk x)))))))
      (walk form)))

  (defun expand-kind-method (name lambda-list body seal qualifiers)
    (let* ((required (loop for arg in lambda-list
                           until (member arg lambda-list-keywords) collect arg))
           (tail (nthcdr (length required) lambda-list)))
      (labels ((generate (args bindings)
                 (if (null args)
                     (let* ((pairs (reverse bindings))
                            (specialized (mapcar (lambda (p) (list (car p) (cdr p))) pairs))
                            (method `(defmethod ,name ,@qualifiers (,@specialized ,@tail)
                                       ,@(when seal
                                           #+sbcl '((declare (sealable-metaobjects:method-properties
                                                             fast-generic-functions:inlineable)))
                                           #-sbcl nil)
                                       ,@(mapcar (lambda (form) (expand-kind-template form pairs)) body))))
                       (if seal
                           (list method
                                 #+sbcl `(fast-generic-functions:seal-domain
                                          (function ,name) ',(mapcar #'cdr pairs))
                                 #-sbcl nil)
                           (list method)))
                     (let* ((arg (first args))
                            (var (if (consp arg) (first arg) arg))
                            (specializer (if (consp arg) (second arg) t)))
                       (loop for class in (kind-specializers specializer)
                             append (generate (rest args) (acons var class bindings)))))))
        `(progn ,@(generate required nil))))))

(defmacro defkindmethod (name lambda-list &body body)
  "Define a method for each concrete combination of kind specializers.
Kinds are :VEC2, :VEC3, :VEC4, :MAT2, :MAT3, :MAT4, :MATN, :QUAT,
:DQUAT and :REAL. Ordinary CLOS specializers are also accepted.
An optional first body form (:SEAL T) declares methods inlineable and
seals their domains on SBCL. The default is NIL. KIND-PRECISION and
KIND-SPECIALIZER in a body expand to the chosen literal precision and type."
  (if (and (consp (first body)) (member (caar body) '(:seal :qualifiers)))
      (destructuring-bind (&key (seal nil) qualifiers) (pop body)
        (unless (member seal '(nil t)) (error ":SEAL must be T or NIL"))
        (when (and seal qualifiers) (error "Only primary methods can be sealed"))
        (expand-kind-method name lambda-list body seal qualifiers))
      (expand-kind-method name lambda-list body nil nil)))
