# Concrete Common Lisp representation experiment

The canonical runtime objects are typed Common Lisp structs in the existing
3dm.f, 3dm.d, 3dm.rat and 3dm.fix packages. Coalton aliases these objects
directly through repr :native; no wrapper object is inserted. Native Coalton
types are now named, for example, Vec3F, Vec3D, Vec3R and Vec3I. The former
parameterized type (Vec3 F64) becomes Vec3D. Vec3 remains a polymorphic
constructor method of Vec3Rep. Representation classes have functional
dependencies in both directions.

## Method templates

```lisp
(3dm-def:defkindmethod example ((v :vec3))
  (3dm-def:kind-precision v))

(3dm-def:defkindmethod example ((v :vec2))
  (:seal t)
  (3dm-def:kind-precision v))
```

The default is unsealed. :seal t declares generated primary methods inlineable
and seals each concrete domain on SBCL. Kind specializers expand to the
Cartesian product of concrete classes. For :seal t, the generic function must support fast-generic-functions sealing.
Ordinary CLOS specializers can be
mixed in. The body can use kind-specializer and kind-precision for literal
expansion-time metadata.

Geometric methods choose concrete Coalton entry points while expanding method
templates, never by inspecting a vector's components. Mixed precision keeps
coalton-port's current promotion policy (double over single over rational);
reverse contagion remains a separate decision. Mixed float fixed-matrix
multiplication uses mixed roots. Other mixed operations can require statically
selected conversions. CL fixnum geometry uses exact rational arithmetic
roots. Rational normalization retains value-dependent CL square-root
behavior. Ordinary rank-two arrays require runtime element-type inspection.

Matrix storage is column-major, including MatN; Coalton make-matn consumes a
row-major list. CL marrn returns the actual backing array. The original 56
native multiplication tests are retained. Port smoke tests check distinct
native classes.

Build and test in a fresh Lisp image: old derived type names cannot safely
be redefined to structs in an image containing the previous port.

```lisp
(asdf:test-system "3d-math/coalton")
(asdf:test-system "3d-math/port-tests")
```

This experimental implementation has not yet been compiled on SBCL.
