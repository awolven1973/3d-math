;;;; Common Lisp interface: precision is selected by concrete CLOS specializers.

(in-package :3dm-def)

(defun %scalar-kind (x)
  (etypecase x (double-float :d) (single-float :f) (rational :r)))

(defun %coerce (x kind)
  (ecase kind
    (:d (coerce x 'double-float))
    (:f (3dm-def::clampf x))
    (:r (rationalize x))
    (:fix (the fixnum (round x)))))

(defun %element-type (kind)
  (ecase kind (:d 'double-float) (:f 'single-float) (:r 'rational) (:fix 'fixnum)))

(defun %storage-kind (a)
  (case (array-element-type a)
    (double-float :d)
    (single-float :f)
    (otherwise
     (loop with kind = :r for i below (array-total-size a)
           for x = (row-major-aref a i)
           do (setf kind (case (%scalar-kind x)
                           (:d :d) (:f (if (eq kind :d) :d :f)) (:r kind)))
           finally (return kind)))))

(defun %geometry-name (v)
  (etypecase v
    (3dm.f:vec2 :vec2)
    (3dm.d:vec2 :vec2)
    (3dm.rat:vec2 :vec2)
    (3dm.fix:vec2 :vec2)
    (3dm.f:vec3 :vec3)
    (3dm.d:vec3 :vec3)
    (3dm.rat:vec3 :vec3)
    (3dm.fix:vec3 :vec3)
    (3dm.f:vec4 :vec4)
    (3dm.d:vec4 :vec4)
    (3dm.rat:vec4 :vec4)
    (3dm.fix:vec4 :vec4)
    (3dm.f:mat2 :mat2)
    (3dm.d:mat2 :mat2)
    (3dm.rat:mat2 :mat2)
    (3dm.fix:mat2 :mat2)
    (3dm.f:mat3 :mat3)
    (3dm.d:mat3 :mat3)
    (3dm.rat:mat3 :mat3)
    (3dm.fix:mat3 :mat3)
    (3dm.f:mat4 :mat4)
    (3dm.d:mat4 :mat4)
    (3dm.rat:mat4 :mat4)
    (3dm.fix:mat4 :mat4)
    (3dm.f:matn :matn)
    (3dm.d:matn :matn)
    (3dm.rat:matn :matn)
    (3dm.fix:matn :matn)
    (3dm.f:quat :quat)
    (3dm.d:quat :quat)
    (3dm.rat:quat :quat)
    (3dm.fix:quat :quat)
    (3dm.f:dquat :dquat)
    (3dm.d:dquat :dquat)
    (3dm.rat:dquat :dquat)
    (3dm.fix:dquat :dquat)))

(defun %components (v)
  (etypecase v
    (3dm.f:vec2 (list (3dm.f::vx2 v) (3dm.f::vy2 v)))
    (3dm.d:vec2 (list (3dm.d::vx2 v) (3dm.d::vy2 v)))
    (3dm.rat:vec2 (list (3dm.rat::vx2 v) (3dm.rat::vy2 v)))
    (3dm.fix:vec2 (list (3dm.fix::vx2 v) (3dm.fix::vy2 v)))
    (3dm.f:vec3 (list (3dm.f::vx3 v) (3dm.f::vy3 v) (3dm.f::vz3 v)))
    (3dm.d:vec3 (list (3dm.d::vx3 v) (3dm.d::vy3 v) (3dm.d::vz3 v)))
    (3dm.rat:vec3 (list (3dm.rat::vx3 v) (3dm.rat::vy3 v) (3dm.rat::vz3 v)))
    (3dm.fix:vec3 (list (3dm.fix::vx3 v) (3dm.fix::vy3 v) (3dm.fix::vz3 v)))
    (3dm.f:vec4 (list (3dm.f::vx4 v) (3dm.f::vy4 v) (3dm.f::vz4 v) (3dm.f::vw4 v)))
    (3dm.d:vec4 (list (3dm.d::vx4 v) (3dm.d::vy4 v) (3dm.d::vz4 v) (3dm.d::vw4 v)))
    (3dm.rat:vec4 (list (3dm.rat::vx4 v) (3dm.rat::vy4 v) (3dm.rat::vz4 v) (3dm.rat::vw4 v)))
    (3dm.fix:vec4 (list (3dm.fix::vx4 v) (3dm.fix::vy4 v) (3dm.fix::vz4 v) (3dm.fix::vw4 v)))
    (3dm.f:quat (list (3dm.f::qx v) (3dm.f::qy v) (3dm.f::qz v) (3dm.f::qw v)))
    (3dm.d:quat (list (3dm.d::qx v) (3dm.d::qy v) (3dm.d::qz v) (3dm.d::qw v)))
    (3dm.rat:quat (list (3dm.rat::qx v) (3dm.rat::qy v) (3dm.rat::qz v) (3dm.rat::qw v)))
    (3dm.fix:quat (list (3dm.fix::qx v) (3dm.fix::qy v) (3dm.fix::qz v) (3dm.fix::qw v)))))

(defun %storage (m)
  (etypecase m
    (3dm.f:mat2 (3dm.f::marr2 m))
    (3dm.d:mat2 (3dm.d::marr2 m))
    (3dm.rat:mat2 (3dm.rat::marr2 m))
    (3dm.fix:mat2 (3dm.fix::marr2 m))
    (3dm.f:mat3 (3dm.f::marr3 m))
    (3dm.d:mat3 (3dm.d::marr3 m))
    (3dm.rat:mat3 (3dm.rat::marr3 m))
    (3dm.fix:mat3 (3dm.fix::marr3 m))
    (3dm.f:mat4 (3dm.f::marr4 m))
    (3dm.d:mat4 (3dm.d::marr4 m))
    (3dm.rat:mat4 (3dm.rat::marr4 m))
    (3dm.fix:mat4 (3dm.fix::marr4 m))
    (3dm.f:matn (3dm.f::marrn m))
    (3dm.d:matn (3dm.d::marrn m))
    (3dm.rat:matn (3dm.rat::marrn m))
    (3dm.fix:matn (3dm.fix::marrn m))))

(defun %dimensions (m)
  (etypecase m
    (3dm.f:mat2 (values 2 2))
    (3dm.d:mat2 (values 2 2))
    (3dm.rat:mat2 (values 2 2))
    (3dm.fix:mat2 (values 2 2))
    (3dm.f:mat3 (values 3 3))
    (3dm.d:mat3 (values 3 3))
    (3dm.rat:mat3 (values 3 3))
    (3dm.fix:mat3 (values 3 3))
    (3dm.f:mat4 (values 4 4))
    (3dm.d:mat4 (values 4 4))
    (3dm.rat:mat4 (values 4 4))
    (3dm.fix:mat4 (values 4 4))
    (3dm.f:matn (values (3dm.f::mrows m) (3dm.f::mcols m)))
    (3dm.d:matn (values (3dm.d::mrows m) (3dm.d::mcols m)))
    (3dm.rat:matn (values (3dm.rat::mrows m) (3dm.rat::mcols m)))
    (3dm.fix:matn (values (3dm.fix::mrows m) (3dm.fix::mcols m)))))

(defun %matrix-ref (m i j)
  (multiple-value-bind (rows cols) (%dimensions m)
    (assert (and (<= 0 i) (< i rows) (<= 0 j) (< j cols)))
    (aref (%storage m) (+ i (* j rows)))))

(defun (setf %matrix-ref) (value m i j)
  (multiple-value-bind (rows cols) (%dimensions m)
    (assert (and (<= 0 i) (< i rows) (<= 0 j) (< j cols)))
    (setf (aref (%storage m) (+ i (* j rows)))
          (%coerce value (%kind m)))))

(defun %kind (v)
  (etypecase v
    (real (%scalar-kind v))
    (array (%storage-kind v))
    ((or 3dm.f:vec2 3dm.f:vec3 3dm.f:vec4 3dm.f:mat2 3dm.f:mat3 3dm.f:mat4 3dm.f:matn 3dm.f:quat 3dm.f:dquat) :f)
    ((or 3dm.d:vec2 3dm.d:vec3 3dm.d:vec4 3dm.d:mat2 3dm.d:mat3 3dm.d:mat4 3dm.d:matn 3dm.d:quat 3dm.d:dquat) :d)
    ((or 3dm.rat:vec2 3dm.rat:vec3 3dm.rat:vec4 3dm.rat:mat2 3dm.rat:mat3 3dm.rat:mat4 3dm.rat:matn 3dm.rat:quat 3dm.rat:dquat) :r)
    ((or 3dm.fix:vec2 3dm.fix:vec3 3dm.fix:vec4 3dm.fix:mat2 3dm.fix:mat3 3dm.fix:mat4 3dm.fix:matn 3dm.fix:quat 3dm.fix:dquat) :fix)))

(defun %common-kind (&rest operands)
  (apply #'3dm-def::kind-promote (mapcar #'%kind operands)))

(defun %construct (name kind components)
  (apply (symbol-function (3dm-def::kind-class name kind)) components))

(defun %fixed-matrix (n kind elements)
  (%construct (intern (format nil "MAT~D" n) :keyword) kind elements))

(defun %matn (rows cols kind elements &key column-major (fixed t))
  (check-type rows 3dm-def::mat-dim)
  (check-type cols 3dm-def::mat-dim)
  (when (and fixed (= rows cols) (member rows '(2 3 4)))
    (return-from %matn
      (%fixed-matrix rows kind (typecase elements (null nil)
                                    (real (make-list (* rows cols) :initial-element elements))
                                    (sequence (coerce elements 'list))))))
  (let ((data (make-array (* rows cols) :element-type (%element-type kind)
                          :initial-element (%coerce 0 kind))))
    (typecase elements
      (null)
      (real (fill data (%coerce elements kind)))
      (sequence
       (loop for x across (coerce elements 'vector)
             for k below (length data)
             do (setf (aref data (if column-major k
                                    (+ (floor k cols) (* (mod k cols) rows))))
                      (%coerce x kind)))))
    (funcall (symbol-function (intern "%MATN"
                             (symbol-package (3dm-def::kind-class :matn kind))))
             rows cols data)))

(defun %matrix-elements (m)
  (multiple-value-bind (rows cols) (%dimensions m)
    (loop for i below rows append
          (loop for j below cols collect (%matrix-ref m i j)))))

(defun %convert (v kind &optional copy)
  ;; Explicit conversions for dynamically typed inputs. Geometric operators
  ;; call the statically selected conversion or numerical kernel instead.
  (when (and (not copy) (eq (%kind v) kind)) (return-from %convert v))
  (if (realp v)
      (%coerce v kind)
      (case (%geometry-name v)
        ((:vec2 :vec3 :vec4 :quat)
         (%construct (%geometry-name v) kind (%components v)))
        (:dquat
         (let* ((pkg (symbol-package (class-name (class-of v))))
                (r (funcall (symbol-function (intern "QREAL" pkg)) v))
                (d (funcall (symbol-function (intern "QDUAL" pkg)) v)))
           (%construct :dquat kind
                           (list (%convert r kind copy) (%convert d kind copy)))))
        (otherwise
         (multiple-value-bind (rows cols) (%dimensions v)
           (%matn rows cols kind (%matrix-elements v)
                      :fixed (not (eq (%geometry-name v) :matn))))))))

(defun %array-matrix (a kind)
  (check-type a (array * (* *)))
  (%matn (array-dimension a 0) (array-dimension a 1) kind
             (loop for i below (array-total-size a) collect (row-major-aref a i)) :fixed nil))

(defun %dynamic-matrix (m kind)
  (if (arrayp m) (%array-matrix m kind)
      (multiple-value-bind (rows cols) (%dimensions m)
        (%matn rows cols kind (%matrix-elements m) :fixed nil))))

(defun %rank2-array (m kind)
  (multiple-value-bind (rows cols) (%dimensions m)
    (make-array (list rows cols) :element-type (%element-type kind)
                :initial-contents (loop for i below rows collect
                                       (loop for j below cols collect (%matrix-ref m i j))))))

(defun %eye (n kind)
  (%matn n n kind (loop for i below n append
                           (loop for j below n collect (if (= i j) 1 0)))))

;; Only the ordinary array bridge selects a kernel based on runtime precision.
(defmacro %kernel (name kind &rest args)
  `(ecase ,kind
     ,@(loop for k in '(:d :f :r)
             collect `(,k (,(3dm-def::kind-kernel-symbol name k) ,@args)))))

(defun %real-array-p (a)
  (or (member (array-element-type a) '(single-float double-float))
      (loop for i below (array-total-size a) always (realp (row-major-aref a i)))))

(in-package :3dm)

(3dm-def:defkindmethod vx ((v :vec2))
  (:seal t)
  (3dm-def::kfield v 0))

(3dm-def:defkindmethod vy ((v :vec2))
  (:seal t)
  (3dm-def::kfield v 1))

(3dm-def:defkindmethod binary-v+ ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-ADD" a b))

(3dm-def:defkindmethod binary-v+ ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-ADD" a b))

(3dm-def:defkindmethod binary-v+ ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-ADD" a b))

(3dm-def:defkindmethod binary-v- ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-SUB" a b))

(3dm-def:defkindmethod binary-v- ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-SUB" a b))

(3dm-def:defkindmethod binary-v- ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-SUB" a b))

(3dm-def:defkindmethod binary-v* ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-MUL" a b))

(3dm-def:defkindmethod binary-v* ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-MUL" a b))

(3dm-def:defkindmethod binary-v* ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-MUL" a b))

(3dm-def:defkindmethod binary-v/ ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-DIV" a b))

(3dm-def:defkindmethod binary-v/ ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-DIV" a b))

(3dm-def:defkindmethod binary-v/ ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kvector :vec2 "VEC2-DIV" a b))

(3dm-def:defkindmethod binary-v= ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 = a b))

(3dm-def:defkindmethod binary-v= ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec2 = b a))

(3dm-def:defkindmethod binary-v= ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 = a b))

(3dm-def:defkindmethod binary-v/= ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 /= a b))

(3dm-def:defkindmethod binary-v/= ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec2 /= b a))

(3dm-def:defkindmethod binary-v/= ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 /= a b))

(3dm-def:defkindmethod binary-v< ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 < a b))

(3dm-def:defkindmethod binary-v< ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec2 < b a))

(3dm-def:defkindmethod binary-v< ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 < a b))

(3dm-def:defkindmethod binary-v<= ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 <= a b))

(3dm-def:defkindmethod binary-v<= ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec2 <= b a))

(3dm-def:defkindmethod binary-v<= ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 <= a b))

(3dm-def:defkindmethod binary-v> ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 > a b))

(3dm-def:defkindmethod binary-v> ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec2 > b a))

(3dm-def:defkindmethod binary-v> ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 > a b))

(3dm-def:defkindmethod binary-v>= ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 >= a b))

(3dm-def:defkindmethod binary-v>= ((a :vec2) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec2 >= b a))

(3dm-def:defkindmethod binary-v>= ((a :real) (b :vec2))
  (:seal t)
  (3dm-def::kcompare :vec2 >= a b))

(3dm-def:defkindmethod v. ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kcall "VEC2-DOT" (:common a b) a b))

(3dm-def:defkindmethod vsqrdistance ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kcall "VEC2-SQRDISTANCE" (:common a b) a b))

(3dm-def:defkindmethod vsqrlength ((v :vec2))
  (:seal t)
  (3dm-def::kcall "VEC2-SQRLENGTH" (:numeric v) v))

(3dm-def:defkindmethod vlength ((v :vec2))
  (:seal t)
  (3dm-def::kfloat-unary "VEC2-LENGTH" v
    (sqrt (vsqrlength v))))

(3dm-def:defkindmethod vunit ((v :vec2))
  (:seal t)
  (3dm-def::kfloat-unary "VEC2-UNIT" v
    (binary-v/ v (vlength v))))

(3dm-def:defkindmethod v2norm ((v :vec2))
  (:seal t)
  (vlength v))

(3dm-def:defkindmethod vdistance ((a :vec2) (b :vec2))
  (:seal t)
  (sqrt (vsqrdistance a b)))

(3dm-def:defkindmethod vangle ((a :vec2) (b :vec2))
  (:seal t)
  (3dm-def::kcall "VEC2-ANGLE" (:floating a b) a b))

(3dm-def:defkindmethod lerp ((a :vec2) (b :vec2) (s :real))
  (:seal t)
  (3dm-def::kcall "VEC2-LERP" (:common a b s) a b s))

(3dm-def:defkindmethod vcopy ((v :vec2))
  (:seal t)
  (3dm-def::kconvert v (:same v) t))

(3dm-def:defkindmethod marr ((m :mat2))
  (:seal t)
  (3dm-def::kstorage m))

(3dm-def:defkindmethod mcopy ((m :mat2))
  (:seal t)
  (3dm-def::kconvert m (:same m) t))

(3dm-def:defkindmethod mtranspose ((m :mat2))
  (:seal t)
  (3dm-def::kcall "MAT2-TRANSPOSE" (:numeric m) m))

(3dm-def:defkindmethod mdet ((m :mat2))
  (:seal t)
  (3dm-def::kcall "MAT2-DET" (:numeric m) m))

(3dm-def:defkindmethod minv ((m :mat2))
  (:seal t)
  (3dm-def::kcall "MAT2-INVERSE" (:numeric m) m))

(3dm-def:defkindmethod mrow ((m :mat2) (i fixnum))
  (:seal t)
  (assert (<= 0 i 1))
  (3dm-def::krow m i nil))

(3dm-def:defkindmethod (setf mrow) ((v :vec2) (m :mat2) (i fixnum))
  (assert (<= 0 i 1))
  (3dm-def::ksetrow v m i nil))

(3dm-def:defkindmethod mcol ((m :mat2) (i fixnum))
  (:seal t)
  (assert (<= 0 i 1))
  (3dm-def::krow m i t))

(3dm-def:defkindmethod (setf mcol) ((v :vec2) (m :mat2) (i fixnum))
  (assert (<= 0 i 1))
  (3dm-def::ksetrow v m i t))

(3dm-def:defkindmethod binary-m* ((a :mat2) (b :mat2))
  (:seal t)
  (3dm-def::kmultiply "MAT2-MM" a b))

(3dm-def:defkindmethod binary-m* ((a :mat2) (b :vec2))
  (:seal t)
  (3dm-def::kmultiply "MAT2-MV" a b))

(3dm-def:defkindmethod binary-m* ((a :vec2) (b :mat2))
  (:seal t)
  (3dm-def::kmultiply "MAT2-MV" b a))

(3dm-def:defkindmethod vx ((v :vec3))
  (:seal t)
  (3dm-def::kfield v 0))

(3dm-def:defkindmethod vy ((v :vec3))
  (:seal t)
  (3dm-def::kfield v 1))

(3dm-def:defkindmethod vz ((v :vec3))
  (:seal t)
  (3dm-def::kfield v 2))

(3dm-def:defkindmethod binary-v+ ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-ADD" a b))

(3dm-def:defkindmethod binary-v+ ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-ADD" a b))

(3dm-def:defkindmethod binary-v+ ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-ADD" a b))

(3dm-def:defkindmethod binary-v- ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-SUB" a b))

(3dm-def:defkindmethod binary-v- ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-SUB" a b))

(3dm-def:defkindmethod binary-v- ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-SUB" a b))

(3dm-def:defkindmethod binary-v* ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-MUL" a b))

(3dm-def:defkindmethod binary-v* ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-MUL" a b))

(3dm-def:defkindmethod binary-v* ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-MUL" a b))

(3dm-def:defkindmethod binary-v/ ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-DIV" a b))

(3dm-def:defkindmethod binary-v/ ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-DIV" a b))

(3dm-def:defkindmethod binary-v/ ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kvector :vec3 "VEC3-DIV" a b))

(3dm-def:defkindmethod binary-v= ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 = a b))

(3dm-def:defkindmethod binary-v= ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec3 = b a))

(3dm-def:defkindmethod binary-v= ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 = a b))

(3dm-def:defkindmethod binary-v/= ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 /= a b))

(3dm-def:defkindmethod binary-v/= ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec3 /= b a))

(3dm-def:defkindmethod binary-v/= ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 /= a b))

(3dm-def:defkindmethod binary-v< ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 < a b))

(3dm-def:defkindmethod binary-v< ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec3 < b a))

(3dm-def:defkindmethod binary-v< ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 < a b))

(3dm-def:defkindmethod binary-v<= ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 <= a b))

(3dm-def:defkindmethod binary-v<= ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec3 <= b a))

(3dm-def:defkindmethod binary-v<= ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 <= a b))

(3dm-def:defkindmethod binary-v> ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 > a b))

(3dm-def:defkindmethod binary-v> ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec3 > b a))

