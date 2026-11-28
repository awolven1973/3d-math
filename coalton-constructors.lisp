;;;; Compatibility aliases and projection constructors for native structs.
(cl:in-package :3dm-def)

(defun port-with-vec-expansion (vars value body kind &optional any-dimension)
  (let ((obj (gensym "VEC")) (components (gensym "COMPONENTS")))
    `(let* ((,obj ,value)
            (,components (if (realp ,obj)
                             (make-list ,(length vars) :initial-element ,obj)
                             (3dm::port-components ,obj))))
       ,@(unless any-dimension
           `((unless (= (length ,components) ,(length vars))
               (error "Expected ~D vector components" ,(length vars)))))
       (let ,(loop for var in vars for i from 0
                   collect `(,var (3dm::port-coerce (or (nth ,i ,components) 0) ,kind)))
         ,@body))))

(cl:in-package :3dm.d)

(cl:defun mperspective-vulkan (fovy aspect-ratio near far)
  "Vulkan perspective projection with double-float coefficients; FOVY in degrees."
  (3dm.coalton:mperspective-vulkan-d
   (cl:coerce fovy 'cl:double-float)
   (cl:coerce aspect-ratio 'cl:double-float)
   (cl:coerce near 'cl:double-float)
   (cl:coerce far 'cl:double-float)))

(cl:defun mortho-vulkan (left right bottom top near far)
  "Vulkan orthographic projection with double-float coefficients."
  (3dm.coalton:mortho-vulkan-d
   (cl:coerce left 'cl:double-float) (cl:coerce right 'cl:double-float)
   (cl:coerce bottom 'cl:double-float) (cl:coerce top 'cl:double-float)
   (cl:coerce near 'cl:double-float) (cl:coerce far 'cl:double-float)))

(cl:deftype dquat () '(cl:and %dquat (cl:satisfies dquat-p)))

(cl:defmacro with-vec2 ((x y) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y) value body :d))

(cl:defun mdet-mat2 (m) (3dm:mdet m))

(cl:defun minv-mat2 (m) (3dm:minv m))

(cl:defun mat2-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat2-mrow (m i) (3dm:mrow m i))

(cl:defun vec2-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec2-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat2-vec2 (m v) (3dm:m* m v))
(cl:defun m*-mat2-mat2 (a b) (3dm:m* a b))

(cl:defmacro with-vec3 ((x y z) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z) value body :d))

(cl:defun mdet-mat3 (m) (3dm:mdet m))

(cl:defun minv-mat3 (m) (3dm:minv m))

(cl:defun mat3-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat3-mrow (m i) (3dm:mrow m i))

(cl:defun vec3-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec3-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat3-vec3 (m v) (3dm:m* m v))
(cl:defun m*-mat3-mat3 (a b) (3dm:m* a b))

(cl:defmacro with-vec4 ((x y z w) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z w) value body :d))

(cl:defun mdet-mat4 (m) (3dm:mdet m))

(cl:defun minv-mat4 (m) (3dm:minv m))

(cl:defun mat4-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat4-mrow (m i) (3dm:mrow m i))

(cl:defun vec4-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec4-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat4-vec4 (m v) (3dm:m* m v))
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))

(cl:defmacro with-vec ((x y cl:&optional (z (cl:gensym "Z")) (w (cl:gensym "W"))) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z w) value body :d cl:t))

(cl:defun marr (m) (3dm::marr m))

(cl:defun meye (n) (3dm::port-eye n :d))

(cl:defun dquat (r d)
  (%dquat (3dm::port-convert r :d) (3dm::port-convert d :d)))

(3dm-def::define-with-fast-matref cl:double-float)
(3dm-def::define-with-fast-matrefs)
(3dm-def::define-with-fast-matcase)
(3dm-def::define-do-mat-diag-macro)
(cl:defun mcol (m i) (3dm:mcol m i))
(cl:defun qconjugate (q) (3dm:qconjugate q))
(cl:defun quaternion-x-axis (q) (3dm:quaternion-x-axis q))
(cl:defun quaternion-y-axis (q) (3dm:quaternion-y-axis q))
(cl:defun quaternion-z-axis (q) (3dm:quaternion-z-axis q))
(cl:defun matrix-from-quaternion (q) (3dm:matrix-from-quaternion q))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))

(cl:in-package :3dm.f)

(cl:defun mperspective-vulkan (fovy aspect-ratio near far)
  "Vulkan perspective projection with single-float coefficients; FOVY in degrees."
  (3dm.coalton:mperspective-vulkan-f
   (cl:coerce fovy 'cl:double-float)
   (3dm-def::clampf aspect-ratio)
   (3dm-def::clampf near)
   (3dm-def::clampf far)))

(cl:defun mortho-vulkan (left right bottom top near far)
  "Vulkan orthographic projection with single-float coefficients."
  (3dm.coalton:mortho-vulkan-f
   (3dm-def::clampf left) (3dm-def::clampf right)
   (3dm-def::clampf bottom) (3dm-def::clampf top)
   (3dm-def::clampf near) (3dm-def::clampf far)))

(cl:deftype dquat () '(cl:and %dquat (cl:satisfies dquat-p)))

(cl:defmacro with-vec2 ((x y) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y) value body :f))

(cl:defun mdet-mat2 (m) (3dm:mdet m))

(cl:defun minv-mat2 (m) (3dm:minv m))

(cl:defun mat2-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat2-mrow (m i) (3dm:mrow m i))

(cl:defun vec2-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec2-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat2-vec2 (m v) (3dm:m* m v))
(cl:defun m*-mat2-mat2 (a b) (3dm:m* a b))

(cl:defmacro with-vec3 ((x y z) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z) value body :f))

(cl:defun mdet-mat3 (m) (3dm:mdet m))

(cl:defun minv-mat3 (m) (3dm:minv m))

(cl:defun mat3-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat3-mrow (m i) (3dm:mrow m i))

(cl:defun vec3-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec3-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat3-vec3 (m v) (3dm:m* m v))
(cl:defun m*-mat3-mat3 (a b) (3dm:m* a b))

(cl:defmacro with-vec4 ((x y z w) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z w) value body :f))

(cl:defun mdet-mat4 (m) (3dm:mdet m))

(cl:defun minv-mat4 (m) (3dm:minv m))

(cl:defun mat4-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat4-mrow (m i) (3dm:mrow m i))

(cl:defun vec4-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec4-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat4-vec4 (m v) (3dm:m* m v))
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))

(cl:defmacro with-vec ((x y cl:&optional (z (cl:gensym "Z")) (w (cl:gensym "W"))) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z w) value body :f cl:t))

(cl:defun marr (m) (3dm::marr m))

(cl:defun meye (n) (3dm::port-eye n :f))

(cl:defun dquat (r d)
  (%dquat (3dm::port-convert r :f) (3dm::port-convert d :f)))

(3dm-def::define-with-fast-matref cl:single-float)
(3dm-def::define-with-fast-matrefs)
(3dm-def::define-with-fast-matcase)
(3dm-def::define-do-mat-diag-macro)
(cl:defun mcol (m i) (3dm:mcol m i))
(cl:defun qconjugate (q) (3dm:qconjugate q))
(cl:defun quaternion-x-axis (q) (3dm:quaternion-x-axis q))
(cl:defun quaternion-y-axis (q) (3dm:quaternion-y-axis q))
(cl:defun quaternion-z-axis (q) (3dm:quaternion-z-axis q))
(cl:defun matrix-from-quaternion (q) (3dm:matrix-from-quaternion q))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))

(cl:in-package :3dm.rat)

(cl:deftype dquat () '(cl:and %dquat (cl:satisfies dquat-p)))

(cl:defmacro with-vec2 ((x y) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y) value body :r))

(cl:defun mdet-mat2 (m) (3dm:mdet m))

(cl:defun minv-mat2 (m) (3dm:minv m))

(cl:defun mat2-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat2-mrow (m i) (3dm:mrow m i))

(cl:defun vec2-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec2-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat2-vec2 (m v) (3dm:m* m v))
(cl:defun m*-mat2-mat2 (a b) (3dm:m* a b))

(cl:defmacro with-vec3 ((x y z) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z) value body :r))

(cl:defun mdet-mat3 (m) (3dm:mdet m))

(cl:defun minv-mat3 (m) (3dm:minv m))

(cl:defun mat3-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat3-mrow (m i) (3dm:mrow m i))

(cl:defun vec3-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec3-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat3-vec3 (m v) (3dm:m* m v))
(cl:defun m*-mat3-mat3 (a b) (3dm:m* a b))

(cl:defmacro with-vec4 ((x y z w) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z w) value body :r))

(cl:defun mdet-mat4 (m) (3dm:mdet m))

(cl:defun minv-mat4 (m) (3dm:minv m))

(cl:defun mat4-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat4-mrow (m i) (3dm:mrow m i))

(cl:defun vec4-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec4-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat4-vec4 (m v) (3dm:m* m v))
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))

(cl:defmacro with-vec ((x y cl:&optional (z (cl:gensym "Z")) (w (cl:gensym "W"))) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z w) value body :r cl:t))

(cl:defun marr (m) (3dm::marr m))

(cl:defun meye (n) (3dm::port-eye n :r))

(cl:defun dquat (r d)
  (%dquat (3dm::port-convert r :r) (3dm::port-convert d :r)))

(3dm-def::define-with-fast-matref cl:rational)
(3dm-def::define-with-fast-matrefs)
(3dm-def::define-with-fast-matcase)
(3dm-def::define-do-mat-diag-macro)
(cl:defun mcol (m i) (3dm:mcol m i))
(cl:defun qconjugate (q) (3dm:qconjugate q))
(cl:defun quaternion-x-axis (q) (3dm:quaternion-x-axis q))
(cl:defun quaternion-y-axis (q) (3dm:quaternion-y-axis q))
(cl:defun quaternion-z-axis (q) (3dm:quaternion-z-axis q))
(cl:defun matrix-from-quaternion (q) (3dm:matrix-from-quaternion q))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))

(cl:in-package :3dm.fix)

(cl:deftype dquat () '(cl:and %dquat (cl:satisfies dquat-p)))

(cl:defmacro with-vec2 ((x y) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y) value body :fix))

(cl:defun mdet-mat2 (m) (3dm:mdet m))

(cl:defun minv-mat2 (m) (3dm:minv m))

(cl:defun mat2-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat2-mrow (m i) (3dm:mrow m i))

(cl:defun vec2-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec2-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat2-vec2 (m v) (3dm:m* m v))
(cl:defun m*-mat2-mat2 (a b) (3dm:m* a b))

(cl:defmacro with-vec3 ((x y z) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z) value body :fix))

(cl:defun mdet-mat3 (m) (3dm:mdet m))

(cl:defun minv-mat3 (m) (3dm:minv m))

(cl:defun mat3-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat3-mrow (m i) (3dm:mrow m i))

(cl:defun vec3-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec3-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat3-vec3 (m v) (3dm:m* m v))
(cl:defun m*-mat3-mat3 (a b) (3dm:m* a b))

(cl:defmacro with-vec4 ((x y z w) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z w) value body :fix))

(cl:defun mdet-mat4 (m) (3dm:mdet m))

(cl:defun minv-mat4 (m) (3dm:minv m))

(cl:defun mat4-mtranspose (m) (3dm:mtranspose m))

(cl:defun mat4-mrow (m i) (3dm:mrow m i))

(cl:defun vec4-vsqrlength (m) (3dm:vsqrlength m))

(cl:defun vec4-vsqr2norm (m) (3dm:vsqrlength m))

(cl:defun m*-mat4-vec4 (m v) (3dm:m* m v))
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))

(cl:defmacro with-vec ((x y cl:&optional (z (cl:gensym "Z")) (w (cl:gensym "W"))) value cl:&body body)
  (3dm-def::port-with-vec-expansion (cl:list x y z w) value body :fix cl:t))

(cl:defun marr (m) (3dm::marr m))

(cl:defun meye (n) (3dm::port-eye n :fix))

(cl:defun dquat (r d)
  (%dquat (3dm::port-convert r :fix) (3dm::port-convert d :fix)))

(3dm-def::define-with-fast-matref cl:fixnum)
(3dm-def::define-with-fast-matrefs)
(3dm-def::define-with-fast-matcase)
(3dm-def::define-do-mat-diag-macro)
(cl:defun mcol (m i) (3dm:mcol m i))
(cl:defun qconjugate (q) (3dm:qconjugate q))
(cl:defun quaternion-x-axis (q) (3dm:quaternion-x-axis q))
(cl:defun quaternion-y-axis (q) (3dm:quaternion-y-axis q))
(cl:defun quaternion-z-axis (q) (3dm:quaternion-z-axis q))
(cl:defun matrix-from-quaternion (q) (3dm:matrix-from-quaternion q))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))

(cl:in-package :3dm.d&f)
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))

(cl:in-package :3dm.f&d)
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))

(cl:in-package :3dm.d&rat)
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))

(cl:in-package :3dm.rat&d)
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))

(cl:in-package :3dm.f&rat)
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))

(cl:in-package :3dm.rat&f)
(cl:defun m*-mat4-mat4 (a b) (3dm:m* a b))
(cl:defun m*-mat4-single-float-mat4 (a b) (3dm::binary-m*-mat4-mat4-to-single-float-mat4 a b))
