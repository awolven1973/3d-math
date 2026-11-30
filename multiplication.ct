;;;; Matrix operations over native representation typeclasses.
(cl:in-package #:3dm.coalton)

(coalton-toplevel
  ;; Only the scalar typeclass needs to know about precision promotion.
  ;; Fraction multiplication and accumulation remain exact, and RuntimeRepr
  ;; Fraction supplies rational storage for LispArray. No float conversion.
  (define-class (Num :c => ScalarProduct :a :b :c (:a :b -> :c))
    (scalar-product (:a * :b -> :c)))

  ;; Avoid a nonlinear instance head (ScalarProduct :a :a :a).
  ;; Some Coalton versions fail to register mixed-precision instances
  ;; alongside that generic instance in UPDATE-INSTANCE-FUNDEPS.
  ;; Keep the arithmetic kernels polymorphic; enumerate scalar types only.
  (define-instance (ScalarProduct F32 F32 F32)
    (inline)
    (define (scalar-product a b) (* a b)))

  (define-instance (ScalarProduct F64 F64 F64)
    (inline)
    (define (scalar-product a b) (* a b)))

  (define-instance (ScalarProduct Fraction Fraction Fraction)
    (inline)
    (define (scalar-product a b) (* a b)))

  (define-instance (ScalarProduct IFix IFix IFix)
    (inline)
    (define (scalar-product a b) (* a b)))

  (define-instance (ScalarProduct Integer Integer Integer)
    (inline)
    (define (scalar-product a b) (* a b)))

  (define-instance (ScalarProduct F32 F64 F64)
    (inline)
    (define (scalar-product a b) (* (into a) b)))

  (define-instance (ScalarProduct F64 F32 F64)
    (inline)
    (define (scalar-product a b) (* a (into b))))

  (define-class (Multipliable :a :b :c (:a :b -> :c))
    (binary-m* (:a * :b -> :c)))

  (inline)
  (declare %dot2 (ScalarProduct :a :b :c =>
                  :a * :a * :b * :b -> :c))
  (define (%dot2 a0 a1 b0 b1)
    (+ (scalar-product a0 b0) (scalar-product a1 b1)))

  (inline)
  (declare make-mat2 ((types:RuntimeRepr :a) (Mat2Rep :m :a) =>
                       :a * :a * :a * :a -> :m))
  (define (make-mat2 e00 e01 e10 e11)
    (let ((data (arr:make-uninitialized 4)))
      (progn
        (arr:set! data 0 e00)
        (arr:set! data 1 e10)
        (arr:set! data 2 e01)
        (arr:set! data 3 e11)
        (mat2-data data))))

  (inline)
  (declare %mat2ref (Mat2Rep :m :a => :m * UFix * UFix -> :a))
  (define (%mat2ref m row col)
    (if (and (< row 2) (< col 2))
        (arr:aref (%mat2arr m) (+ row (* 2 col)))
        (error "Matrix index out of bounds")))

  (inline)
  (declare %mat2*mat2 ((Mat2Rep :ma :a) (Mat2Rep :mb :b)
                         (Mat2Rep :mc :c) (ScalarProduct :a :b :c)
                         (types:RuntimeRepr :c) => :ma * :mb -> :mc))
  (define (%mat2*mat2 a b)
    (let ((a-data (%mat2arr a))
          (b-data (%mat2arr b)))
      (let ((a00 (arr:aref a-data 0))
            (a10 (arr:aref a-data 1))
            (a01 (arr:aref a-data 2))
            (a11 (arr:aref a-data 3))
            (b00 (arr:aref b-data 0))
            (b10 (arr:aref b-data 1))
            (b01 (arr:aref b-data 2))
            (b11 (arr:aref b-data 3)))
        (make-mat2
          (%dot2 a00 a01 b00 b10)
          (%dot2 a00 a01 b01 b11)
          (%dot2 a10 a11 b00 b10)
          (%dot2 a10 a11 b01 b11)))))

  (inline)
  (declare %mat2*vec2 ((Mat2Rep :m :a) (Vec2Rep :v :b)
                         (Vec2Rep :out :c) (ScalarProduct :b :a :c)
                         => :m * :v -> :out))
  (define (%mat2*vec2 m v)
    (let ((m-data (%mat2arr m)))
      (let ((m00 (arr:aref m-data 0))
            (m10 (arr:aref m-data 1))
            (m01 (arr:aref m-data 2))
            (m11 (arr:aref m-data 3))
            (v0 (vec2-component-0 v))
            (v1 (vec2-component-1 v)))
        (Vec2
          (%dot2 v0 v1 m00 m01)
          (%dot2 v0 v1 m10 m11)))))

  (inline)
  (declare %dot3 (ScalarProduct :a :b :c =>
                  :a * :a * :a * :b * :b * :b -> :c))
  (define (%dot3 a0 a1 a2 b0 b1 b2)
    (+ (+ (scalar-product a0 b0) (scalar-product a1 b1)) (scalar-product a2 b2)))

  (inline)
  (declare make-mat3 ((types:RuntimeRepr :a) (Mat3Rep :m :a) =>
                       :a * :a * :a * :a * :a * :a * :a * :a * :a -> :m))
  (define (make-mat3 e00 e01 e02 e10 e11 e12 e20 e21 e22)
    (let ((data (arr:make-uninitialized 9)))
      (progn
        (arr:set! data 0 e00)
        (arr:set! data 1 e10)
        (arr:set! data 2 e20)
        (arr:set! data 3 e01)
        (arr:set! data 4 e11)
        (arr:set! data 5 e21)
        (arr:set! data 6 e02)
        (arr:set! data 7 e12)
        (arr:set! data 8 e22)
        (mat3-data data))))

  (inline)
  (declare %mat3ref (Mat3Rep :m :a => :m * UFix * UFix -> :a))
  (define (%mat3ref m row col)
    (if (and (< row 3) (< col 3))
        (arr:aref (%mat3arr m) (+ row (* 3 col)))
        (error "Matrix index out of bounds")))

  (inline)
  (declare %mat3*mat3 ((Mat3Rep :ma :a) (Mat3Rep :mb :b)
                         (Mat3Rep :mc :c) (ScalarProduct :a :b :c)
                         (types:RuntimeRepr :c) => :ma * :mb -> :mc))
  (define (%mat3*mat3 a b)
    (let ((a-data (%mat3arr a))
          (b-data (%mat3arr b)))
      (let ((a00 (arr:aref a-data 0))
            (a10 (arr:aref a-data 1))
            (a20 (arr:aref a-data 2))
            (a01 (arr:aref a-data 3))
            (a11 (arr:aref a-data 4))
            (a21 (arr:aref a-data 5))
            (a02 (arr:aref a-data 6))
            (a12 (arr:aref a-data 7))
            (a22 (arr:aref a-data 8))
            (b00 (arr:aref b-data 0))
            (b10 (arr:aref b-data 1))
            (b20 (arr:aref b-data 2))
            (b01 (arr:aref b-data 3))
            (b11 (arr:aref b-data 4))
            (b21 (arr:aref b-data 5))
            (b02 (arr:aref b-data 6))
            (b12 (arr:aref b-data 7))
            (b22 (arr:aref b-data 8)))
        (make-mat3
          (%dot3 a00 a01 a02 b00 b10 b20)
          (%dot3 a00 a01 a02 b01 b11 b21)
          (%dot3 a00 a01 a02 b02 b12 b22)
          (%dot3 a10 a11 a12 b00 b10 b20)
          (%dot3 a10 a11 a12 b01 b11 b21)
          (%dot3 a10 a11 a12 b02 b12 b22)
          (%dot3 a20 a21 a22 b00 b10 b20)
          (%dot3 a20 a21 a22 b01 b11 b21)
          (%dot3 a20 a21 a22 b02 b12 b22)))))

  (inline)
  (declare %mat3*vec3 ((Mat3Rep :m :a) (Vec3Rep :v :b)
                         (Vec3Rep :out :c) (ScalarProduct :b :a :c)
                         => :m * :v -> :out))
  (define (%mat3*vec3 m v)
    (let ((m-data (%mat3arr m)))
      (let ((m00 (arr:aref m-data 0))
            (m10 (arr:aref m-data 1))
            (m20 (arr:aref m-data 2))
            (m01 (arr:aref m-data 3))
            (m11 (arr:aref m-data 4))
            (m21 (arr:aref m-data 5))
            (m02 (arr:aref m-data 6))
            (m12 (arr:aref m-data 7))
            (m22 (arr:aref m-data 8))
            (v0 (vec3-component-0 v))
            (v1 (vec3-component-1 v))
            (v2 (vec3-component-2 v)))
        (Vec3
          (%dot3 v0 v1 v2 m00 m01 m02)
          (%dot3 v0 v1 v2 m10 m11 m12)
          (%dot3 v0 v1 v2 m20 m21 m22)))))

  (inline)
  (declare %dot4 (ScalarProduct :a :b :c =>
                  :a * :a * :a * :a * :b * :b * :b * :b -> :c))
  (define (%dot4 a0 a1 a2 a3 b0 b1 b2 b3)
    (+ (+ (+ (scalar-product a0 b0) (scalar-product a1 b1)) (scalar-product a2 b2)) (scalar-product a3 b3)))

  (inline)
  (declare make-mat4 ((types:RuntimeRepr :a) (Mat4Rep :m :a) =>
                       :a * :a * :a * :a * :a * :a * :a * :a * :a * :a * :a * :a * :a * :a * :a * :a -> :m))
  (define (make-mat4 e00 e01 e02 e03 e10 e11 e12 e13 e20 e21 e22 e23 e30 e31 e32 e33)
    (let ((data (arr:make-uninitialized 16)))
      (progn
        (arr:set! data 0 e00)
        (arr:set! data 1 e10)
        (arr:set! data 2 e20)
        (arr:set! data 3 e30)
        (arr:set! data 4 e01)
        (arr:set! data 5 e11)
        (arr:set! data 6 e21)
        (arr:set! data 7 e31)
        (arr:set! data 8 e02)
        (arr:set! data 9 e12)
        (arr:set! data 10 e22)
        (arr:set! data 11 e32)
        (arr:set! data 12 e03)
        (arr:set! data 13 e13)
        (arr:set! data 14 e23)
        (arr:set! data 15 e33)
        (mat4-data data))))

  (inline)
  (declare %mat4ref (Mat4Rep :m :a => :m * UFix * UFix -> :a))
  (define (%mat4ref m row col)
    (if (and (< row 4) (< col 4))
        (arr:aref (%mat4arr m) (+ row (* 4 col)))
        (error "Matrix index out of bounds")))

  (inline)
  (declare %mat4*mat4 ((Mat4Rep :ma :a) (Mat4Rep :mb :b)
                         (Mat4Rep :mc :c) (ScalarProduct :a :b :c)
                         (types:RuntimeRepr :c) => :ma * :mb -> :mc))
  (define (%mat4*mat4 a b)
    (let ((a-data (%mat4arr a))
          (b-data (%mat4arr b)))
      (let ((a00 (arr:aref a-data 0))
            (a10 (arr:aref a-data 1))
            (a20 (arr:aref a-data 2))
            (a30 (arr:aref a-data 3))
            (a01 (arr:aref a-data 4))
            (a11 (arr:aref a-data 5))
            (a21 (arr:aref a-data 6))
            (a31 (arr:aref a-data 7))
            (a02 (arr:aref a-data 8))
            (a12 (arr:aref a-data 9))
            (a22 (arr:aref a-data 10))
            (a32 (arr:aref a-data 11))
            (a03 (arr:aref a-data 12))
            (a13 (arr:aref a-data 13))
            (a23 (arr:aref a-data 14))
            (a33 (arr:aref a-data 15))
            (b00 (arr:aref b-data 0))
            (b10 (arr:aref b-data 1))
            (b20 (arr:aref b-data 2))
            (b30 (arr:aref b-data 3))
            (b01 (arr:aref b-data 4))
            (b11 (arr:aref b-data 5))
            (b21 (arr:aref b-data 6))
            (b31 (arr:aref b-data 7))
            (b02 (arr:aref b-data 8))
            (b12 (arr:aref b-data 9))
            (b22 (arr:aref b-data 10))
            (b32 (arr:aref b-data 11))
            (b03 (arr:aref b-data 12))
            (b13 (arr:aref b-data 13))
            (b23 (arr:aref b-data 14))
            (b33 (arr:aref b-data 15)))
        (make-mat4
          (%dot4 a00 a01 a02 a03 b00 b10 b20 b30)
          (%dot4 a00 a01 a02 a03 b01 b11 b21 b31)
          (%dot4 a00 a01 a02 a03 b02 b12 b22 b32)
          (%dot4 a00 a01 a02 a03 b03 b13 b23 b33)
          (%dot4 a10 a11 a12 a13 b00 b10 b20 b30)
          (%dot4 a10 a11 a12 a13 b01 b11 b21 b31)
          (%dot4 a10 a11 a12 a13 b02 b12 b22 b32)
          (%dot4 a10 a11 a12 a13 b03 b13 b23 b33)
          (%dot4 a20 a21 a22 a23 b00 b10 b20 b30)
          (%dot4 a20 a21 a22 a23 b01 b11 b21 b31)
          (%dot4 a20 a21 a22 a23 b02 b12 b22 b32)
          (%dot4 a20 a21 a22 a23 b03 b13 b23 b33)
          (%dot4 a30 a31 a32 a33 b00 b10 b20 b30)
          (%dot4 a30 a31 a32 a33 b01 b11 b21 b31)
          (%dot4 a30 a31 a32 a33 b02 b12 b22 b32)
          (%dot4 a30 a31 a32 a33 b03 b13 b23 b33)))))

  (inline)
  (declare %mat4*vec4 ((Mat4Rep :m :a) (Vec4Rep :v :b)
                         (Vec4Rep :out :c) (ScalarProduct :b :a :c)
                         => :m * :v -> :out))
  (define (%mat4*vec4 m v)
    (let ((m-data (%mat4arr m)))
      (let ((m00 (arr:aref m-data 0))
            (m10 (arr:aref m-data 1))
            (m20 (arr:aref m-data 2))
            (m30 (arr:aref m-data 3))
            (m01 (arr:aref m-data 4))
            (m11 (arr:aref m-data 5))
            (m21 (arr:aref m-data 6))
            (m31 (arr:aref m-data 7))
            (m02 (arr:aref m-data 8))
            (m12 (arr:aref m-data 9))
            (m22 (arr:aref m-data 10))
            (m32 (arr:aref m-data 11))
            (m03 (arr:aref m-data 12))
            (m13 (arr:aref m-data 13))
            (m23 (arr:aref m-data 14))
            (m33 (arr:aref m-data 15))
            (v0 (vec4-component-0 v))
            (v1 (vec4-component-1 v))
            (v2 (vec4-component-2 v))
            (v3 (vec4-component-3 v)))
        (Vec4
          (%dot4 v0 v1 v2 v3 m00 m01 m02 m03)
          (%dot4 v0 v1 v2 v3 m10 m11 m12 m13)
          (%dot4 v0 v1 v2 v3 m20 m21 m22 m23)
          (%dot4 v0 v1 v2 v3 m30 m31 m32 m33)))))

  ;; Coalton constructor takes a row-major list, native storage is column-major.
  (declare make-matn ((MatNRep :m :a) (types:RuntimeRepr :a)
                      => UFix * UFix * List :a -> :m))
  (define (make-matn rows cols elements)
    (let ((input (into elements)))
      (if (== (arr:length input) (* rows cols))
          (let ((data (arr:make-uninitialized (* rows cols))))
            (progn
              (rec rows-loop ((i 0))
                (if (== i rows)
                    (values)
                    (progn
                      (rec cols-loop ((j 0))
                        (if (== j cols)
                            (values)
                            (progn
                              (arr:set! data (+ i (* j rows))
                                        (arr:aref input (+ (* i cols) j)))
                              (cols-loop (+ j 1)))))
                      (rows-loop (+ i 1)))))
              (matn-data rows cols data)))
          (error "Incorrect number of matrix elements"))))

  (inline)
  (declare %matnref (MatNRep :m :a => :m * UFix * UFix -> :a))
  (define (%matnref m i j)
    (if (and (< i (%matnrows m)) (< j (%matncols m)))
        (arr:aref (%matnarr m) (+ i (* j (%matnrows m))))
        (error "Matrix index out of bounds")))

  (declare %matn*matn ((MatNRep :ma :a) (MatNRep :mb :b)
                         (MatNRep :mc :c) (ScalarProduct :a :b :c)
                         (types:RuntimeRepr :c) => :ma * :mb -> :mc))
  (define (%matn*matn a b)
    (let ((m (%matnrows a))
          (n (%matncols a))
          (p (%matncols b)))
      (if (not (== n (%matnrows b)))
          (error "Incompatible matrix dimensions")
          (let ((a-data (%matnarr a))
                (b-data (%matnarr b))
                (out (arr:make-uninitialized (* m p))))
            (progn
              (rec rows ((i 0))
                (if (== i m)
                    (values)
                    (progn
                      (rec cols ((j 0))
                        (if (== j p)
                            (values)
                            (let ((b-offset (* j n)))
                              (progn
                                (arr:set! out (+ i (* j m))
                                  (rec dot ((k 0) (acc 0))
                                    (if (== k n)
                                        acc
                                        (dot (+ k 1)
                                             (+ acc (scalar-product
                                                      (arr:aref a-data (+ i (* k m)))
                                                      (arr:aref b-data (+ b-offset k))))))))
                                (cols (+ j 1))))))
                      (rows (+ i 1)))))
              (matn-data m p out)))))))

(coalton-toplevel
  (define-instance (Multipliable Mat2F Mat2F Mat2F)
    (inline)
    (define (binary-m* a b) (%mat2*mat2 a b)))

  (define-instance (Multipliable Mat2F Vec2F Vec2F)
    (inline)
    (define (binary-m* m v) (%mat2*vec2 m v)))

  (define-instance (Multipliable Vec2F Mat2F Vec2F)
    (inline)
    (define (binary-m* v m) (%mat2*vec2 m v)))

  (define-instance (Multipliable Mat3F Mat3F Mat3F)
    (inline)
    (define (binary-m* a b) (%mat3*mat3 a b)))

  (define-instance (Multipliable Mat3F Vec3F Vec3F)
    (inline)
    (define (binary-m* m v) (%mat3*vec3 m v)))

  (define-instance (Multipliable Vec3F Mat3F Vec3F)
    (inline)
    (define (binary-m* v m) (%mat3*vec3 m v)))

  (define-instance (Multipliable Mat4F Mat4F Mat4F)
    (inline)
    (define (binary-m* a b) (%mat4*mat4 a b)))

  (define-instance (Multipliable Mat4F Vec4F Vec4F)
    (inline)
    (define (binary-m* m v) (%mat4*vec4 m v)))

  (define-instance (Multipliable Vec4F Mat4F Vec4F)
    (inline)
    (define (binary-m* v m) (%mat4*vec4 m v)))

  (define-instance (Multipliable MatNF MatNF MatNF)
    (inline)
    (define (binary-m* a b) (%matn*matn a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2F Mat2D Mat2D)
    (inline)
    (define (binary-m* a b) (%mat2*mat2 a b)))

  (define-instance (Multipliable Mat2F Vec2D Vec2D)
    (inline)
    (define (binary-m* m v) (%mat2*vec2 m v)))

  (define-instance (Multipliable Vec2F Mat2D Vec2D)
    (inline)
    (define (binary-m* v m) (%mat2*vec2 m v)))

  (define-instance (Multipliable Mat3F Mat3D Mat3D)
    (inline)
    (define (binary-m* a b) (%mat3*mat3 a b)))

  (define-instance (Multipliable Mat3F Vec3D Vec3D)
    (inline)
    (define (binary-m* m v) (%mat3*vec3 m v)))

  (define-instance (Multipliable Vec3F Mat3D Vec3D)
    (inline)
    (define (binary-m* v m) (%mat3*vec3 m v)))

  (define-instance (Multipliable Mat4F Mat4D Mat4D)
    (inline)
    (define (binary-m* a b) (%mat4*mat4 a b)))

  (define-instance (Multipliable Mat4F Vec4D Vec4D)
    (inline)
    (define (binary-m* m v) (%mat4*vec4 m v)))

  (define-instance (Multipliable Vec4F Mat4D Vec4D)
    (inline)
    (define (binary-m* v m) (%mat4*vec4 m v)))

  (define-instance (Multipliable MatNF MatND MatND)
    (inline)
    (define (binary-m* a b) (%matn*matn a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2D Mat2F Mat2D)
    (inline)
    (define (binary-m* a b) (%mat2*mat2 a b)))

  (define-instance (Multipliable Mat2D Vec2F Vec2D)
    (inline)
    (define (binary-m* m v) (%mat2*vec2 m v)))

  (define-instance (Multipliable Vec2D Mat2F Vec2D)
    (inline)
    (define (binary-m* v m) (%mat2*vec2 m v)))

  (define-instance (Multipliable Mat3D Mat3F Mat3D)
    (inline)
    (define (binary-m* a b) (%mat3*mat3 a b)))

  (define-instance (Multipliable Mat3D Vec3F Vec3D)
    (inline)
    (define (binary-m* m v) (%mat3*vec3 m v)))

  (define-instance (Multipliable Vec3D Mat3F Vec3D)
    (inline)
    (define (binary-m* v m) (%mat3*vec3 m v)))

  (define-instance (Multipliable Mat4D Mat4F Mat4D)
    (inline)
    (define (binary-m* a b) (%mat4*mat4 a b)))

  (define-instance (Multipliable Mat4D Vec4F Vec4D)
    (inline)
    (define (binary-m* m v) (%mat4*vec4 m v)))

  (define-instance (Multipliable Vec4D Mat4F Vec4D)
    (inline)
    (define (binary-m* v m) (%mat4*vec4 m v)))

  (define-instance (Multipliable MatND MatNF MatND)
    (inline)
    (define (binary-m* a b) (%matn*matn a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2D Mat2D Mat2D)
    (inline)
    (define (binary-m* a b) (%mat2*mat2 a b)))

  (define-instance (Multipliable Mat2D Vec2D Vec2D)
    (inline)
    (define (binary-m* m v) (%mat2*vec2 m v)))

  (define-instance (Multipliable Vec2D Mat2D Vec2D)
    (inline)
    (define (binary-m* v m) (%mat2*vec2 m v)))

  (define-instance (Multipliable Mat3D Mat3D Mat3D)
    (inline)
    (define (binary-m* a b) (%mat3*mat3 a b)))

  (define-instance (Multipliable Mat3D Vec3D Vec3D)
    (inline)
    (define (binary-m* m v) (%mat3*vec3 m v)))

  (define-instance (Multipliable Vec3D Mat3D Vec3D)
    (inline)
    (define (binary-m* v m) (%mat3*vec3 m v)))

  (define-instance (Multipliable Mat4D Mat4D Mat4D)
    (inline)
    (define (binary-m* a b) (%mat4*mat4 a b)))

  (define-instance (Multipliable Mat4D Vec4D Vec4D)
    (inline)
    (define (binary-m* m v) (%mat4*vec4 m v)))

  (define-instance (Multipliable Vec4D Mat4D Vec4D)
    (inline)
    (define (binary-m* v m) (%mat4*vec4 m v)))

  (define-instance (Multipliable MatND MatND MatND)
    (inline)
    (define (binary-m* a b) (%matn*matn a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2R Mat2R Mat2R)
    (inline)
    (define (binary-m* a b) (%mat2*mat2 a b)))

  (define-instance (Multipliable Mat2R Vec2R Vec2R)
    (inline)
    (define (binary-m* m v) (%mat2*vec2 m v)))

  (define-instance (Multipliable Vec2R Mat2R Vec2R)
    (inline)
    (define (binary-m* v m) (%mat2*vec2 m v)))

  (define-instance (Multipliable Mat3R Mat3R Mat3R)
    (inline)
    (define (binary-m* a b) (%mat3*mat3 a b)))

  (define-instance (Multipliable Mat3R Vec3R Vec3R)
    (inline)
    (define (binary-m* m v) (%mat3*vec3 m v)))

  (define-instance (Multipliable Vec3R Mat3R Vec3R)
    (inline)
    (define (binary-m* v m) (%mat3*vec3 m v)))

  (define-instance (Multipliable Mat4R Mat4R Mat4R)
    (inline)
    (define (binary-m* a b) (%mat4*mat4 a b)))

  (define-instance (Multipliable Mat4R Vec4R Vec4R)
    (inline)
    (define (binary-m* m v) (%mat4*vec4 m v)))

  (define-instance (Multipliable Vec4R Mat4R Vec4R)
    (inline)
    (define (binary-m* v m) (%mat4*vec4 m v)))

  (define-instance (Multipliable MatNR MatNR MatNR)
    (inline)
    (define (binary-m* a b) (%matn*matn a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2I Mat2I Mat2I)
    (inline)
    (define (binary-m* a b) (%mat2*mat2 a b)))

  (define-instance (Multipliable Mat2I Vec2I Vec2I)
    (inline)
    (define (binary-m* m v) (%mat2*vec2 m v)))

  (define-instance (Multipliable Vec2I Mat2I Vec2I)
    (inline)
    (define (binary-m* v m) (%mat2*vec2 m v)))

  (define-instance (Multipliable Mat3I Mat3I Mat3I)
    (inline)
    (define (binary-m* a b) (%mat3*mat3 a b)))

  (define-instance (Multipliable Mat3I Vec3I Vec3I)
    (inline)
    (define (binary-m* m v) (%mat3*vec3 m v)))

  (define-instance (Multipliable Vec3I Mat3I Vec3I)
    (inline)
    (define (binary-m* v m) (%mat3*vec3 m v)))

  (define-instance (Multipliable Mat4I Mat4I Mat4I)
    (inline)
    (define (binary-m* a b) (%mat4*mat4 a b)))

  (define-instance (Multipliable Mat4I Vec4I Vec4I)
    (inline)
    (define (binary-m* m v) (%mat4*vec4 m v)))

  (define-instance (Multipliable Vec4I Mat4I Vec4I)
    (inline)
    (define (binary-m* v m) (%mat4*vec4 m v)))

  (define-instance (Multipliable MatNI MatNI MatNI)
    (inline)
    (define (binary-m* a b) (%matn*matn a b))))