(3dm-def:defkindmethod binary-v> ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 > a b))

(3dm-def:defkindmethod binary-v>= ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 >= a b))

(3dm-def:defkindmethod binary-v>= ((a :vec3) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec3 >= b a))

(3dm-def:defkindmethod binary-v>= ((a :real) (b :vec3))
  (:seal t)
  (3dm-def::kcompare :vec3 >= a b))

(3dm-def:defkindmethod v. ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcall "VEC3-DOT" (:common a b) a b))

(3dm-def:defkindmethod vsqrdistance ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcall "VEC3-SQRDISTANCE" (:common a b) a b))

(3dm-def:defkindmethod vsqrlength ((v :vec3))
  (:seal t)
  (3dm-def::kcall "VEC3-SQRLENGTH" (:numeric v) v))

(3dm-def:defkindmethod vlength ((v :vec3))
  (:seal t)
  (3dm-def::kfloat-unary "VEC3-LENGTH" v
    (sqrt (vsqrlength v))))

(3dm-def:defkindmethod vunit ((v :vec3))
  (:seal t)
  (3dm-def::kfloat-unary "VEC3-UNIT" v
    (binary-v/ v (vlength v))))

(3dm-def:defkindmethod v2norm ((v :vec3))
  (:seal t)
  (vlength v))

