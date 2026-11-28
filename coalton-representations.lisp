;;;; Coalton types alias existing CL structs. No representation conversion.
(cl:defpackage #:3dm.coalton
  (:use #:coalton #:coalton-prelude)
  (:local-nicknames (#:arr #:coalton/lisparray)
                    (#:types #:coalton/types))
  (:export #:Vec2 #:Vec3 #:Vec4
           #:Quat #:DQuat
           #:Vec2Rep #:Vec3Rep #:Vec4Rep #:Mat2Rep #:Mat3Rep #:Mat4Rep #:MatNRep #:QuatRep #:DQuatRep
           #:Vec2F #:Vec2D #:Vec2R #:Vec2I
           #:Vec3F #:Vec3D #:Vec3R #:Vec3I
           #:Vec4F #:Vec4D #:Vec4R #:Vec4I
           #:Mat2F #:Mat2D #:Mat2R #:Mat2I
           #:Mat3F #:Mat3D #:Mat3R #:Mat3I
           #:Mat4F #:Mat4D #:Mat4R #:Mat4I
           #:MatNF #:MatND #:MatNR #:MatNI
           #:QuatF #:QuatD #:QuatR #:QuatI
           #:DQuatF #:DQuatD #:DQuatR #:DQuatI
           #:vec2-component-0 #:vec2-component-1
           #:vec3-component-0 #:vec3-component-1 #:vec3-component-2
           #:vec4-component-0 #:vec4-component-1 #:vec4-component-2 #:vec4-component-3
           #:make-mat2 #:make-mat3 #:make-mat4 #:make-matn
           #:mat2-ref #:mat3-ref #:mat4-ref #:matn-ref
           #:matn-rows #:matn-cols
           #:ScalarProduct #:scalar-product
           #:Multipliable #:binary-m* #:m*
           #:MatrixAccess #:marr #:mref #:mrows #:mcols
           #:MatrixTranspose #:mtranspose
           #:MatrixDeterminant #:mdet
           #:MatrixInverse #:minv
           #:MatrixTransform #:mtranslate #:mscale
           #:MatrixLookat #:mlookat
           #:VectorArithmetic #:VectorDivision #:VectorEquality #:VectorComparison
           #:VectorMetric #:VectorNorm #:VectorCross
           #:binary-v+ #:binary-v- #:binary-v* #:binary-v/
           #:binary-v= #:binary-v/= #:binary-v< #:binary-v<= #:binary-v> #:binary-v>=
           #:v+ #:v- #:v* #:v/ #:v= #:v/= #:v< #:v<= #:v> #:v>=
           #:v. #:vc #:vsqrlength #:vsqrdistance #:vlength #:vunit #:vangle
           #:mperspective-vulkan #:mortho-vulkan
           #:mperspective-vulkan-f #:mperspective-vulkan-d
           #:mortho-vulkan-f #:mortho-vulkan-d))
(cl:in-package #:3dm.coalton)


(coalton-toplevel
  (define-class (Vec2Rep :v :a (:v -> :a) (:a -> :v))
    (Vec2 (:a * :a -> :v))
    (vec2-component-0 (:v -> :a))
    (vec2-component-1 (:v -> :a))))

(coalton-toplevel
  (repr :native 3dm.f:vec2)
  (define-type Vec2F)

  (define-instance (Vec2Rep Vec2F F32)
    (inline)
    (define (Vec2 x y)
      (lisp (-> Vec2F) (x y) (3dm.f::%vec2 x y)))
    (inline)
    (define (vec2-component-0 v)
      (lisp (-> F32) (v) (3dm.f::vx2 v)))
    (inline)
    (define (vec2-component-1 v)
      (lisp (-> F32) (v) (3dm.f::vy2 v))))

  (define-instance (Eq Vec2F)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.d:vec2)
  (define-type Vec2D)

  (define-instance (Vec2Rep Vec2D F64)
    (inline)
    (define (Vec2 x y)
      (lisp (-> Vec2D) (x y) (3dm.d::%vec2 x y)))
    (inline)
    (define (vec2-component-0 v)
      (lisp (-> F64) (v) (3dm.d::vx2 v)))
    (inline)
    (define (vec2-component-1 v)
      (lisp (-> F64) (v) (3dm.d::vy2 v))))

  (define-instance (Eq Vec2D)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.rat:vec2)
  (define-type Vec2R)

  (define-instance (Vec2Rep Vec2R Fraction)
    (inline)
    (define (Vec2 x y)
      (lisp (-> Vec2R) (x y) (3dm.rat::%vec2 x y)))
    (inline)
    (define (vec2-component-0 v)
      (lisp (-> Fraction) (v) (3dm.rat::vx2 v)))
    (inline)
    (define (vec2-component-1 v)
      (lisp (-> Fraction) (v) (3dm.rat::vy2 v))))

  (define-instance (Eq Vec2R)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.fix:vec2)
  (define-type Vec2I)

  (define-instance (Vec2Rep Vec2I IFix)
    (inline)
    (define (Vec2 x y)
      (lisp (-> Vec2I) (x y) (3dm.fix::%vec2 x y)))
    (inline)
    (define (vec2-component-0 v)
      (lisp (-> IFix) (v) (3dm.fix::vx2 v)))
    (inline)
    (define (vec2-component-1 v)
      (lisp (-> IFix) (v) (3dm.fix::vy2 v))))

  (define-instance (Eq Vec2I)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (define-class (Vec3Rep :v :a (:v -> :a) (:a -> :v))
    (Vec3 (:a * :a * :a -> :v))
    (vec3-component-0 (:v -> :a))
    (vec3-component-1 (:v -> :a))
    (vec3-component-2 (:v -> :a))))

(coalton-toplevel
  (repr :native 3dm.f:vec3)
  (define-type Vec3F)

  (define-instance (Vec3Rep Vec3F F32)
    (inline)
    (define (Vec3 x y z)
      (lisp (-> Vec3F) (x y z) (3dm.f::%vec3 x y z)))
    (inline)
    (define (vec3-component-0 v)
      (lisp (-> F32) (v) (3dm.f::vx3 v)))
    (inline)
    (define (vec3-component-1 v)
      (lisp (-> F32) (v) (3dm.f::vy3 v)))
    (inline)
    (define (vec3-component-2 v)
      (lisp (-> F32) (v) (3dm.f::vz3 v))))

  (define-instance (Eq Vec3F)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.d:vec3)
  (define-type Vec3D)

  (define-instance (Vec3Rep Vec3D F64)
    (inline)
    (define (Vec3 x y z)
      (lisp (-> Vec3D) (x y z) (3dm.d::%vec3 x y z)))
    (inline)
    (define (vec3-component-0 v)
      (lisp (-> F64) (v) (3dm.d::vx3 v)))
    (inline)
    (define (vec3-component-1 v)
      (lisp (-> F64) (v) (3dm.d::vy3 v)))
    (inline)
    (define (vec3-component-2 v)
      (lisp (-> F64) (v) (3dm.d::vz3 v))))

  (define-instance (Eq Vec3D)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.rat:vec3)
  (define-type Vec3R)

  (define-instance (Vec3Rep Vec3R Fraction)
    (inline)
    (define (Vec3 x y z)
      (lisp (-> Vec3R) (x y z) (3dm.rat::%vec3 x y z)))
    (inline)
    (define (vec3-component-0 v)
      (lisp (-> Fraction) (v) (3dm.rat::vx3 v)))
    (inline)
    (define (vec3-component-1 v)
      (lisp (-> Fraction) (v) (3dm.rat::vy3 v)))
    (inline)
    (define (vec3-component-2 v)
      (lisp (-> Fraction) (v) (3dm.rat::vz3 v))))

  (define-instance (Eq Vec3R)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.fix:vec3)
  (define-type Vec3I)

  (define-instance (Vec3Rep Vec3I IFix)
    (inline)
    (define (Vec3 x y z)
      (lisp (-> Vec3I) (x y z) (3dm.fix::%vec3 x y z)))
    (inline)
    (define (vec3-component-0 v)
      (lisp (-> IFix) (v) (3dm.fix::vx3 v)))
    (inline)
    (define (vec3-component-1 v)
      (lisp (-> IFix) (v) (3dm.fix::vy3 v)))
    (inline)
    (define (vec3-component-2 v)
      (lisp (-> IFix) (v) (3dm.fix::vz3 v))))

  (define-instance (Eq Vec3I)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (define-class (Vec4Rep :v :a (:v -> :a) (:a -> :v))
    (Vec4 (:a * :a * :a * :a -> :v))
    (vec4-component-0 (:v -> :a))
    (vec4-component-1 (:v -> :a))
    (vec4-component-2 (:v -> :a))
    (vec4-component-3 (:v -> :a))))

(coalton-toplevel
  (repr :native 3dm.f:vec4)
  (define-type Vec4F)

  (define-instance (Vec4Rep Vec4F F32)
    (inline)
    (define (Vec4 x y z w)
      (lisp (-> Vec4F) (x y z w) (3dm.f::%vec4 x y z w)))
    (inline)
    (define (vec4-component-0 v)
      (lisp (-> F32) (v) (3dm.f::vx4 v)))
    (inline)
    (define (vec4-component-1 v)
      (lisp (-> F32) (v) (3dm.f::vy4 v)))
    (inline)
    (define (vec4-component-2 v)
      (lisp (-> F32) (v) (3dm.f::vz4 v)))
    (inline)
    (define (vec4-component-3 v)
      (lisp (-> F32) (v) (3dm.f::vw4 v))))

  (define-instance (Eq Vec4F)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.d:vec4)
  (define-type Vec4D)

  (define-instance (Vec4Rep Vec4D F64)
    (inline)
    (define (Vec4 x y z w)
      (lisp (-> Vec4D) (x y z w) (3dm.d::%vec4 x y z w)))
    (inline)
    (define (vec4-component-0 v)
      (lisp (-> F64) (v) (3dm.d::vx4 v)))
    (inline)
    (define (vec4-component-1 v)
      (lisp (-> F64) (v) (3dm.d::vy4 v)))
    (inline)
    (define (vec4-component-2 v)
      (lisp (-> F64) (v) (3dm.d::vz4 v)))
    (inline)
    (define (vec4-component-3 v)
      (lisp (-> F64) (v) (3dm.d::vw4 v))))

  (define-instance (Eq Vec4D)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.rat:vec4)
  (define-type Vec4R)

  (define-instance (Vec4Rep Vec4R Fraction)
    (inline)
    (define (Vec4 x y z w)
      (lisp (-> Vec4R) (x y z w) (3dm.rat::%vec4 x y z w)))
    (inline)
    (define (vec4-component-0 v)
      (lisp (-> Fraction) (v) (3dm.rat::vx4 v)))
    (inline)
    (define (vec4-component-1 v)
      (lisp (-> Fraction) (v) (3dm.rat::vy4 v)))
    (inline)
    (define (vec4-component-2 v)
      (lisp (-> Fraction) (v) (3dm.rat::vz4 v)))
    (inline)
    (define (vec4-component-3 v)
      (lisp (-> Fraction) (v) (3dm.rat::vw4 v))))

  (define-instance (Eq Vec4R)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.fix:vec4)
  (define-type Vec4I)

  (define-instance (Vec4Rep Vec4I IFix)
    (inline)
    (define (Vec4 x y z w)
      (lisp (-> Vec4I) (x y z w) (3dm.fix::%vec4 x y z w)))
    (inline)
    (define (vec4-component-0 v)
      (lisp (-> IFix) (v) (3dm.fix::vx4 v)))
    (inline)
    (define (vec4-component-1 v)
      (lisp (-> IFix) (v) (3dm.fix::vy4 v)))
    (inline)
    (define (vec4-component-2 v)
      (lisp (-> IFix) (v) (3dm.fix::vz4 v)))
    (inline)
    (define (vec4-component-3 v)
      (lisp (-> IFix) (v) (3dm.fix::vw4 v))))

  (define-instance (Eq Vec4I)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (define-class (Mat2Rep :v :a (:v -> :a) (:a -> :v))
    (mat2-data ((arr:LispArray :a) -> :v))
    (mat2-storage (:v -> (arr:LispArray :a)))))

(coalton-toplevel
  (repr :native 3dm.f:mat2)
  (define-type Mat2F)

  (define-instance (Mat2Rep Mat2F F32)
    (inline)
    (define (mat2-data a)
      (lisp (-> Mat2F) (a) (3dm.f::%mat2-data a)))
    (inline)
    (define (mat2-storage v)
      (lisp (-> (arr:LispArray F32)) (v) (3dm.f::marr2 v))))

  (define-instance (Eq Mat2F)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.d:mat2)
  (define-type Mat2D)

  (define-instance (Mat2Rep Mat2D F64)
    (inline)
    (define (mat2-data a)
      (lisp (-> Mat2D) (a) (3dm.d::%mat2-data a)))
    (inline)
    (define (mat2-storage v)
      (lisp (-> (arr:LispArray F64)) (v) (3dm.d::marr2 v))))

  (define-instance (Eq Mat2D)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.rat:mat2)
  (define-type Mat2R)

  (define-instance (Mat2Rep Mat2R Fraction)
    (inline)
    (define (mat2-data a)
      (lisp (-> Mat2R) (a) (3dm.rat::%mat2-data a)))
    (inline)
    (define (mat2-storage v)
      (lisp (-> (arr:LispArray Fraction)) (v) (3dm.rat::marr2 v))))

  (define-instance (Eq Mat2R)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.fix:mat2)
  (define-type Mat2I)

  (define-instance (Mat2Rep Mat2I IFix)
    (inline)
    (define (mat2-data a)
      (lisp (-> Mat2I) (a) (3dm.fix::%mat2-data a)))
    (inline)
    (define (mat2-storage v)
      (lisp (-> (arr:LispArray IFix)) (v) (3dm.fix::marr2 v))))

  (define-instance (Eq Mat2I)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (define-class (Mat3Rep :v :a (:v -> :a) (:a -> :v))
    (mat3-data ((arr:LispArray :a) -> :v))
    (mat3-storage (:v -> (arr:LispArray :a)))))

(coalton-toplevel
  (repr :native 3dm.f:mat3)
  (define-type Mat3F)

  (define-instance (Mat3Rep Mat3F F32)
    (inline)
    (define (mat3-data a)
      (lisp (-> Mat3F) (a) (3dm.f::%mat3-data a)))
    (inline)
    (define (mat3-storage v)
      (lisp (-> (arr:LispArray F32)) (v) (3dm.f::marr3 v))))

  (define-instance (Eq Mat3F)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.d:mat3)
  (define-type Mat3D)

  (define-instance (Mat3Rep Mat3D F64)
    (inline)
    (define (mat3-data a)
      (lisp (-> Mat3D) (a) (3dm.d::%mat3-data a)))
    (inline)
    (define (mat3-storage v)
      (lisp (-> (arr:LispArray F64)) (v) (3dm.d::marr3 v))))

  (define-instance (Eq Mat3D)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.rat:mat3)
  (define-type Mat3R)

  (define-instance (Mat3Rep Mat3R Fraction)
    (inline)
    (define (mat3-data a)
      (lisp (-> Mat3R) (a) (3dm.rat::%mat3-data a)))
    (inline)
    (define (mat3-storage v)
      (lisp (-> (arr:LispArray Fraction)) (v) (3dm.rat::marr3 v))))

  (define-instance (Eq Mat3R)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.fix:mat3)
  (define-type Mat3I)

  (define-instance (Mat3Rep Mat3I IFix)
    (inline)
    (define (mat3-data a)
      (lisp (-> Mat3I) (a) (3dm.fix::%mat3-data a)))
    (inline)
    (define (mat3-storage v)
      (lisp (-> (arr:LispArray IFix)) (v) (3dm.fix::marr3 v))))

  (define-instance (Eq Mat3I)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (define-class (Mat4Rep :v :a (:v -> :a) (:a -> :v))
    (mat4-data ((arr:LispArray :a) -> :v))
    (mat4-storage (:v -> (arr:LispArray :a)))))

(coalton-toplevel
  (repr :native 3dm.f:mat4)
  (define-type Mat4F)

  (define-instance (Mat4Rep Mat4F F32)
    (inline)
    (define (mat4-data a)
      (lisp (-> Mat4F) (a) (3dm.f::%mat4-data a)))
    (inline)
    (define (mat4-storage v)
      (lisp (-> (arr:LispArray F32)) (v) (3dm.f::marr4 v))))

  (define-instance (Eq Mat4F)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.d:mat4)
  (define-type Mat4D)

  (define-instance (Mat4Rep Mat4D F64)
    (inline)
    (define (mat4-data a)
      (lisp (-> Mat4D) (a) (3dm.d::%mat4-data a)))
    (inline)
    (define (mat4-storage v)
      (lisp (-> (arr:LispArray F64)) (v) (3dm.d::marr4 v))))

  (define-instance (Eq Mat4D)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.rat:mat4)
  (define-type Mat4R)

  (define-instance (Mat4Rep Mat4R Fraction)
    (inline)
    (define (mat4-data a)
      (lisp (-> Mat4R) (a) (3dm.rat::%mat4-data a)))
    (inline)
    (define (mat4-storage v)
      (lisp (-> (arr:LispArray Fraction)) (v) (3dm.rat::marr4 v))))

  (define-instance (Eq Mat4R)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.fix:mat4)
  (define-type Mat4I)

  (define-instance (Mat4Rep Mat4I IFix)
    (inline)
    (define (mat4-data a)
      (lisp (-> Mat4I) (a) (3dm.fix::%mat4-data a)))
    (inline)
    (define (mat4-storage v)
      (lisp (-> (arr:LispArray IFix)) (v) (3dm.fix::marr4 v))))

  (define-instance (Eq Mat4I)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (define-class (MatNRep :v :a (:v -> :a) (:a -> :v))
    (matn-data (UFix * UFix * (arr:LispArray :a) -> :v))
    (matn-rows (:v -> UFix))
    (matn-cols (:v -> UFix))
    (matn-storage (:v -> (arr:LispArray :a)))))

(coalton-toplevel
  (repr :native 3dm.f:matn)
  (define-type MatNF)

  (define-instance (MatNRep MatNF F32)
    (inline)
    (define (matn-data r c a)
      (lisp (-> MatNF) (r c a) (3dm.f::%matn r c a)))
    (inline)
    (define (matn-rows v)
      (lisp (-> UFix) (v) (3dm.f::mrows v)))
    (inline)
    (define (matn-cols v)
      (lisp (-> UFix) (v) (3dm.f::mcols v)))
    (inline)
    (define (matn-storage v)
      (lisp (-> (arr:LispArray F32)) (v) (3dm.f::marrn v))))

  (define-instance (Eq MatNF)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.d:matn)
  (define-type MatND)

  (define-instance (MatNRep MatND F64)
    (inline)
    (define (matn-data r c a)
      (lisp (-> MatND) (r c a) (3dm.d::%matn r c a)))
    (inline)
    (define (matn-rows v)
      (lisp (-> UFix) (v) (3dm.d::mrows v)))
    (inline)
    (define (matn-cols v)
      (lisp (-> UFix) (v) (3dm.d::mcols v)))
    (inline)
    (define (matn-storage v)
      (lisp (-> (arr:LispArray F64)) (v) (3dm.d::marrn v))))

  (define-instance (Eq MatND)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.rat:matn)
  (define-type MatNR)

  (define-instance (MatNRep MatNR Fraction)
    (inline)
    (define (matn-data r c a)
      (lisp (-> MatNR) (r c a) (3dm.rat::%matn r c a)))
    (inline)
    (define (matn-rows v)
      (lisp (-> UFix) (v) (3dm.rat::mrows v)))
    (inline)
    (define (matn-cols v)
      (lisp (-> UFix) (v) (3dm.rat::mcols v)))
    (inline)
    (define (matn-storage v)
      (lisp (-> (arr:LispArray Fraction)) (v) (3dm.rat::marrn v))))

  (define-instance (Eq MatNR)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.fix:matn)
  (define-type MatNI)

  (define-instance (MatNRep MatNI IFix)
    (inline)
    (define (matn-data r c a)
      (lisp (-> MatNI) (r c a) (3dm.fix::%matn r c a)))
    (inline)
    (define (matn-rows v)
      (lisp (-> UFix) (v) (3dm.fix::mrows v)))
    (inline)
    (define (matn-cols v)
      (lisp (-> UFix) (v) (3dm.fix::mcols v)))
    (inline)
    (define (matn-storage v)
      (lisp (-> (arr:LispArray IFix)) (v) (3dm.fix::marrn v))))

  (define-instance (Eq MatNI)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (define-class (QuatRep :v :a (:v -> :a) (:a -> :v))
    (Quat (:a * :a * :a * :a -> :v))
    (quat-component-0 (:v -> :a))
    (quat-component-1 (:v -> :a))
    (quat-component-2 (:v -> :a))
    (quat-component-3 (:v -> :a))))

(coalton-toplevel
  (repr :native 3dm.f:quat)
  (define-type QuatF)

  (define-instance (QuatRep QuatF F32)
    (inline)
    (define (Quat x y z w)
      (lisp (-> QuatF) (x y z w) (3dm.f::%quat x y z w)))
    (inline)
    (define (quat-component-0 v)
      (lisp (-> F32) (v) (3dm.f::qx v)))
    (inline)
    (define (quat-component-1 v)
      (lisp (-> F32) (v) (3dm.f::qy v)))
    (inline)
    (define (quat-component-2 v)
      (lisp (-> F32) (v) (3dm.f::qz v)))
    (inline)
    (define (quat-component-3 v)
      (lisp (-> F32) (v) (3dm.f::qw v))))

  (define-instance (Eq QuatF)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.d:quat)
  (define-type QuatD)

  (define-instance (QuatRep QuatD F64)
    (inline)
    (define (Quat x y z w)
      (lisp (-> QuatD) (x y z w) (3dm.d::%quat x y z w)))
    (inline)
    (define (quat-component-0 v)
      (lisp (-> F64) (v) (3dm.d::qx v)))
    (inline)
    (define (quat-component-1 v)
      (lisp (-> F64) (v) (3dm.d::qy v)))
    (inline)
    (define (quat-component-2 v)
      (lisp (-> F64) (v) (3dm.d::qz v)))
    (inline)
    (define (quat-component-3 v)
      (lisp (-> F64) (v) (3dm.d::qw v))))

  (define-instance (Eq QuatD)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.rat:quat)
  (define-type QuatR)

  (define-instance (QuatRep QuatR Fraction)
    (inline)
    (define (Quat x y z w)
      (lisp (-> QuatR) (x y z w) (3dm.rat::%quat x y z w)))
    (inline)
    (define (quat-component-0 v)
      (lisp (-> Fraction) (v) (3dm.rat::qx v)))
    (inline)
    (define (quat-component-1 v)
      (lisp (-> Fraction) (v) (3dm.rat::qy v)))
    (inline)
    (define (quat-component-2 v)
      (lisp (-> Fraction) (v) (3dm.rat::qz v)))
    (inline)
    (define (quat-component-3 v)
      (lisp (-> Fraction) (v) (3dm.rat::qw v))))

  (define-instance (Eq QuatR)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.fix:quat)
  (define-type QuatI)

  (define-instance (QuatRep QuatI IFix)
    (inline)
    (define (Quat x y z w)
      (lisp (-> QuatI) (x y z w) (3dm.fix::%quat x y z w)))
    (inline)
    (define (quat-component-0 v)
      (lisp (-> IFix) (v) (3dm.fix::qx v)))
    (inline)
    (define (quat-component-1 v)
      (lisp (-> IFix) (v) (3dm.fix::qy v)))
    (inline)
    (define (quat-component-2 v)
      (lisp (-> IFix) (v) (3dm.fix::qz v)))
    (inline)
    (define (quat-component-3 v)
      (lisp (-> IFix) (v) (3dm.fix::qw v))))

  (define-instance (Eq QuatI)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (define-class (DQuatRep :v :q (:v -> :q) (:q -> :v))
    (DQuat (:q * :q -> :v))
    (dquat-real (:v -> :q))
    (dquat-dual (:v -> :q))))

(coalton-toplevel
  (repr :native 3dm.f:dquat)
  (define-type DQuatF)

  (define-instance (DQuatRep DQuatF QuatF)
    (inline)
    (define (DQuat r d)
      (lisp (-> DQuatF) (r d) (3dm.f::%dquat r d)))
    (inline)
    (define (dquat-real v)
      (lisp (-> QuatF) (v) (3dm.f::qreal v)))
    (inline)
    (define (dquat-dual v)
      (lisp (-> QuatF) (v) (3dm.f::qdual v))))

  (define-instance (Eq DQuatF)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.d:dquat)
  (define-type DQuatD)

  (define-instance (DQuatRep DQuatD QuatD)
    (inline)
    (define (DQuat r d)
      (lisp (-> DQuatD) (r d) (3dm.d::%dquat r d)))
    (inline)
    (define (dquat-real v)
      (lisp (-> QuatD) (v) (3dm.d::qreal v)))
    (inline)
    (define (dquat-dual v)
      (lisp (-> QuatD) (v) (3dm.d::qdual v))))

  (define-instance (Eq DQuatD)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.rat:dquat)
  (define-type DQuatR)

  (define-instance (DQuatRep DQuatR QuatR)
    (inline)
    (define (DQuat r d)
      (lisp (-> DQuatR) (r d) (3dm.rat::%dquat r d)))
    (inline)
    (define (dquat-real v)
      (lisp (-> QuatR) (v) (3dm.rat::qreal v)))
    (inline)
    (define (dquat-dual v)
      (lisp (-> QuatR) (v) (3dm.rat::qdual v))))

  (define-instance (Eq DQuatR)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))

(coalton-toplevel
  (repr :native 3dm.fix:dquat)
  (define-type DQuatI)

  (define-instance (DQuatRep DQuatI QuatI)
    (inline)
    (define (DQuat r d)
      (lisp (-> DQuatI) (r d) (3dm.fix::%dquat r d)))
    (inline)
    (define (dquat-real v)
      (lisp (-> QuatI) (v) (3dm.fix::qreal v)))
    (inline)
    (define (dquat-dual v)
      (lisp (-> QuatI) (v) (3dm.fix::qdual v))))

  (define-instance (Eq DQuatI)
    (inline)
    (define (== a b)
      (lisp (-> Boolean) (a b) (cl:equalp a b)))))
