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
  (declare dot2 (ScalarProduct :a :b :c =>
                  :a * :a * :b * :b -> :c))
  (define (dot2 a0 a1 b0 b1)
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
  (declare %mat2-ref (Mat2Rep :m :a => :m * UFix * UFix -> :a))
  (define (%mat2-ref m row col)
    (if (and (< row 2) (< col 2))
        (arr:aref (%mat2-storage m) (+ row (* 2 col)))
        (error "Matrix index out of bounds")))

  (inline)
  (declare %mat2-mm-impl ((Mat2Rep :ma :a) (Mat2Rep :mb :b)
                         (Mat2Rep :mc :c) (ScalarProduct :a :b :c)
                         (types:RuntimeRepr :c) => :ma * :mb -> :mc))
  (define (%mat2-mm-impl a b)
    (make-mat2
        (dot2 (%mat2-ref a 0 0) (%mat2-ref a 0 1)
              (%mat2-ref b 0 0) (%mat2-ref b 1 0))
        (dot2 (%mat2-ref a 0 0) (%mat2-ref a 0 1)
              (%mat2-ref b 0 1) (%mat2-ref b 1 1))
        (dot2 (%mat2-ref a 1 0) (%mat2-ref a 1 1)
              (%mat2-ref b 0 0) (%mat2-ref b 1 0))
        (dot2 (%mat2-ref a 1 0) (%mat2-ref a 1 1)
              (%mat2-ref b 0 1) (%mat2-ref b 1 1))))

  (inline)
  (declare %mat2-mv-impl ((Mat2Rep :m :a) (Vec2Rep :v :b)
                         (Vec2Rep :out :c) (ScalarProduct :b :a :c)
                         => :m * :v -> :out))
  (define (%mat2-mv-impl m v)
    (Vec2
        (dot2 (vec2-component-0 v) (vec2-component-1 v)
              (%mat2-ref m 0 0) (%mat2-ref m 0 1))
        (dot2 (vec2-component-0 v) (vec2-component-1 v)
              (%mat2-ref m 1 0) (%mat2-ref m 1 1))))

  (inline)
  (declare dot3 (ScalarProduct :a :b :c =>
                  :a * :a * :a * :b * :b * :b -> :c))
  (define (dot3 a0 a1 a2 b0 b1 b2)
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
  (declare %mat3-ref (Mat3Rep :m :a => :m * UFix * UFix -> :a))
  (define (%mat3-ref m row col)
    (if (and (< row 3) (< col 3))
        (arr:aref (%mat3-storage m) (+ row (* 3 col)))
        (error "Matrix index out of bounds")))

  (inline)
  (declare %mat3-mm-impl ((Mat3Rep :ma :a) (Mat3Rep :mb :b)
                         (Mat3Rep :mc :c) (ScalarProduct :a :b :c)
                         (types:RuntimeRepr :c) => :ma * :mb -> :mc))
  (define (%mat3-mm-impl a b)
    (make-mat3
        (dot3 (%mat3-ref a 0 0) (%mat3-ref a 0 1) (%mat3-ref a 0 2)
              (%mat3-ref b 0 0) (%mat3-ref b 1 0) (%mat3-ref b 2 0))
        (dot3 (%mat3-ref a 0 0) (%mat3-ref a 0 1) (%mat3-ref a 0 2)
              (%mat3-ref b 0 1) (%mat3-ref b 1 1) (%mat3-ref b 2 1))
        (dot3 (%mat3-ref a 0 0) (%mat3-ref a 0 1) (%mat3-ref a 0 2)
              (%mat3-ref b 0 2) (%mat3-ref b 1 2) (%mat3-ref b 2 2))
        (dot3 (%mat3-ref a 1 0) (%mat3-ref a 1 1) (%mat3-ref a 1 2)
              (%mat3-ref b 0 0) (%mat3-ref b 1 0) (%mat3-ref b 2 0))
        (dot3 (%mat3-ref a 1 0) (%mat3-ref a 1 1) (%mat3-ref a 1 2)
              (%mat3-ref b 0 1) (%mat3-ref b 1 1) (%mat3-ref b 2 1))
        (dot3 (%mat3-ref a 1 0) (%mat3-ref a 1 1) (%mat3-ref a 1 2)
              (%mat3-ref b 0 2) (%mat3-ref b 1 2) (%mat3-ref b 2 2))
        (dot3 (%mat3-ref a 2 0) (%mat3-ref a 2 1) (%mat3-ref a 2 2)
              (%mat3-ref b 0 0) (%mat3-ref b 1 0) (%mat3-ref b 2 0))
        (dot3 (%mat3-ref a 2 0) (%mat3-ref a 2 1) (%mat3-ref a 2 2)
              (%mat3-ref b 0 1) (%mat3-ref b 1 1) (%mat3-ref b 2 1))
        (dot3 (%mat3-ref a 2 0) (%mat3-ref a 2 1) (%mat3-ref a 2 2)
              (%mat3-ref b 0 2) (%mat3-ref b 1 2) (%mat3-ref b 2 2))))

  (inline)
  (declare %mat3-mv-impl ((Mat3Rep :m :a) (Vec3Rep :v :b)
                         (Vec3Rep :out :c) (ScalarProduct :b :a :c)
                         => :m * :v -> :out))
  (define (%mat3-mv-impl m v)
    (Vec3
        (dot3 (vec3-component-0 v) (vec3-component-1 v) (vec3-component-2 v)
              (%mat3-ref m 0 0) (%mat3-ref m 0 1) (%mat3-ref m 0 2))
        (dot3 (vec3-component-0 v) (vec3-component-1 v) (vec3-component-2 v)
              (%mat3-ref m 1 0) (%mat3-ref m 1 1) (%mat3-ref m 1 2))
        (dot3 (vec3-component-0 v) (vec3-component-1 v) (vec3-component-2 v)
              (%mat3-ref m 2 0) (%mat3-ref m 2 1) (%mat3-ref m 2 2))))

  (inline)
  (declare dot4 (ScalarProduct :a :b :c =>
                  :a * :a * :a * :a * :b * :b * :b * :b -> :c))
  (define (dot4 a0 a1 a2 a3 b0 b1 b2 b3)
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
  (declare %mat4-ref (Mat4Rep :m :a => :m * UFix * UFix -> :a))
  (define (%mat4-ref m row col)
    (if (and (< row 4) (< col 4))
        (arr:aref (%mat4-storage m) (+ row (* 4 col)))
        (error "Matrix index out of bounds")))

  (inline)
  (declare %mat4-mm-impl ((Mat4Rep :ma :a) (Mat4Rep :mb :b)
                         (Mat4Rep :mc :c) (ScalarProduct :a :b :c)
                         (types:RuntimeRepr :c) => :ma * :mb -> :mc))
  (define (%mat4-mm-impl a b)
    (make-mat4
        (dot4 (%mat4-ref a 0 0) (%mat4-ref a 0 1) (%mat4-ref a 0 2) (%mat4-ref a 0 3)
              (%mat4-ref b 0 0) (%mat4-ref b 1 0) (%mat4-ref b 2 0) (%mat4-ref b 3 0))
        (dot4 (%mat4-ref a 0 0) (%mat4-ref a 0 1) (%mat4-ref a 0 2) (%mat4-ref a 0 3)
              (%mat4-ref b 0 1) (%mat4-ref b 1 1) (%mat4-ref b 2 1) (%mat4-ref b 3 1))
        (dot4 (%mat4-ref a 0 0) (%mat4-ref a 0 1) (%mat4-ref a 0 2) (%mat4-ref a 0 3)
              (%mat4-ref b 0 2) (%mat4-ref b 1 2) (%mat4-ref b 2 2) (%mat4-ref b 3 2))
        (dot4 (%mat4-ref a 0 0) (%mat4-ref a 0 1) (%mat4-ref a 0 2) (%mat4-ref a 0 3)
              (%mat4-ref b 0 3) (%mat4-ref b 1 3) (%mat4-ref b 2 3) (%mat4-ref b 3 3))
        (dot4 (%mat4-ref a 1 0) (%mat4-ref a 1 1) (%mat4-ref a 1 2) (%mat4-ref a 1 3)
              (%mat4-ref b 0 0) (%mat4-ref b 1 0) (%mat4-ref b 2 0) (%mat4-ref b 3 0))
        (dot4 (%mat4-ref a 1 0) (%mat4-ref a 1 1) (%mat4-ref a 1 2) (%mat4-ref a 1 3)
              (%mat4-ref b 0 1) (%mat4-ref b 1 1) (%mat4-ref b 2 1) (%mat4-ref b 3 1))
        (dot4 (%mat4-ref a 1 0) (%mat4-ref a 1 1) (%mat4-ref a 1 2) (%mat4-ref a 1 3)
              (%mat4-ref b 0 2) (%mat4-ref b 1 2) (%mat4-ref b 2 2) (%mat4-ref b 3 2))
        (dot4 (%mat4-ref a 1 0) (%mat4-ref a 1 1) (%mat4-ref a 1 2) (%mat4-ref a 1 3)
              (%mat4-ref b 0 3) (%mat4-ref b 1 3) (%mat4-ref b 2 3) (%mat4-ref b 3 3))
        (dot4 (%mat4-ref a 2 0) (%mat4-ref a 2 1) (%mat4-ref a 2 2) (%mat4-ref a 2 3)
              (%mat4-ref b 0 0) (%mat4-ref b 1 0) (%mat4-ref b 2 0) (%mat4-ref b 3 0))
        (dot4 (%mat4-ref a 2 0) (%mat4-ref a 2 1) (%mat4-ref a 2 2) (%mat4-ref a 2 3)
              (%mat4-ref b 0 1) (%mat4-ref b 1 1) (%mat4-ref b 2 1) (%mat4-ref b 3 1))
        (dot4 (%mat4-ref a 2 0) (%mat4-ref a 2 1) (%mat4-ref a 2 2) (%mat4-ref a 2 3)
              (%mat4-ref b 0 2) (%mat4-ref b 1 2) (%mat4-ref b 2 2) (%mat4-ref b 3 2))
        (dot4 (%mat4-ref a 2 0) (%mat4-ref a 2 1) (%mat4-ref a 2 2) (%mat4-ref a 2 3)
              (%mat4-ref b 0 3) (%mat4-ref b 1 3) (%mat4-ref b 2 3) (%mat4-ref b 3 3))
        (dot4 (%mat4-ref a 3 0) (%mat4-ref a 3 1) (%mat4-ref a 3 2) (%mat4-ref a 3 3)
              (%mat4-ref b 0 0) (%mat4-ref b 1 0) (%mat4-ref b 2 0) (%mat4-ref b 3 0))
        (dot4 (%mat4-ref a 3 0) (%mat4-ref a 3 1) (%mat4-ref a 3 2) (%mat4-ref a 3 3)
              (%mat4-ref b 0 1) (%mat4-ref b 1 1) (%mat4-ref b 2 1) (%mat4-ref b 3 1))
        (dot4 (%mat4-ref a 3 0) (%mat4-ref a 3 1) (%mat4-ref a 3 2) (%mat4-ref a 3 3)
              (%mat4-ref b 0 2) (%mat4-ref b 1 2) (%mat4-ref b 2 2) (%mat4-ref b 3 2))
        (dot4 (%mat4-ref a 3 0) (%mat4-ref a 3 1) (%mat4-ref a 3 2) (%mat4-ref a 3 3)
              (%mat4-ref b 0 3) (%mat4-ref b 1 3) (%mat4-ref b 2 3) (%mat4-ref b 3 3))))

  (inline)
  (declare %mat4-mv-impl ((Mat4Rep :m :a) (Vec4Rep :v :b)
                         (Vec4Rep :out :c) (ScalarProduct :b :a :c)
                         => :m * :v -> :out))
  (define (%mat4-mv-impl m v)
    (Vec4
        (dot4 (vec4-component-0 v) (vec4-component-1 v) (vec4-component-2 v) (vec4-component-3 v)
              (%mat4-ref m 0 0) (%mat4-ref m 0 1) (%mat4-ref m 0 2) (%mat4-ref m 0 3))
        (dot4 (vec4-component-0 v) (vec4-component-1 v) (vec4-component-2 v) (vec4-component-3 v)
              (%mat4-ref m 1 0) (%mat4-ref m 1 1) (%mat4-ref m 1 2) (%mat4-ref m 1 3))
        (dot4 (vec4-component-0 v) (vec4-component-1 v) (vec4-component-2 v) (vec4-component-3 v)
              (%mat4-ref m 2 0) (%mat4-ref m 2 1) (%mat4-ref m 2 2) (%mat4-ref m 2 3))
        (dot4 (vec4-component-0 v) (vec4-component-1 v) (vec4-component-2 v) (vec4-component-3 v)
              (%mat4-ref m 3 0) (%mat4-ref m 3 1) (%mat4-ref m 3 2) (%mat4-ref m 3 3))))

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
  (declare %matn-ref (MatNRep :m :a => :m * UFix * UFix -> :a))
  (define (%matn-ref m i j)
    (if (and (< i (%matn-rows m)) (< j (%matn-cols m)))
        (arr:aref (%matn-storage m) (+ i (* j (%matn-rows m))))
        (error "Matrix index out of bounds")))

  (declare %matn-mm-impl ((MatNRep :ma :a) (MatNRep :mb :b)
                         (MatNRep :mc :c) (ScalarProduct :a :b :c)
                         (types:RuntimeRepr :c) => :ma * :mb -> :mc))
  (define (%matn-mm-impl a b)
    (let ((m (%matn-rows a))
          (n (%matn-cols a))
          (p (%matn-cols b)))
      (if (not (== n (%matn-rows b)))
          (error "Incompatible matrix dimensions")
          (let ((out (arr:make-uninitialized (* m p))))
            (progn
              (rec rows ((i 0))
                (if (== i m)
                    (values)
                    (progn
                      (rec cols ((j 0))
                        (if (== j p)
                            (values)
                            (progn
                              (arr:set! out (+ i (* j m))
                                (rec dot ((k 0) (acc 0))
                                  (if (== k n)
                                      acc
                                      (dot (+ k 1)
                                           (+ acc (scalar-product (%matn-ref a i k)
                                                                  (%matn-ref b k j)))))))
                              (cols (+ j 1)))))
                      (rows (+ i 1)))))
              (matn-data m p out)))))))

(coalton-toplevel
  (define-instance (Multipliable Mat2F Mat2F Mat2F)
    (inline)
    (define (binary-m* a b) (%mat2-mm-impl a b)))

  (define-instance (Multipliable Mat2F Vec2F Vec2F)
    (inline)
    (define (binary-m* m v) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Vec2F Mat2F Vec2F)
    (inline)
    (define (binary-m* v m) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Mat3F Mat3F Mat3F)
    (inline)
    (define (binary-m* a b) (%mat3-mm-impl a b)))

  (define-instance (Multipliable Mat3F Vec3F Vec3F)
    (inline)
    (define (binary-m* m v) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Vec3F Mat3F Vec3F)
    (inline)
    (define (binary-m* v m) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Mat4F Mat4F Mat4F)
    (inline)
    (define (binary-m* a b) (%mat4-mm-impl a b)))

  (define-instance (Multipliable Mat4F Vec4F Vec4F)
    (inline)
    (define (binary-m* m v) (%mat4-mv-impl m v)))

  (define-instance (Multipliable Vec4F Mat4F Vec4F)
    (inline)
    (define (binary-m* v m) (%mat4-mv-impl m v)))

  (define-instance (Multipliable MatNF MatNF MatNF)
    (inline)
    (define (binary-m* a b) (%matn-mm-impl a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2F Mat2D Mat2D)
    (inline)
    (define (binary-m* a b) (%mat2-mm-impl a b)))

  (define-instance (Multipliable Mat2F Vec2D Vec2D)
    (inline)
    (define (binary-m* m v) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Vec2F Mat2D Vec2D)
    (inline)
    (define (binary-m* v m) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Mat3F Mat3D Mat3D)
    (inline)
    (define (binary-m* a b) (%mat3-mm-impl a b)))

  (define-instance (Multipliable Mat3F Vec3D Vec3D)
    (inline)
    (define (binary-m* m v) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Vec3F Mat3D Vec3D)
    (inline)
    (define (binary-m* v m) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Mat4F Mat4D Mat4D)
    (inline)
    (define (binary-m* a b) (%mat4-mm-impl a b)))

  (define-instance (Multipliable Mat4F Vec4D Vec4D)
    (inline)
    (define (binary-m* m v) (%mat4-mv-impl m v)))

  (define-instance (Multipliable Vec4F Mat4D Vec4D)
    (inline)
    (define (binary-m* v m) (%mat4-mv-impl m v)))

  (define-instance (Multipliable MatNF MatND MatND)
    (inline)
    (define (binary-m* a b) (%matn-mm-impl a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2D Mat2F Mat2D)
    (inline)
    (define (binary-m* a b) (%mat2-mm-impl a b)))

  (define-instance (Multipliable Mat2D Vec2F Vec2D)
    (inline)
    (define (binary-m* m v) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Vec2D Mat2F Vec2D)
    (inline)
    (define (binary-m* v m) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Mat3D Mat3F Mat3D)
    (inline)
    (define (binary-m* a b) (%mat3-mm-impl a b)))

  (define-instance (Multipliable Mat3D Vec3F Vec3D)
    (inline)
    (define (binary-m* m v) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Vec3D Mat3F Vec3D)
    (inline)
    (define (binary-m* v m) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Mat4D Mat4F Mat4D)
    (inline)
    (define (binary-m* a b) (%mat4-mm-impl a b)))

  (define-instance (Multipliable Mat4D Vec4F Vec4D)
    (inline)
    (define (binary-m* m v) (%mat4-mv-impl m v)))

  (define-instance (Multipliable Vec4D Mat4F Vec4D)
    (inline)
    (define (binary-m* v m) (%mat4-mv-impl m v)))

  (define-instance (Multipliable MatND MatNF MatND)
    (inline)
    (define (binary-m* a b) (%matn-mm-impl a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2D Mat2D Mat2D)
    (inline)
    (define (binary-m* a b) (%mat2-mm-impl a b)))

  (define-instance (Multipliable Mat2D Vec2D Vec2D)
    (inline)
    (define (binary-m* m v) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Vec2D Mat2D Vec2D)
    (inline)
    (define (binary-m* v m) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Mat3D Mat3D Mat3D)
    (inline)
    (define (binary-m* a b) (%mat3-mm-impl a b)))

  (define-instance (Multipliable Mat3D Vec3D Vec3D)
    (inline)
    (define (binary-m* m v) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Vec3D Mat3D Vec3D)
    (inline)
    (define (binary-m* v m) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Mat4D Mat4D Mat4D)
    (inline)
    (define (binary-m* a b) (%mat4-mm-impl a b)))

  (define-instance (Multipliable Mat4D Vec4D Vec4D)
    (inline)
    (define (binary-m* m v) (%mat4-mv-impl m v)))

  (define-instance (Multipliable Vec4D Mat4D Vec4D)
    (inline)
    (define (binary-m* v m) (%mat4-mv-impl m v)))

  (define-instance (Multipliable MatND MatND MatND)
    (inline)
    (define (binary-m* a b) (%matn-mm-impl a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2R Mat2R Mat2R)
    (inline)
    (define (binary-m* a b) (%mat2-mm-impl a b)))

  (define-instance (Multipliable Mat2R Vec2R Vec2R)
    (inline)
    (define (binary-m* m v) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Vec2R Mat2R Vec2R)
    (inline)
    (define (binary-m* v m) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Mat3R Mat3R Mat3R)
    (inline)
    (define (binary-m* a b) (%mat3-mm-impl a b)))

  (define-instance (Multipliable Mat3R Vec3R Vec3R)
    (inline)
    (define (binary-m* m v) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Vec3R Mat3R Vec3R)
    (inline)
    (define (binary-m* v m) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Mat4R Mat4R Mat4R)
    (inline)
    (define (binary-m* a b) (%mat4-mm-impl a b)))

  (define-instance (Multipliable Mat4R Vec4R Vec4R)
    (inline)
    (define (binary-m* m v) (%mat4-mv-impl m v)))

  (define-instance (Multipliable Vec4R Mat4R Vec4R)
    (inline)
    (define (binary-m* v m) (%mat4-mv-impl m v)))

  (define-instance (Multipliable MatNR MatNR MatNR)
    (inline)
    (define (binary-m* a b) (%matn-mm-impl a b))))

(coalton-toplevel
  (define-instance (Multipliable Mat2I Mat2I Mat2I)
    (inline)
    (define (binary-m* a b) (%mat2-mm-impl a b)))

  (define-instance (Multipliable Mat2I Vec2I Vec2I)
    (inline)
    (define (binary-m* m v) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Vec2I Mat2I Vec2I)
    (inline)
    (define (binary-m* v m) (%mat2-mv-impl m v)))

  (define-instance (Multipliable Mat3I Mat3I Mat3I)
    (inline)
    (define (binary-m* a b) (%mat3-mm-impl a b)))

  (define-instance (Multipliable Mat3I Vec3I Vec3I)
    (inline)
    (define (binary-m* m v) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Vec3I Mat3I Vec3I)
    (inline)
    (define (binary-m* v m) (%mat3-mv-impl m v)))

  (define-instance (Multipliable Mat4I Mat4I Mat4I)
    (inline)
    (define (binary-m* a b) (%mat4-mm-impl a b)))

  (define-instance (Multipliable Mat4I Vec4I Vec4I)
    (inline)
    (define (binary-m* m v) (%mat4-mv-impl m v)))

  (define-instance (Multipliable Vec4I Mat4I Vec4I)
    (inline)
    (define (binary-m* v m) (%mat4-mv-impl m v)))

  (define-instance (Multipliable MatNI MatNI MatNI)
    (inline)
    (define (binary-m* a b) (%matn-mm-impl a b))))

;;;; Variadic source-level multiplication; the binary method is first-class.
(cl:defmacro m* (a b cl:&rest more)
  (cl:reduce (cl:lambda (left right) (cl:list 'binary-m* left right))
             more :initial-value (cl:list 'binary-m* a b)))