(3dm-def:defkindmethod vdistance ((a :vec3) (b :vec3))
  (:seal t)
  (sqrt (vsqrdistance a b)))

(3dm-def:defkindmethod vangle ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcall "VEC3-ANGLE" (:floating a b) a b))

(3dm-def:defkindmethod lerp ((a :vec3) (b :vec3) (s :real))
  (:seal t)
  (3dm-def::kcall "VEC3-LERP" (:common a b s) a b s))

(3dm-def:defkindmethod vcopy ((v :vec3))
  (:seal t)
  (3dm-def::kconvert v (:same v) t))

(3dm-def:defkindmethod marr ((m :mat3))
  (:seal t)
  (3dm-def::kstorage m))

(3dm-def:defkindmethod mcopy ((m :mat3))
  (:seal t)
  (3dm-def::kconvert m (:same m) t))

(3dm-def:defkindmethod mtranspose ((m :mat3))
  (:seal t)
  (3dm-def::kcall "MAT3-TRANSPOSE" (:numeric m) m))

(3dm-def:defkindmethod mdet ((m :mat3))
  (:seal t)
  (3dm-def::kcall "MAT3-DET" (:numeric m) m))

(3dm-def:defkindmethod minv ((m :mat3))
  (:seal t)
  (3dm-def::kcall "MAT3-INVERSE" (:numeric m) m))

