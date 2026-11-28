;;;; Vector binding macros, projection constructors and required constructors.
(cl:in-package :3dm-def)

(defun %with-vec-expansion (vars value body kind &optional any-dimension)
  (let ((obj (gensym "VEC")) (components (gensym "COMPONENTS")))
    `(let* ((,obj ,value)
            (,components (if (realp ,obj)
                             (make-list ,(length vars) :initial-element ,obj)
                             (%components ,obj))))
       ,@(unless any-dimension
           `((unless (= (length ,components) ,(length vars))
               (error "Expected ~D vector components" ,(length vars)))))
       (let ,(loop for var in vars for i from 0
                   collect `(,var (%coerce (or (nth ,i ,components) 0) ,kind)))
         ,@body))))

(cl:in-package :3dm.d)

(cl:defun mperspective-vulkan (fovy aspect-ratio near far)
  "Vulkan perspective projection with double-float coefficients; FOVY in degrees."
  (3dm.coalton::%mperspective-vulkan-d
   (cl:coerce fovy 'cl:double-float)
   (cl:coerce aspect-ratio 'cl:double-float)
   (cl:coerce near 'cl:double-float)
   (cl:coerce far 'cl:double-float)))

(cl:defun mortho-vulkan (left right bottom top near far)
  "Vulkan orthographic projection with double-float coefficients."
  (3dm.coalton::%mortho-vulkan-d
   (cl:coerce left 'cl:double-float) (cl:coerce right 'cl:double-float)
   (cl:coerce bottom 'cl:double-float) (cl:coerce top 'cl:double-float)
   (cl:coerce near 'cl:double-float) (cl:coerce far 'cl:double-float)))

(cl:defmacro with-vec2 ((x y) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y) value body :d))

(cl:defmacro with-vec3 ((x y z) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z) value body :d))

(cl:defmacro with-vec4 ((x y z w) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z w) value body :d))

(cl:defmacro with-vec ((x y cl:&optional (z (cl:gensym "Z")) (w (cl:gensym "W"))) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z w) value body :d cl:t))

(cl:defun meye (n) (3dm-def::%eye n :d))

(cl:defun dquat (r d)
  (%dquat (3dm-def::%convert r :d) (3dm-def::%convert d :d)))

(3dm-def::define-with-fast-matref cl:double-float)

(3dm-def::define-with-fast-matrefs)

(3dm-def::define-with-fast-matcase)

(3dm-def::define-do-mat-diag-macro)

(cl:in-package :3dm.f)

(cl:defun mperspective-vulkan (fovy aspect-ratio near far)
  "Vulkan perspective projection with single-float coefficients; FOVY in degrees."
  (3dm.coalton::%mperspective-vulkan-f
   (cl:coerce fovy 'cl:double-float)
   (3dm-def::clampf aspect-ratio)
   (3dm-def::clampf near)
   (3dm-def::clampf far)))

(cl:defun mortho-vulkan (left right bottom top near far)
  "Vulkan orthographic projection with single-float coefficients."
  (3dm.coalton::%mortho-vulkan-f
   (3dm-def::clampf left) (3dm-def::clampf right)
   (3dm-def::clampf bottom) (3dm-def::clampf top)
   (3dm-def::clampf near) (3dm-def::clampf far)))

(cl:defmacro with-vec2 ((x y) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y) value body :f))

(cl:defmacro with-vec3 ((x y z) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z) value body :f))

(cl:defmacro with-vec4 ((x y z w) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z w) value body :f))

(cl:defmacro with-vec ((x y cl:&optional (z (cl:gensym "Z")) (w (cl:gensym "W"))) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z w) value body :f cl:t))

(cl:defun meye (n) (3dm-def::%eye n :f))

(cl:defun dquat (r d)
  (%dquat (3dm-def::%convert r :f) (3dm-def::%convert d :f)))

(3dm-def::define-with-fast-matref cl:single-float)

(3dm-def::define-with-fast-matrefs)

(3dm-def::define-with-fast-matcase)

(3dm-def::define-do-mat-diag-macro)

(cl:in-package :3dm.rat)

(cl:defmacro with-vec2 ((x y) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y) value body :r))

(cl:defmacro with-vec3 ((x y z) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z) value body :r))

(cl:defmacro with-vec4 ((x y z w) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z w) value body :r))

(cl:defmacro with-vec ((x y cl:&optional (z (cl:gensym "Z")) (w (cl:gensym "W"))) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z w) value body :r cl:t))

(cl:defun meye (n) (3dm-def::%eye n :r))

(cl:defun dquat (r d)
  (%dquat (3dm-def::%convert r :r) (3dm-def::%convert d :r)))

(3dm-def::define-with-fast-matref cl:rational)

(3dm-def::define-with-fast-matrefs)

(3dm-def::define-with-fast-matcase)

(3dm-def::define-do-mat-diag-macro)

(cl:in-package :3dm.fix)

(cl:defmacro with-vec2 ((x y) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y) value body :fix))

(cl:defmacro with-vec3 ((x y z) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z) value body :fix))

(cl:defmacro with-vec4 ((x y z w) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z w) value body :fix))

(cl:defmacro with-vec ((x y cl:&optional (z (cl:gensym "Z")) (w (cl:gensym "W"))) value cl:&body body)
  (3dm-def::%with-vec-expansion (cl:list x y z w) value body :fix cl:t))

(cl:defun meye (n) (3dm-def::%eye n :fix))

(cl:defun dquat (r d)
  (%dquat (3dm-def::%convert r :fix) (3dm-def::%convert d :fix)))

(3dm-def::define-with-fast-matref cl:fixnum)

(3dm-def::define-with-fast-matrefs)

(3dm-def::define-with-fast-matcase)

(3dm-def::define-do-mat-diag-macro)
