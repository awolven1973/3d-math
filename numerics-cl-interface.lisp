;;;; Concrete monomorphization roots for the Common Lisp interface.
(cl:in-package #:3dm.coalton)

(coalton-toplevel
  (inline)
  (monomorphize)
  (declare vec2-add-f ((Vec2 F32) * (Vec2 F32) -> (Vec2 F32)))
  (define (vec2-add-f p0 p1) (vec2-add p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-add-d ((Vec2 F64) * (Vec2 F64) -> (Vec2 F64)))
  (define (vec2-add-d p0 p1) (vec2-add p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-add-r ((Vec2 Fraction) * (Vec2 Fraction) -> (Vec2 Fraction)))
  (define (vec2-add-r p0 p1) (vec2-add p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-sub-f ((Vec2 F32) * (Vec2 F32) -> (Vec2 F32)))
  (define (vec2-sub-f p0 p1) (vec2-sub p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-sub-d ((Vec2 F64) * (Vec2 F64) -> (Vec2 F64)))
  (define (vec2-sub-d p0 p1) (vec2-sub p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-sub-r ((Vec2 Fraction) * (Vec2 Fraction) -> (Vec2 Fraction)))
  (define (vec2-sub-r p0 p1) (vec2-sub p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-mul-f ((Vec2 F32) * (Vec2 F32) -> (Vec2 F32)))
  (define (vec2-mul-f p0 p1) (vec2-mul p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-mul-d ((Vec2 F64) * (Vec2 F64) -> (Vec2 F64)))
  (define (vec2-mul-d p0 p1) (vec2-mul p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-mul-r ((Vec2 Fraction) * (Vec2 Fraction) -> (Vec2 Fraction)))
  (define (vec2-mul-r p0 p1) (vec2-mul p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-div-f ((Vec2 F32) * (Vec2 F32) -> (Vec2 F32)))
  (define (vec2-div-f p0 p1) (vec2-div p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-div-d ((Vec2 F64) * (Vec2 F64) -> (Vec2 F64)))
  (define (vec2-div-d p0 p1) (vec2-div p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-div-r ((Vec2 Fraction) * (Vec2 Fraction) -> (Vec2 Fraction)))
  (define (vec2-div-r p0 p1) (vec2-div p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-eq-f ((Vec2 F32) * (Vec2 F32) -> Boolean))
  (define (vec2-eq-f p0 p1) (vec2-eq p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-eq-d ((Vec2 F64) * (Vec2 F64) -> Boolean))
  (define (vec2-eq-d p0 p1) (vec2-eq p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-eq-r ((Vec2 Fraction) * (Vec2 Fraction) -> Boolean))
  (define (vec2-eq-r p0 p1) (vec2-eq p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-ne-f ((Vec2 F32) * (Vec2 F32) -> Boolean))
  (define (vec2-ne-f p0 p1) (vec2-ne p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-ne-d ((Vec2 F64) * (Vec2 F64) -> Boolean))
  (define (vec2-ne-d p0 p1) (vec2-ne p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-ne-r ((Vec2 Fraction) * (Vec2 Fraction) -> Boolean))
  (define (vec2-ne-r p0 p1) (vec2-ne p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-lt-f ((Vec2 F32) * (Vec2 F32) -> Boolean))
  (define (vec2-lt-f p0 p1) (vec2-lt p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-lt-d ((Vec2 F64) * (Vec2 F64) -> Boolean))
  (define (vec2-lt-d p0 p1) (vec2-lt p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-lt-r ((Vec2 Fraction) * (Vec2 Fraction) -> Boolean))
  (define (vec2-lt-r p0 p1) (vec2-lt p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-le-f ((Vec2 F32) * (Vec2 F32) -> Boolean))
  (define (vec2-le-f p0 p1) (vec2-le p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-le-d ((Vec2 F64) * (Vec2 F64) -> Boolean))
  (define (vec2-le-d p0 p1) (vec2-le p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-le-r ((Vec2 Fraction) * (Vec2 Fraction) -> Boolean))
  (define (vec2-le-r p0 p1) (vec2-le p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-gt-f ((Vec2 F32) * (Vec2 F32) -> Boolean))
  (define (vec2-gt-f p0 p1) (vec2-gt p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-gt-d ((Vec2 F64) * (Vec2 F64) -> Boolean))
  (define (vec2-gt-d p0 p1) (vec2-gt p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-gt-r ((Vec2 Fraction) * (Vec2 Fraction) -> Boolean))
  (define (vec2-gt-r p0 p1) (vec2-gt p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-ge-f ((Vec2 F32) * (Vec2 F32) -> Boolean))
  (define (vec2-ge-f p0 p1) (vec2-ge p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-ge-d ((Vec2 F64) * (Vec2 F64) -> Boolean))
  (define (vec2-ge-d p0 p1) (vec2-ge p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-ge-r ((Vec2 Fraction) * (Vec2 Fraction) -> Boolean))
  (define (vec2-ge-r p0 p1) (vec2-ge p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-dot-f ((Vec2 F32) * (Vec2 F32) -> F32))
  (define (vec2-dot-f p0 p1) (vec2-dot p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-dot-d ((Vec2 F64) * (Vec2 F64) -> F64))
  (define (vec2-dot-d p0 p1) (vec2-dot p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-dot-r ((Vec2 Fraction) * (Vec2 Fraction) -> Fraction))
  (define (vec2-dot-r p0 p1) (vec2-dot p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-sqrlength-f ((Vec2 F32) -> F32))
  (define (vec2-sqrlength-f p0) (vec2-sqrlength p0))

  (inline)
  (monomorphize)
  (declare vec2-sqrlength-d ((Vec2 F64) -> F64))
  (define (vec2-sqrlength-d p0) (vec2-sqrlength p0))

  (inline)
  (monomorphize)
  (declare vec2-sqrlength-r ((Vec2 Fraction) -> Fraction))
  (define (vec2-sqrlength-r p0) (vec2-sqrlength p0))

  (inline)
  (monomorphize)
  (declare vec2-sqrdistance-f ((Vec2 F32) * (Vec2 F32) -> F32))
  (define (vec2-sqrdistance-f p0 p1) (vec2-sqrdistance p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-sqrdistance-d ((Vec2 F64) * (Vec2 F64) -> F64))
  (define (vec2-sqrdistance-d p0 p1) (vec2-sqrdistance p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-sqrdistance-r ((Vec2 Fraction) * (Vec2 Fraction) -> Fraction))
  (define (vec2-sqrdistance-r p0 p1) (vec2-sqrdistance p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-lerp-f ((Vec2 F32) * (Vec2 F32) * F32 -> (Vec2 F32)))
  (define (vec2-lerp-f p0 p1 p2) (vec2-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare vec2-lerp-d ((Vec2 F64) * (Vec2 F64) * F64 -> (Vec2 F64)))
  (define (vec2-lerp-d p0 p1 p2) (vec2-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare vec2-lerp-r ((Vec2 Fraction) * (Vec2 Fraction) * Fraction -> (Vec2 Fraction)))
  (define (vec2-lerp-r p0 p1 p2) (vec2-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare vec2-length-f ((Vec2 F32) -> F32))
  (define (vec2-length-f p0) (vec2-length p0))

  (inline)
  (monomorphize)
  (declare vec2-length-d ((Vec2 F64) -> F64))
  (define (vec2-length-d p0) (vec2-length p0))

  (inline)
  (monomorphize)
  (declare vec2-unit-f ((Vec2 F32) -> (Vec2 F32)))
  (define (vec2-unit-f p0) (vec2-unit p0))

  (inline)
  (monomorphize)
  (declare vec2-unit-d ((Vec2 F64) -> (Vec2 F64)))
  (define (vec2-unit-d p0) (vec2-unit p0))

  (inline)
  (monomorphize)
  (declare vec2-angle-f ((Vec2 F32) * (Vec2 F32) -> F32))
  (define (vec2-angle-f p0 p1) (vec2-angle p0 p1))

  (inline)
  (monomorphize)
  (declare vec2-angle-d ((Vec2 F64) * (Vec2 F64) -> F64))
  (define (vec2-angle-d p0 p1) (vec2-angle p0 p1))

  (inline)
  (monomorphize)
  (declare mat2-transpose-f ((Mat2 F32) -> (Mat2 F32)))
  (define (mat2-transpose-f p0) (mat2-transpose p0))

  (inline)
  (monomorphize)
  (declare mat2-transpose-d ((Mat2 F64) -> (Mat2 F64)))
  (define (mat2-transpose-d p0) (mat2-transpose p0))

  (inline)
  (monomorphize)
  (declare mat2-transpose-r ((Mat2 Fraction) -> (Mat2 Fraction)))
  (define (mat2-transpose-r p0) (mat2-transpose p0))

  (inline)
  (monomorphize)
  (declare mat2-det-f ((Mat2 F32) -> F32))
  (define (mat2-det-f p0) (mat2-det p0))

  (inline)
  (monomorphize)
  (declare mat2-det-d ((Mat2 F64) -> F64))
  (define (mat2-det-d p0) (mat2-det p0))

  (inline)
  (monomorphize)
  (declare mat2-det-r ((Mat2 Fraction) -> Fraction))
  (define (mat2-det-r p0) (mat2-det p0))

  (inline)
  (monomorphize)
  (declare mat2-inverse-f ((Mat2 F32) -> (Mat2 F32)))
  (define (mat2-inverse-f p0) (mat2-inverse p0))

  (inline)
  (monomorphize)
  (declare mat2-inverse-d ((Mat2 F64) -> (Mat2 F64)))
  (define (mat2-inverse-d p0) (mat2-inverse p0))

  (inline)
  (monomorphize)
  (declare mat2-inverse-r ((Mat2 Fraction) -> (Mat2 Fraction)))
  (define (mat2-inverse-r p0) (mat2-inverse p0))

  (inline)
  (monomorphize)
  (declare mat2-mm-f ((Mat2 F32) * (Mat2 F32) -> (Mat2 F32)))
  (define (mat2-mm-f a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat2-mm-d ((Mat2 F64) * (Mat2 F64) -> (Mat2 F64)))
  (define (mat2-mm-d a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat2-mm-r ((Mat2 Fraction) * (Mat2 Fraction) -> (Mat2 Fraction)))
  (define (mat2-mm-r a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat2-mv-f ((Mat2 F32) * (Vec2 F32) -> (Vec2 F32)))
  (define (mat2-mv-f a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat2-mv-d ((Mat2 F64) * (Vec2 F64) -> (Vec2 F64)))
  (define (mat2-mv-d a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat2-mv-r ((Mat2 Fraction) * (Vec2 Fraction) -> (Vec2 Fraction)))
  (define (mat2-mv-r a b) (m* a b))

  (inline)
  (monomorphize)
  (declare vec3-add-f ((Vec3 F32) * (Vec3 F32) -> (Vec3 F32)))
  (define (vec3-add-f p0 p1) (vec3-add p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-add-d ((Vec3 F64) * (Vec3 F64) -> (Vec3 F64)))
  (define (vec3-add-d p0 p1) (vec3-add p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-add-r ((Vec3 Fraction) * (Vec3 Fraction) -> (Vec3 Fraction)))
  (define (vec3-add-r p0 p1) (vec3-add p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-sub-f ((Vec3 F32) * (Vec3 F32) -> (Vec3 F32)))
  (define (vec3-sub-f p0 p1) (vec3-sub p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-sub-d ((Vec3 F64) * (Vec3 F64) -> (Vec3 F64)))
  (define (vec3-sub-d p0 p1) (vec3-sub p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-sub-r ((Vec3 Fraction) * (Vec3 Fraction) -> (Vec3 Fraction)))
  (define (vec3-sub-r p0 p1) (vec3-sub p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-mul-f ((Vec3 F32) * (Vec3 F32) -> (Vec3 F32)))
  (define (vec3-mul-f p0 p1) (vec3-mul p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-mul-d ((Vec3 F64) * (Vec3 F64) -> (Vec3 F64)))
  (define (vec3-mul-d p0 p1) (vec3-mul p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-mul-r ((Vec3 Fraction) * (Vec3 Fraction) -> (Vec3 Fraction)))
  (define (vec3-mul-r p0 p1) (vec3-mul p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-div-f ((Vec3 F32) * (Vec3 F32) -> (Vec3 F32)))
  (define (vec3-div-f p0 p1) (vec3-div p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-div-d ((Vec3 F64) * (Vec3 F64) -> (Vec3 F64)))
  (define (vec3-div-d p0 p1) (vec3-div p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-div-r ((Vec3 Fraction) * (Vec3 Fraction) -> (Vec3 Fraction)))
  (define (vec3-div-r p0 p1) (vec3-div p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-eq-f ((Vec3 F32) * (Vec3 F32) -> Boolean))
  (define (vec3-eq-f p0 p1) (vec3-eq p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-eq-d ((Vec3 F64) * (Vec3 F64) -> Boolean))
  (define (vec3-eq-d p0 p1) (vec3-eq p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-eq-r ((Vec3 Fraction) * (Vec3 Fraction) -> Boolean))
  (define (vec3-eq-r p0 p1) (vec3-eq p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-ne-f ((Vec3 F32) * (Vec3 F32) -> Boolean))
  (define (vec3-ne-f p0 p1) (vec3-ne p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-ne-d ((Vec3 F64) * (Vec3 F64) -> Boolean))
  (define (vec3-ne-d p0 p1) (vec3-ne p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-ne-r ((Vec3 Fraction) * (Vec3 Fraction) -> Boolean))
  (define (vec3-ne-r p0 p1) (vec3-ne p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-lt-f ((Vec3 F32) * (Vec3 F32) -> Boolean))
  (define (vec3-lt-f p0 p1) (vec3-lt p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-lt-d ((Vec3 F64) * (Vec3 F64) -> Boolean))
  (define (vec3-lt-d p0 p1) (vec3-lt p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-lt-r ((Vec3 Fraction) * (Vec3 Fraction) -> Boolean))
  (define (vec3-lt-r p0 p1) (vec3-lt p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-le-f ((Vec3 F32) * (Vec3 F32) -> Boolean))
  (define (vec3-le-f p0 p1) (vec3-le p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-le-d ((Vec3 F64) * (Vec3 F64) -> Boolean))
  (define (vec3-le-d p0 p1) (vec3-le p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-le-r ((Vec3 Fraction) * (Vec3 Fraction) -> Boolean))
  (define (vec3-le-r p0 p1) (vec3-le p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-gt-f ((Vec3 F32) * (Vec3 F32) -> Boolean))
  (define (vec3-gt-f p0 p1) (vec3-gt p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-gt-d ((Vec3 F64) * (Vec3 F64) -> Boolean))
  (define (vec3-gt-d p0 p1) (vec3-gt p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-gt-r ((Vec3 Fraction) * (Vec3 Fraction) -> Boolean))
  (define (vec3-gt-r p0 p1) (vec3-gt p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-ge-f ((Vec3 F32) * (Vec3 F32) -> Boolean))
  (define (vec3-ge-f p0 p1) (vec3-ge p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-ge-d ((Vec3 F64) * (Vec3 F64) -> Boolean))
  (define (vec3-ge-d p0 p1) (vec3-ge p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-ge-r ((Vec3 Fraction) * (Vec3 Fraction) -> Boolean))
  (define (vec3-ge-r p0 p1) (vec3-ge p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-dot-f ((Vec3 F32) * (Vec3 F32) -> F32))
  (define (vec3-dot-f p0 p1) (vec3-dot p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-dot-d ((Vec3 F64) * (Vec3 F64) -> F64))
  (define (vec3-dot-d p0 p1) (vec3-dot p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-dot-r ((Vec3 Fraction) * (Vec3 Fraction) -> Fraction))
  (define (vec3-dot-r p0 p1) (vec3-dot p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-sqrlength-f ((Vec3 F32) -> F32))
  (define (vec3-sqrlength-f p0) (vec3-sqrlength p0))

  (inline)
  (monomorphize)
  (declare vec3-sqrlength-d ((Vec3 F64) -> F64))
  (define (vec3-sqrlength-d p0) (vec3-sqrlength p0))

  (inline)
  (monomorphize)
  (declare vec3-sqrlength-r ((Vec3 Fraction) -> Fraction))
  (define (vec3-sqrlength-r p0) (vec3-sqrlength p0))

  (inline)
  (monomorphize)
  (declare vec3-sqrdistance-f ((Vec3 F32) * (Vec3 F32) -> F32))
  (define (vec3-sqrdistance-f p0 p1) (vec3-sqrdistance p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-sqrdistance-d ((Vec3 F64) * (Vec3 F64) -> F64))
  (define (vec3-sqrdistance-d p0 p1) (vec3-sqrdistance p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-sqrdistance-r ((Vec3 Fraction) * (Vec3 Fraction) -> Fraction))
  (define (vec3-sqrdistance-r p0 p1) (vec3-sqrdistance p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-lerp-f ((Vec3 F32) * (Vec3 F32) * F32 -> (Vec3 F32)))
  (define (vec3-lerp-f p0 p1 p2) (vec3-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare vec3-lerp-d ((Vec3 F64) * (Vec3 F64) * F64 -> (Vec3 F64)))
  (define (vec3-lerp-d p0 p1 p2) (vec3-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare vec3-lerp-r ((Vec3 Fraction) * (Vec3 Fraction) * Fraction -> (Vec3 Fraction)))
  (define (vec3-lerp-r p0 p1 p2) (vec3-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare vec3-length-f ((Vec3 F32) -> F32))
  (define (vec3-length-f p0) (vec3-length p0))

  (inline)
  (monomorphize)
  (declare vec3-length-d ((Vec3 F64) -> F64))
  (define (vec3-length-d p0) (vec3-length p0))

  (inline)
  (monomorphize)
  (declare vec3-unit-f ((Vec3 F32) -> (Vec3 F32)))
  (define (vec3-unit-f p0) (vec3-unit p0))

  (inline)
  (monomorphize)
  (declare vec3-unit-d ((Vec3 F64) -> (Vec3 F64)))
  (define (vec3-unit-d p0) (vec3-unit p0))

  (inline)
  (monomorphize)
  (declare vec3-angle-f ((Vec3 F32) * (Vec3 F32) -> F32))
  (define (vec3-angle-f p0 p1) (vec3-angle p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-angle-d ((Vec3 F64) * (Vec3 F64) -> F64))
  (define (vec3-angle-d p0 p1) (vec3-angle p0 p1))

  (inline)
  (monomorphize)
  (declare mat3-transpose-f ((Mat3 F32) -> (Mat3 F32)))
  (define (mat3-transpose-f p0) (mat3-transpose p0))

  (inline)
  (monomorphize)
  (declare mat3-transpose-d ((Mat3 F64) -> (Mat3 F64)))
  (define (mat3-transpose-d p0) (mat3-transpose p0))

  (inline)
  (monomorphize)
  (declare mat3-transpose-r ((Mat3 Fraction) -> (Mat3 Fraction)))
  (define (mat3-transpose-r p0) (mat3-transpose p0))

  (inline)
  (monomorphize)
  (declare mat3-det-f ((Mat3 F32) -> F32))
  (define (mat3-det-f p0) (mat3-det p0))

  (inline)
  (monomorphize)
  (declare mat3-det-d ((Mat3 F64) -> F64))
  (define (mat3-det-d p0) (mat3-det p0))

  (inline)
  (monomorphize)
  (declare mat3-det-r ((Mat3 Fraction) -> Fraction))
  (define (mat3-det-r p0) (mat3-det p0))

  (inline)
  (monomorphize)
  (declare mat3-inverse-f ((Mat3 F32) -> (Mat3 F32)))
  (define (mat3-inverse-f p0) (mat3-inverse p0))

  (inline)
  (monomorphize)
  (declare mat3-inverse-d ((Mat3 F64) -> (Mat3 F64)))
  (define (mat3-inverse-d p0) (mat3-inverse p0))

  (inline)
  (monomorphize)
  (declare mat3-inverse-r ((Mat3 Fraction) -> (Mat3 Fraction)))
  (define (mat3-inverse-r p0) (mat3-inverse p0))

  (inline)
  (monomorphize)
  (declare mat3-mm-f ((Mat3 F32) * (Mat3 F32) -> (Mat3 F32)))
  (define (mat3-mm-f a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat3-mm-d ((Mat3 F64) * (Mat3 F64) -> (Mat3 F64)))
  (define (mat3-mm-d a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat3-mm-r ((Mat3 Fraction) * (Mat3 Fraction) -> (Mat3 Fraction)))
  (define (mat3-mm-r a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat3-mv-f ((Mat3 F32) * (Vec3 F32) -> (Vec3 F32)))
  (define (mat3-mv-f a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat3-mv-d ((Mat3 F64) * (Vec3 F64) -> (Vec3 F64)))
  (define (mat3-mv-d a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat3-mv-r ((Mat3 Fraction) * (Vec3 Fraction) -> (Vec3 Fraction)))
  (define (mat3-mv-r a b) (m* a b))

  (inline)
  (monomorphize)
  (declare vec4-add-f ((Vec4 F32) * (Vec4 F32) -> (Vec4 F32)))
  (define (vec4-add-f p0 p1) (vec4-add p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-add-d ((Vec4 F64) * (Vec4 F64) -> (Vec4 F64)))
  (define (vec4-add-d p0 p1) (vec4-add p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-add-r ((Vec4 Fraction) * (Vec4 Fraction) -> (Vec4 Fraction)))
  (define (vec4-add-r p0 p1) (vec4-add p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-sub-f ((Vec4 F32) * (Vec4 F32) -> (Vec4 F32)))
  (define (vec4-sub-f p0 p1) (vec4-sub p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-sub-d ((Vec4 F64) * (Vec4 F64) -> (Vec4 F64)))
  (define (vec4-sub-d p0 p1) (vec4-sub p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-sub-r ((Vec4 Fraction) * (Vec4 Fraction) -> (Vec4 Fraction)))
  (define (vec4-sub-r p0 p1) (vec4-sub p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-mul-f ((Vec4 F32) * (Vec4 F32) -> (Vec4 F32)))
  (define (vec4-mul-f p0 p1) (vec4-mul p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-mul-d ((Vec4 F64) * (Vec4 F64) -> (Vec4 F64)))
  (define (vec4-mul-d p0 p1) (vec4-mul p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-mul-r ((Vec4 Fraction) * (Vec4 Fraction) -> (Vec4 Fraction)))
  (define (vec4-mul-r p0 p1) (vec4-mul p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-div-f ((Vec4 F32) * (Vec4 F32) -> (Vec4 F32)))
  (define (vec4-div-f p0 p1) (vec4-div p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-div-d ((Vec4 F64) * (Vec4 F64) -> (Vec4 F64)))
  (define (vec4-div-d p0 p1) (vec4-div p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-div-r ((Vec4 Fraction) * (Vec4 Fraction) -> (Vec4 Fraction)))
  (define (vec4-div-r p0 p1) (vec4-div p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-eq-f ((Vec4 F32) * (Vec4 F32) -> Boolean))
  (define (vec4-eq-f p0 p1) (vec4-eq p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-eq-d ((Vec4 F64) * (Vec4 F64) -> Boolean))
  (define (vec4-eq-d p0 p1) (vec4-eq p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-eq-r ((Vec4 Fraction) * (Vec4 Fraction) -> Boolean))
  (define (vec4-eq-r p0 p1) (vec4-eq p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-ne-f ((Vec4 F32) * (Vec4 F32) -> Boolean))
  (define (vec4-ne-f p0 p1) (vec4-ne p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-ne-d ((Vec4 F64) * (Vec4 F64) -> Boolean))
  (define (vec4-ne-d p0 p1) (vec4-ne p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-ne-r ((Vec4 Fraction) * (Vec4 Fraction) -> Boolean))
  (define (vec4-ne-r p0 p1) (vec4-ne p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-lt-f ((Vec4 F32) * (Vec4 F32) -> Boolean))
  (define (vec4-lt-f p0 p1) (vec4-lt p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-lt-d ((Vec4 F64) * (Vec4 F64) -> Boolean))
  (define (vec4-lt-d p0 p1) (vec4-lt p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-lt-r ((Vec4 Fraction) * (Vec4 Fraction) -> Boolean))
  (define (vec4-lt-r p0 p1) (vec4-lt p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-le-f ((Vec4 F32) * (Vec4 F32) -> Boolean))
  (define (vec4-le-f p0 p1) (vec4-le p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-le-d ((Vec4 F64) * (Vec4 F64) -> Boolean))
  (define (vec4-le-d p0 p1) (vec4-le p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-le-r ((Vec4 Fraction) * (Vec4 Fraction) -> Boolean))
  (define (vec4-le-r p0 p1) (vec4-le p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-gt-f ((Vec4 F32) * (Vec4 F32) -> Boolean))
  (define (vec4-gt-f p0 p1) (vec4-gt p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-gt-d ((Vec4 F64) * (Vec4 F64) -> Boolean))
  (define (vec4-gt-d p0 p1) (vec4-gt p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-gt-r ((Vec4 Fraction) * (Vec4 Fraction) -> Boolean))
  (define (vec4-gt-r p0 p1) (vec4-gt p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-ge-f ((Vec4 F32) * (Vec4 F32) -> Boolean))
  (define (vec4-ge-f p0 p1) (vec4-ge p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-ge-d ((Vec4 F64) * (Vec4 F64) -> Boolean))
  (define (vec4-ge-d p0 p1) (vec4-ge p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-ge-r ((Vec4 Fraction) * (Vec4 Fraction) -> Boolean))
  (define (vec4-ge-r p0 p1) (vec4-ge p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-dot-f ((Vec4 F32) * (Vec4 F32) -> F32))
  (define (vec4-dot-f p0 p1) (vec4-dot p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-dot-d ((Vec4 F64) * (Vec4 F64) -> F64))
  (define (vec4-dot-d p0 p1) (vec4-dot p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-dot-r ((Vec4 Fraction) * (Vec4 Fraction) -> Fraction))
  (define (vec4-dot-r p0 p1) (vec4-dot p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-sqrlength-f ((Vec4 F32) -> F32))
  (define (vec4-sqrlength-f p0) (vec4-sqrlength p0))

  (inline)
  (monomorphize)
  (declare vec4-sqrlength-d ((Vec4 F64) -> F64))
  (define (vec4-sqrlength-d p0) (vec4-sqrlength p0))

  (inline)
  (monomorphize)
  (declare vec4-sqrlength-r ((Vec4 Fraction) -> Fraction))
  (define (vec4-sqrlength-r p0) (vec4-sqrlength p0))

  (inline)
  (monomorphize)
  (declare vec4-sqrdistance-f ((Vec4 F32) * (Vec4 F32) -> F32))
  (define (vec4-sqrdistance-f p0 p1) (vec4-sqrdistance p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-sqrdistance-d ((Vec4 F64) * (Vec4 F64) -> F64))
  (define (vec4-sqrdistance-d p0 p1) (vec4-sqrdistance p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-sqrdistance-r ((Vec4 Fraction) * (Vec4 Fraction) -> Fraction))
  (define (vec4-sqrdistance-r p0 p1) (vec4-sqrdistance p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-lerp-f ((Vec4 F32) * (Vec4 F32) * F32 -> (Vec4 F32)))
  (define (vec4-lerp-f p0 p1 p2) (vec4-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare vec4-lerp-d ((Vec4 F64) * (Vec4 F64) * F64 -> (Vec4 F64)))
  (define (vec4-lerp-d p0 p1 p2) (vec4-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare vec4-lerp-r ((Vec4 Fraction) * (Vec4 Fraction) * Fraction -> (Vec4 Fraction)))
  (define (vec4-lerp-r p0 p1 p2) (vec4-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare vec4-length-f ((Vec4 F32) -> F32))
  (define (vec4-length-f p0) (vec4-length p0))

  (inline)
  (monomorphize)
  (declare vec4-length-d ((Vec4 F64) -> F64))
  (define (vec4-length-d p0) (vec4-length p0))

  (inline)
  (monomorphize)
  (declare vec4-unit-f ((Vec4 F32) -> (Vec4 F32)))
  (define (vec4-unit-f p0) (vec4-unit p0))

  (inline)
  (monomorphize)
  (declare vec4-unit-d ((Vec4 F64) -> (Vec4 F64)))
  (define (vec4-unit-d p0) (vec4-unit p0))

  (inline)
  (monomorphize)
  (declare vec4-angle-f ((Vec4 F32) * (Vec4 F32) -> F32))
  (define (vec4-angle-f p0 p1) (vec4-angle p0 p1))

  (inline)
  (monomorphize)
  (declare vec4-angle-d ((Vec4 F64) * (Vec4 F64) -> F64))
  (define (vec4-angle-d p0 p1) (vec4-angle p0 p1))

  (inline)
  (monomorphize)
  (declare mat4-transpose-f ((Mat4 F32) -> (Mat4 F32)))
  (define (mat4-transpose-f p0) (mat4-transpose p0))

  (inline)
  (monomorphize)
  (declare mat4-transpose-d ((Mat4 F64) -> (Mat4 F64)))
  (define (mat4-transpose-d p0) (mat4-transpose p0))

  (inline)
  (monomorphize)
  (declare mat4-transpose-r ((Mat4 Fraction) -> (Mat4 Fraction)))
  (define (mat4-transpose-r p0) (mat4-transpose p0))

  (inline)
  (monomorphize)
  (declare mat4-det-f ((Mat4 F32) -> F32))
  (define (mat4-det-f p0) (mat4-det p0))

  (inline)
  (monomorphize)
  (declare mat4-det-d ((Mat4 F64) -> F64))
  (define (mat4-det-d p0) (mat4-det p0))

  (inline)
  (monomorphize)
  (declare mat4-det-r ((Mat4 Fraction) -> Fraction))
  (define (mat4-det-r p0) (mat4-det p0))

  (inline)
  (monomorphize)
  (declare mat4-inverse-f ((Mat4 F32) -> (Mat4 F32)))
  (define (mat4-inverse-f p0) (mat4-inverse p0))

  (inline)
  (monomorphize)
  (declare mat4-inverse-d ((Mat4 F64) -> (Mat4 F64)))
  (define (mat4-inverse-d p0) (mat4-inverse p0))

  (inline)
  (monomorphize)
  (declare mat4-inverse-r ((Mat4 Fraction) -> (Mat4 Fraction)))
  (define (mat4-inverse-r p0) (mat4-inverse p0))

  (inline)
  (monomorphize)
  (declare mat4-mm-f ((Mat4 F32) * (Mat4 F32) -> (Mat4 F32)))
  (define (mat4-mm-f a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat4-mm-d ((Mat4 F64) * (Mat4 F64) -> (Mat4 F64)))
  (define (mat4-mm-d a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat4-mm-r ((Mat4 Fraction) * (Mat4 Fraction) -> (Mat4 Fraction)))
  (define (mat4-mm-r a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat4-mv-f ((Mat4 F32) * (Vec4 F32) -> (Vec4 F32)))
  (define (mat4-mv-f a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat4-mv-d ((Mat4 F64) * (Vec4 F64) -> (Vec4 F64)))
  (define (mat4-mv-d a b) (m* a b))

  (inline)
  (monomorphize)
  (declare mat4-mv-r ((Mat4 Fraction) * (Vec4 Fraction) -> (Vec4 Fraction)))
  (define (mat4-mv-r a b) (m* a b))

  (monomorphize)
  (declare matn-mm-f ((MatN F32) * (MatN F32) -> (MatN F32)))
  (define (matn-mm-f a b) (m* a b))

  (monomorphize)
  (declare matn-mm-d ((MatN F64) * (MatN F64) -> (MatN F64)))
  (define (matn-mm-d a b) (m* a b))

  (monomorphize)
  (declare matn-mm-r ((MatN Fraction) * (MatN Fraction) -> (MatN Fraction)))
  (define (matn-mm-r a b) (m* a b))

  (inline)
  (monomorphize)
  (declare vec3-cross-f ((Vec3 F32) * (Vec3 F32) -> (Vec3 F32)))
  (define (vec3-cross-f p0 p1) (vec3-cross p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-cross-d ((Vec3 F64) * (Vec3 F64) -> (Vec3 F64)))
  (define (vec3-cross-d p0 p1) (vec3-cross p0 p1))

  (inline)
  (monomorphize)
  (declare vec3-cross-r ((Vec3 Fraction) * (Vec3 Fraction) -> (Vec3 Fraction)))
  (define (vec3-cross-r p0 p1) (vec3-cross p0 p1))

  (inline)
  (monomorphize)
  (declare quat-conjugate-f ((Quat F32) -> (Quat F32)))
  (define (quat-conjugate-f p0) (quat-conjugate p0))

  (inline)
  (monomorphize)
  (declare quat-conjugate-d ((Quat F64) -> (Quat F64)))
  (define (quat-conjugate-d p0) (quat-conjugate p0))

  (inline)
  (monomorphize)
  (declare quat-conjugate-r ((Quat Fraction) -> (Quat Fraction)))
  (define (quat-conjugate-r p0) (quat-conjugate p0))

  (inline)
  (monomorphize)
  (declare quat-mul-f ((Quat F32) * (Quat F32) -> (Quat F32)))
  (define (quat-mul-f p0 p1) (quat-mul p0 p1))

  (inline)
  (monomorphize)
  (declare quat-mul-d ((Quat F64) * (Quat F64) -> (Quat F64)))
  (define (quat-mul-d p0 p1) (quat-mul p0 p1))

  (inline)
  (monomorphize)
  (declare quat-mul-r ((Quat Fraction) * (Quat Fraction) -> (Quat Fraction)))
  (define (quat-mul-r p0 p1) (quat-mul p0 p1))

  (inline)
  (monomorphize)
  (declare quat-lerp-f ((Quat F32) * (Quat F32) * F32 -> (Quat F32)))
  (define (quat-lerp-f p0 p1 p2) (quat-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare quat-lerp-d ((Quat F64) * (Quat F64) * F64 -> (Quat F64)))
  (define (quat-lerp-d p0 p1 p2) (quat-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare quat-lerp-r ((Quat Fraction) * (Quat Fraction) * Fraction -> (Quat Fraction)))
  (define (quat-lerp-r p0 p1 p2) (quat-lerp p0 p1 p2))

  (inline)
  (monomorphize)
  (declare quat-rotate-vector-f ((Vec3 F32) * (Quat F32) -> (Vec3 F32)))
  (define (quat-rotate-vector-f p0 p1) (quat-rotate-vector p0 p1))

  (inline)
  (monomorphize)
  (declare quat-rotate-vector-d ((Vec3 F64) * (Quat F64) -> (Vec3 F64)))
  (define (quat-rotate-vector-d p0 p1) (quat-rotate-vector p0 p1))

  (inline)
  (monomorphize)
  (declare quat-rotate-vector-r ((Vec3 Fraction) * (Quat Fraction) -> (Vec3 Fraction)))
  (define (quat-rotate-vector-r p0 p1) (quat-rotate-vector p0 p1))

  (inline)
  (monomorphize)
  (declare quat-rotation-f ((Vec3 F32) * F32 -> (Quat F32)))
  (define (quat-rotation-f p0 p1) (quat-rotation p0 p1))

  (inline)
  (monomorphize)
  (declare quat-rotation-d ((Vec3 F64) * F64 -> (Quat F64)))
  (define (quat-rotation-d p0 p1) (quat-rotation p0 p1))

  (inline)
  (monomorphize)
  (declare quat-from-to-f ((Vec3 F32) * (Vec3 F32) -> (Quat F32)))
  (define (quat-from-to-f p0 p1) (quat-from-to p0 p1))

  (inline)
  (monomorphize)
  (declare quat-from-to-d ((Vec3 F64) * (Vec3 F64) -> (Quat F64)))
  (define (quat-from-to-d p0 p1) (quat-from-to p0 p1))

  (inline)
  (monomorphize)
  (declare quat-matrix-f ((Quat F32) -> (Mat4 F32)))
  (define (quat-matrix-f p0) (quat-matrix p0))

  (inline)
  (monomorphize)
  (declare quat-matrix-d ((Quat F64) -> (Mat4 F64)))
  (define (quat-matrix-d p0) (quat-matrix p0))

  (inline)
  (monomorphize)
  (declare quat-matrix-r ((Quat Fraction) -> (Mat4 Fraction)))
  (define (quat-matrix-r p0) (quat-matrix p0))

  (inline)
  (monomorphize)
  (declare quat-x-axis-f ((Quat F32) -> (Vec3 F32)))
  (define (quat-x-axis-f p0) (quat-x-axis p0))

  (inline)
  (monomorphize)
  (declare quat-x-axis-d ((Quat F64) -> (Vec3 F64)))
  (define (quat-x-axis-d p0) (quat-x-axis p0))

  (inline)
  (monomorphize)
  (declare quat-y-axis-f ((Quat F32) -> (Vec3 F32)))
  (define (quat-y-axis-f p0) (quat-y-axis p0))

  (inline)
  (monomorphize)
  (declare quat-y-axis-d ((Quat F64) -> (Vec3 F64)))
  (define (quat-y-axis-d p0) (quat-y-axis p0))

  (inline)
  (monomorphize)
  (declare quat-z-axis-f ((Quat F32) -> (Vec3 F32)))
  (define (quat-z-axis-f p0) (quat-z-axis p0))

  (inline)
  (monomorphize)
  (declare quat-z-axis-d ((Quat F64) -> (Vec3 F64)))
  (define (quat-z-axis-d p0) (quat-z-axis p0))

  (inline)
  (monomorphize)
  (declare mat4-translate-f ((Mat4 F32) * (Vec3 F32) -> (Mat4 F32)))
  (define (mat4-translate-f p0 p1) (mat4-translate p0 p1))

  (inline)
  (monomorphize)
  (declare mat4-translate-d ((Mat4 F64) * (Vec3 F64) -> (Mat4 F64)))
  (define (mat4-translate-d p0 p1) (mat4-translate p0 p1))

  (inline)
  (monomorphize)
  (declare mat4-translate-r ((Mat4 Fraction) * (Vec3 Fraction) -> (Mat4 Fraction)))
  (define (mat4-translate-r p0 p1) (mat4-translate p0 p1))

  (inline)
  (monomorphize)
  (declare mat4-scale-f ((Mat4 F32) * (Vec3 F32) -> (Mat4 F32)))
  (define (mat4-scale-f p0 p1) (mat4-scale p0 p1))

  (inline)
  (monomorphize)
  (declare mat4-scale-d ((Mat4 F64) * (Vec3 F64) -> (Mat4 F64)))
  (define (mat4-scale-d p0 p1) (mat4-scale p0 p1))

  (inline)
  (monomorphize)
  (declare mat4-scale-r ((Mat4 Fraction) * (Vec3 Fraction) -> (Mat4 Fraction)))
  (define (mat4-scale-r p0 p1) (mat4-scale p0 p1))

  (inline)
  (monomorphize)
  (declare lookat-f ((Vec3 F32) * (Vec3 F32) * (Vec3 F32) -> (Mat4 F32)))
  (define (lookat-f p0 p1 p2) (lookat p0 p1 p2))

  (inline)
  (monomorphize)
  (declare lookat-d ((Vec3 F64) * (Vec3 F64) * (Vec3 F64) -> (Mat4 F64)))
  (define (lookat-d p0 p1 p2) (lookat p0 p1 p2))
)

(coalton-toplevel
  ;; Match KRMA: compute tan in double precision even when the rest
  ;; of the perspective coefficients and the result are single-float.
  (inline)
  (monomorphize)
  (declare mperspective-vulkan-f (F64 * F32 * F32 * F32 -> (Mat4 F32)))
  (define (mperspective-vulkan-f fovy aspect-ratio near far)
    (let ((tangent (coalton/math/elementary:tan
                    (* 0.5d0 (* fovy (/ (the F64 coalton/math/elementary:pi) 180))))))
      (perspective-vulkan-from-tangent
       (lisp (-> F32) (tangent) (cl:coerce tangent 'cl:single-float))
       aspect-ratio near far)))

  (inline)
  (monomorphize)
  (declare mperspective-vulkan-d (F64 * F64 * F64 * F64 -> (Mat4 F64)))
  (define (mperspective-vulkan-d fovy aspect-ratio near far)
    (mperspective-vulkan fovy aspect-ratio near far))

  (inline)
  (monomorphize)
  (declare mortho-vulkan-f (F32 * F32 * F32 * F32 * F32 * F32 -> (Mat4 F32)))
  (define (mortho-vulkan-f left right bottom top near far)
    (mortho-vulkan left right bottom top near far))

  (inline)
  (monomorphize)
  (declare mortho-vulkan-d (F64 * F64 * F64 * F64 * F64 * F64 -> (Mat4 F64)))
  (define (mortho-vulkan-d left right bottom top near far)
    (mortho-vulkan left right bottom top near far)))