(3dm-def:defkindmethod mrow ((m :mat3) (i fixnum))
  (:seal t)
  (assert (<= 0 i 2))
  (3dm-def::krow m i nil))

(3dm-def:defkindmethod (setf mrow) ((v :vec3) (m :mat3) (i fixnum))
  (assert (<= 0 i 2))
  (3dm-def::ksetrow v m i nil))

(3dm-def:defkindmethod mcol ((m :mat3) (i fixnum))
  (:seal t)
  (assert (<= 0 i 2))
  (3dm-def::krow m i t))

(3dm-def:defkindmethod (setf mcol) ((v :vec3) (m :mat3) (i fixnum))
  (assert (<= 0 i 2))
  (3dm-def::ksetrow v m i t))

(3dm-def:defkindmethod binary-m* ((a :mat3) (b :mat3))
  (:seal t)
  (3dm-def::kmultiply "MAT3-MM" a b))

(3dm-def:defkindmethod binary-m* ((a :mat3) (b :vec3))
  (:seal t)
  (3dm-def::kmultiply "MAT3-MV" a b))

(3dm-def:defkindmethod binary-m* ((a :vec3) (b :mat3))
  (:seal t)
  (3dm-def::kmultiply "MAT3-MV" b a))

(3dm-def:defkindmethod vx ((v :vec4))
  (:seal t)
  (3dm-def::kfield v 0))

(3dm-def:defkindmethod vy ((v :vec4))
  (:seal t)
  (3dm-def::kfield v 1))

(3dm-def:defkindmethod vz ((v :vec4))
  (:seal t)
  (3dm-def::kfield v 2))

(3dm-def:defkindmethod vw ((v :vec4))
  (:seal t)
  (3dm-def::kfield v 3))

(3dm-def:defkindmethod binary-v+ ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-ADD" a b))

(3dm-def:defkindmethod binary-v+ ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-ADD" a b))

(3dm-def:defkindmethod binary-v+ ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-ADD" a b))

(3dm-def:defkindmethod binary-v- ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-SUB" a b))

(3dm-def:defkindmethod binary-v- ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-SUB" a b))

(3dm-def:defkindmethod binary-v- ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-SUB" a b))

(3dm-def:defkindmethod binary-v* ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-MUL" a b))

(3dm-def:defkindmethod binary-v* ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-MUL" a b))

(3dm-def:defkindmethod binary-v* ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-MUL" a b))

(3dm-def:defkindmethod binary-v/ ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-DIV" a b))

(3dm-def:defkindmethod binary-v/ ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-DIV" a b))

(3dm-def:defkindmethod binary-v/ ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kvector :vec4 "VEC4-DIV" a b))

(3dm-def:defkindmethod binary-v= ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 = a b))

(3dm-def:defkindmethod binary-v= ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec4 = b a))

(3dm-def:defkindmethod binary-v= ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 = a b))

(3dm-def:defkindmethod binary-v/= ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 /= a b))

(3dm-def:defkindmethod binary-v/= ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec4 /= b a))

(3dm-def:defkindmethod binary-v/= ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 /= a b))

(3dm-def:defkindmethod binary-v< ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 < a b))

(3dm-def:defkindmethod binary-v< ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec4 < b a))

(3dm-def:defkindmethod binary-v< ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 < a b))

(3dm-def:defkindmethod binary-v<= ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 <= a b))

(3dm-def:defkindmethod binary-v<= ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec4 <= b a))

(3dm-def:defkindmethod binary-v<= ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 <= a b))

(3dm-def:defkindmethod binary-v> ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 > a b))

(3dm-def:defkindmethod binary-v> ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec4 > b a))

(3dm-def:defkindmethod binary-v> ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 > a b))

(3dm-def:defkindmethod binary-v>= ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 >= a b))

(3dm-def:defkindmethod binary-v>= ((a :vec4) (b :real))
  (:seal t)
  (3dm-def::kcompare :vec4 >= b a))

(3dm-def:defkindmethod binary-v>= ((a :real) (b :vec4))
  (:seal t)
  (3dm-def::kcompare :vec4 >= a b))

(3dm-def:defkindmethod v. ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kcall "VEC4-DOT" (:common a b) a b))

(3dm-def:defkindmethod vsqrdistance ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kcall "VEC4-SQRDISTANCE" (:common a b) a b))

(3dm-def:defkindmethod vsqrlength ((v :vec4))
  (:seal t)
  (3dm-def::kcall "VEC4-SQRLENGTH" (:numeric v) v))

(3dm-def:defkindmethod vlength ((v :vec4))
  (:seal t)
  (3dm-def::kfloat-unary "VEC4-LENGTH" v
    (sqrt (vsqrlength v))))

(3dm-def:defkindmethod vunit ((v :vec4))
  (:seal t)
  (3dm-def::kfloat-unary "VEC4-UNIT" v
    (binary-v/ v (vlength v))))

(3dm-def:defkindmethod v2norm ((v :vec4))
  (:seal t)
  (vlength v))

(3dm-def:defkindmethod vdistance ((a :vec4) (b :vec4))
  (:seal t)
  (sqrt (vsqrdistance a b)))

(3dm-def:defkindmethod vangle ((a :vec4) (b :vec4))
  (:seal t)
  (3dm-def::kcall "VEC4-ANGLE" (:floating a b) a b))

(3dm-def:defkindmethod lerp ((a :vec4) (b :vec4) (s :real))
  (:seal t)
  (3dm-def::kcall "VEC4-LERP" (:common a b s) a b s))

(3dm-def:defkindmethod vcopy ((v :vec4))
  (:seal t)
  (3dm-def::kconvert v (:same v) t))

(3dm-def:defkindmethod marr ((m :mat4))
  (:seal t)
  (3dm-def::kstorage m))

(3dm-def:defkindmethod mcopy ((m :mat4))
  (:seal t)
  (3dm-def::kconvert m (:same m) t))

(3dm-def:defkindmethod mtranspose ((m :mat4))
  (:seal t)
  (3dm-def::kcall "MAT4-TRANSPOSE" (:numeric m) m))

(3dm-def:defkindmethod mdet ((m :mat4))
  (:seal t)
  (3dm-def::kcall "MAT4-DET" (:numeric m) m))

(3dm-def:defkindmethod minv ((m :mat4))
  (:seal t)
  (3dm-def::kcall "MAT4-INVERSE" (:numeric m) m))

(3dm-def:defkindmethod mrow ((m :mat4) (i fixnum))
  (:seal t)
  (assert (<= 0 i 3))
  (3dm-def::krow m i nil))

(3dm-def:defkindmethod (setf mrow) ((v :vec4) (m :mat4) (i fixnum))
  (assert (<= 0 i 3))
  (3dm-def::ksetrow v m i nil))

(3dm-def:defkindmethod mcol ((m :mat4) (i fixnum))
  (:seal t)
  (assert (<= 0 i 3))
  (3dm-def::krow m i t))

(3dm-def:defkindmethod (setf mcol) ((v :vec4) (m :mat4) (i fixnum))
  (assert (<= 0 i 3))
  (3dm-def::ksetrow v m i t))

(3dm-def:defkindmethod binary-m* ((a :mat4) (b :mat4))
  (:seal t)
  (3dm-def::kmultiply "MAT4-MM" a b))

(3dm-def:defkindmethod binary-m* ((a :mat4) (b :vec4))
  (:seal t)
  (3dm-def::kmultiply "MAT4-MV" a b))

(3dm-def:defkindmethod binary-m* ((a :vec4) (b :mat4))
  (:seal t)
  (3dm-def::kmultiply "MAT4-MV" b a))

(3dm-def:defkindmethod qx ((q :quat))
  (:seal t)
  (3dm-def::kfield q 0))

(defmethod vx ((v vector)) (aref v 0))
(defmethod vx ((v list)) (nth 0 v))

(defmethod qx ((v vector)) (aref v 0))
(defmethod qx ((v list)) (nth 0 v))

(3dm-def:defkindmethod qy ((q :quat))
  (:seal t)
  (3dm-def::kfield q 1))

(defmethod vy ((v vector)) (aref v 1))
(defmethod vy ((v list)) (nth 1 v))

(defmethod qy ((v vector)) (aref v 1))
(defmethod qy ((v list)) (nth 1 v))

(3dm-def:defkindmethod qz ((q :quat))
  (:seal t)
  (3dm-def::kfield q 2))

(defmethod vz ((v vector)) (aref v 2))
(defmethod vz ((v list)) (nth 2 v))

(defmethod qz ((v vector)) (aref v 2))
(defmethod qz ((v list)) (nth 2 v))

(3dm-def:defkindmethod qw ((q :quat))
  (:seal t)
  (3dm-def::kfield q 3))

(defmethod vw ((v vector)) (aref v 3))
(defmethod vw ((v list)) (nth 3 v))

(defmethod qw ((v vector)) (aref v 3))
(defmethod qw ((v list)) (nth 3 v))

(defmethod binary-v+ ((a real) (b real)) (+ a b))

(defmethod binary-v- ((a real) (b real)) (- a b))

(defmethod binary-v* ((a real) (b real)) (* a b))

(defmethod binary-v/ ((a real) (b real)) (/ a b))

(defmethod binary-v= ((a real) (b real)) (= a b))

(defmethod binary-v/= ((a real) (b real)) (/= a b))

(defmethod binary-v< ((a real) (b real)) (< a b))

(defmethod binary-v<= ((a real) (b real)) (<= a b))

(defmethod binary-v> ((a real) (b real)) (> a b))

(defmethod binary-v>= ((a real) (b real)) (>= a b))

(3dm-def:defkindmethod vc ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::kcall "VEC3-CROSS" (:common a b) a b))

(3dm-def:defkindmethod orthogonalize ((a :vec3) (b :vec3))
  (:seal t)
  (3dm-def::korthogonalize a b))

(3dm-def:defkindmethod coerce-to-double-float ((v :vec2))
  (:seal t)
  (3dm-def::kconvert v :d))

(3dm-def:defkindmethod coerce-to-single-float ((v :vec2))
  (:seal t)
  (3dm-def::kconvert v :f))

(3dm-def:defkindmethod coerce-to-double-float ((v :vec3))
  (:seal t)
  (3dm-def::kconvert v :d))

(3dm-def:defkindmethod coerce-to-single-float ((v :vec3))
  (:seal t)
  (3dm-def::kconvert v :f))

(3dm-def:defkindmethod coerce-to-double-float ((v :vec4))
  (:seal t)
  (3dm-def::kconvert v :d))

(3dm-def:defkindmethod coerce-to-single-float ((v :vec4))
  (:seal t)
  (3dm-def::kconvert v :f))

(3dm-def:defkindmethod coerce-to-double-float ((v :mat2))
  (:seal t)
  (3dm-def::kconvert v :d))

(3dm-def:defkindmethod coerce-to-single-float ((v :mat2))
  (:seal t)
  (3dm-def::kconvert v :f))

(3dm-def:defkindmethod coerce-to-double-float ((v :mat3))
  (:seal t)
  (3dm-def::kconvert v :d))

(3dm-def:defkindmethod coerce-to-single-float ((v :mat3))
  (:seal t)
  (3dm-def::kconvert v :f))

(3dm-def:defkindmethod coerce-to-double-float ((v :mat4))
  (:seal t)
  (3dm-def::kconvert v :d))

(3dm-def:defkindmethod coerce-to-single-float ((v :mat4))
  (:seal t)
  (3dm-def::kconvert v :f))

(3dm-def:defkindmethod coerce-to-double-float ((v :matn))
  (:seal t)
  (3dm-def::kconvert v :d))

(3dm-def:defkindmethod coerce-to-single-float ((v :matn))
  (:seal t)
  (3dm-def::kconvert v :f))

(3dm-def:defkindmethod coerce-to-double-float ((v :quat))
  (:seal t)
  (3dm-def::kconvert v :d))

(3dm-def:defkindmethod coerce-to-single-float ((v :quat))
  (:seal t)
  (3dm-def::kconvert v :f))

(3dm-def:defkindmethod coerce-to-double-float ((v :dquat))
  (:seal t)
  (3dm-def::kconvert v :d))

(3dm-def:defkindmethod coerce-to-single-float ((v :dquat))
  (:seal t)
  (3dm-def::kconvert v :f))

(defmethod coerce-to-double-float ((v real)) (coerce v 'double-float))
(defmethod coerce-to-single-float ((v real)) (3dm-def::clampf v))
(defmethod lerp ((a list) (b list) (s real))
  (mapcar (lambda (x y) (+ (* (- 1 s) x) (* s y))) a b))
(defmethod lerp ((a vector) (b vector) (s real))
  (map 'vector (lambda (x y) (+ (* (- 1 s) x) (* s y))) a b))

(3dm-def:defkindmethod qconjugate ((q :quat))
  (:seal t)
  (3dm-def::kcall "QUAT-CONJUGATE" (:numeric q) q))

(3dm-def:defkindmethod binary-q* ((a :quat) (b :quat))
  (:seal t)
  (3dm-def::kcall "QUAT-MUL" (:common a b) a b))

(3dm-def:defkindmethod lerp ((a :quat) (b :quat) (s :real))
  (:seal t)
  (3dm-def::kcall "QUAT-LERP" (:common a b s) a b s))

(3dm-def:defkindmethod qrotation ((v :vec3) (theta :real))
  (:seal t)
  (3dm-def::kcall "QUAT-ROTATION" (:rotation v theta) v theta))

(3dm-def:defkindmethod quaternion-from-to ((u :vec3) (v :vec3))
  (:seal t)
  (3dm-def::kcall "QUAT-FROM-TO" (:floating-d u v) u v))

(3dm-def:defkindmethod rotate-vector ((v :vec3) (q :quat))
  (:seal t)
  (3dm-def::kcall "QUAT-ROTATE-VECTOR" (:common v q) v q))

(3dm-def:defkindmethod quaternion-x-axis ((q :quat))
  (:seal t)
  (3dm-def::kcall "QUAT-X-AXIS" (:floating q) q))

(3dm-def:defkindmethod quaternion-y-axis ((q :quat))
  (:seal t)
  (3dm-def::kcall "QUAT-Y-AXIS" (:floating q) q))

(3dm-def:defkindmethod quaternion-z-axis ((q :quat))
  (:seal t)
  (3dm-def::kcall "QUAT-Z-AXIS" (:floating q) q))

(3dm-def:defkindmethod matrix-from-quaternion ((q :quat))
  (:seal t)
  (3dm-def::kcall "QUAT-MATRIX" (:numeric q) q))

(3dm-def:defkindmethod mlookat ((eye :vec3) (target :vec3) (up :vec3))
  (:seal t)
  (3dm-def::kcall "LOOKAT-RH" (:floating eye target up) eye target up))

(3dm-def:defkindmethod nmtranslate ((m :mat4) (v :vec3))
  (:seal t)
  (3dm-def::kmutate-mat4 "MAT4-TRANSLATE" m v))

(3dm-def:defkindmethod nmscale ((m :mat4) (v :vec3))
  (:seal t)
  (3dm-def::kmutate-mat4 "MAT4-SCALE" m v))

(3dm-def:defkindmethod mrotate ((m :mat4) (v :vec3) (angle :real))
  (:seal t)
  (3dm-def::kmrotate m v angle))

(3dm-def:defkindmethod marr ((m :matn))
  (:seal t)
  (3dm-def::kstorage m))

(3dm-def:defkindmethod mcopy ((m :matn))
  (:seal t)
  (3dm-def::kconvert m (:same m) t))

(3dm-def:defkindmethod mtranspose ((m :matn))
  (:seal t)
  (multiple-value-bind (rows cols) (3dm-def::%dimensions m)
    (3dm-def::%matn cols rows (3dm-def::kind-precision m)
               (loop for j below cols append (loop for i below rows collect (3dm-def::kref m i j)))
               :fixed nil)))

(3dm-def:defkindmethod binary-m* ((a :matn) (b :matn))
  (:seal t)
  (3dm-def::kmatnmultiply a b))

(3dm-def:defkindmethod binary-m* ((a :matn) (b :mat2))
  (:seal t)
  (3dm-def::kmatnmultiply a b))

(3dm-def:defkindmethod binary-m* ((a :mat2) (b :matn))
  (:seal t)
  (3dm-def::kmatnmultiply a b))

(3dm-def:defkindmethod binary-m* ((a :matn) (b :mat3))
  (:seal t)
  (3dm-def::kmatnmultiply a b))

(3dm-def:defkindmethod binary-m* ((a :mat3) (b :matn))
  (:seal t)
  (3dm-def::kmatnmultiply a b))

(3dm-def:defkindmethod binary-m* ((a :matn) (b :mat4))
  (:seal t)
  (3dm-def::kmatnmultiply a b))

(3dm-def:defkindmethod binary-m* ((a :mat4) (b :matn))
  (:seal t)
  (3dm-def::kmatnmultiply a b))

(defmethod binary-m* ((a array) (b array))
  (check-type a (array * (* *)))
  (check-type b (array * (* *)))
  (cond
    ((and (typep a '(simple-array double-float (* *)))
          (typep b '(simple-array double-float (* *))))
     (3dm-def::coalton-simple-array-multiply a b double-float double-float double-float))
    ((and (typep a '(simple-array single-float (* *)))
          (typep b '(simple-array single-float (* *))))
     (3dm-def::coalton-simple-array-multiply a b single-float single-float single-float))
    ((and (typep a '(simple-array single-float (* *)))
          (typep b '(simple-array double-float (* *))))
     (3dm-def::coalton-simple-array-multiply a b single-float double-float double-float))
    ((and (typep a '(simple-array double-float (* *)))
          (typep b '(simple-array single-float (* *))))
     (3dm-def::coalton-simple-array-multiply a b double-float single-float double-float))
    ((and (3dm-def::%real-array-p a) (3dm-def::%real-array-p b))
     (let ((kind (3dm-def::%common-kind a b)))
       (3dm-def::%rank2-array (3dm-def::%kernel "MATN-MM" kind
                                     (3dm-def::%array-matrix a kind)
                                     (3dm-def::%array-matrix b kind)) kind)))
    ;; Keep the original general numeric array path for non-real elements.
    (t (3dm-def::binary-m*-simple-array a b number number t))))

(3dm-def:defkindmethod binary-m* ((a :mat2) (b array))
  (let ((kind (3dm-def::%common-kind a b)))
    (3dm-def::%rank2-array (3dm-def::%kernel "MATN-MM" kind (3dm-def::%dynamic-matrix a kind) (3dm-def::%dynamic-matrix b kind)) kind)))

(3dm-def:defkindmethod binary-m* ((a array) (b :mat2))
  (let ((kind (3dm-def::%common-kind a b)))
    (3dm-def::%rank2-array (3dm-def::%kernel "MATN-MM" kind (3dm-def::%dynamic-matrix a kind) (3dm-def::%dynamic-matrix b kind)) kind)))

(3dm-def:defkindmethod binary-m* ((a :mat3) (b array))
  (let ((kind (3dm-def::%common-kind a b)))
    (3dm-def::%rank2-array (3dm-def::%kernel "MATN-MM" kind (3dm-def::%dynamic-matrix a kind) (3dm-def::%dynamic-matrix b kind)) kind)))

(3dm-def:defkindmethod binary-m* ((a array) (b :mat3))
  (let ((kind (3dm-def::%common-kind a b)))
    (3dm-def::%rank2-array (3dm-def::%kernel "MATN-MM" kind (3dm-def::%dynamic-matrix a kind) (3dm-def::%dynamic-matrix b kind)) kind)))

(3dm-def:defkindmethod binary-m* ((a :mat4) (b array))
  (let ((kind (3dm-def::%common-kind a b)))
    (3dm-def::%rank2-array (3dm-def::%kernel "MATN-MM" kind (3dm-def::%dynamic-matrix a kind) (3dm-def::%dynamic-matrix b kind)) kind)))

(3dm-def:defkindmethod binary-m* ((a array) (b :mat4))
  (let ((kind (3dm-def::%common-kind a b)))
    (3dm-def::%rank2-array (3dm-def::%kernel "MATN-MM" kind (3dm-def::%dynamic-matrix a kind) (3dm-def::%dynamic-matrix b kind)) kind)))

(3dm-def:defkindmethod binary-m* ((a :matn) (b array))
  (let ((kind (3dm-def::%common-kind a b)))
    (3dm-def::%rank2-array (3dm-def::%kernel "MATN-MM" kind (3dm-def::%dynamic-matrix a kind) (3dm-def::%dynamic-matrix b kind)) kind)))

(3dm-def:defkindmethod binary-m* ((a array) (b :matn))
  (let ((kind (3dm-def::%common-kind a b)))
    (3dm-def::%rank2-array (3dm-def::%kernel "MATN-MM" kind (3dm-def::%dynamic-matrix a kind) (3dm-def::%dynamic-matrix b kind)) kind)))

(defun v+ (val &rest vals)
  (if vals (reduce #'binary-v+ vals :initial-value val) val))

(define-compiler-macro v+ (val &rest vals)
  (if vals (reduce (lambda (a b) (list 'binary-v+ a b)) vals :initial-value val)
      val))

(defun v- (val &rest vals)
  (if vals (reduce #'binary-v- vals :initial-value val) (binary-v* -1 val)))

(define-compiler-macro v- (val &rest vals)
  (if vals (reduce (lambda (a b) (list 'binary-v- a b)) vals :initial-value val)
      (list 'binary-v* -1 val)))

(defun v* (val &rest vals)
  (if vals (reduce #'binary-v* vals :initial-value val) val))

(define-compiler-macro v* (val &rest vals)
  (if vals (reduce (lambda (a b) (list 'binary-v* a b)) vals :initial-value val)
      val))

(defun v/ (val &rest vals)
  (if vals (reduce #'binary-v/ vals :initial-value val) (binary-v/ 1 val)))

(define-compiler-macro v/ (val &rest vals)
  (if vals (reduce (lambda (a b) (list 'binary-v/ a b)) vals :initial-value val)
      (list 'binary-v/ 1 val)))

(defun m* (val &rest vals)
  (if vals (reduce #'binary-m* vals :initial-value val) val))

(define-compiler-macro m* (val &rest vals)
  (if vals (reduce (lambda (a b) (list 'binary-m* a b)) vals :initial-value val)
      val))

(defun q* (val &rest vals)
  (if vals (reduce #'binary-q* vals :initial-value val) val))

(define-compiler-macro q* (val &rest vals)
  (if vals (reduce (lambda (a b) (list 'binary-q* a b)) vals :initial-value val)
      val))

(defun v= (val &rest vals)
  (loop for prev = val then next for next in vals always (binary-v= prev next)))

(defun v/= (val &rest vals)
  (loop for prev = val then next for next in vals always (binary-v/= prev next)))

(defun v< (val &rest vals)
  (loop for prev = val then next for next in vals always (binary-v< prev next)))

(defun v<= (val &rest vals)
  (loop for prev = val then next for next in vals always (binary-v<= prev next)))

(defun v> (val &rest vals)
  (loop for prev = val then next for next in vals always (binary-v> prev next)))

(defun v>= (val &rest vals)
  (loop for prev = val then next for next in vals always (binary-v>= prev next)))

(defun mcopy-mat4-to-single-float (m)
  (etypecase m
    (null (3dm-def::%eye 4 :f))
    ((or 3dm.f:mat4 3dm.d:mat4 3dm.rat:mat4 3dm.fix:mat4)
     (3dm-def::%convert m :f t))
    (array (assert (equal (array-dimensions m) '(4 4)))
           (3dm-def::%fixed-matrix 4 :f (loop for i below 16 collect (row-major-aref m i))))))

(defun binary-m*-mat4-mat4-to-single-float-mat4 (a b)
  (let ((aa (if (arrayp a) (mcopy-mat4-to-single-float a) a))
        (bb (if (arrayp b) (mcopy-mat4-to-single-float b) b)))
    (mcopy-mat4-to-single-float (binary-m* aa bb))))

;; Native structures must remain usable as literal constants in compiled Lisp.
(3dm-def:defkindmethod make-load-form ((v :vec2) &optional environment)
  (make-load-form-saving-slots v :environment environment))
(3dm-def:defkindmethod make-load-form ((v :vec3) &optional environment)
  (make-load-form-saving-slots v :environment environment))
(3dm-def:defkindmethod make-load-form ((v :vec4) &optional environment)
  (make-load-form-saving-slots v :environment environment))
(3dm-def:defkindmethod make-load-form ((v :mat2) &optional environment)
  (make-load-form-saving-slots v :environment environment))
(3dm-def:defkindmethod make-load-form ((v :mat3) &optional environment)
  (make-load-form-saving-slots v :environment environment))
(3dm-def:defkindmethod make-load-form ((v :mat4) &optional environment)
  (make-load-form-saving-slots v :environment environment))
(3dm-def:defkindmethod make-load-form ((v :matn) &optional environment)
  (make-load-form-saving-slots v :environment environment))
(3dm-def:defkindmethod make-load-form ((v :quat) &optional environment)
  (make-load-form-saving-slots v :environment environment))
(3dm-def:defkindmethod make-load-form ((v :dquat) &optional environment)
  (make-load-form-saving-slots v :environment environment))
