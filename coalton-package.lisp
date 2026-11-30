;;;; Package definition for the Coalton implementation.
(cl:defpackage #:3dm.coalton
  (:use #:coalton #:coalton-prelude)
  (:local-nicknames (#:arr #:coalton/lisparray)
                    (#:types #:coalton/types))
  (:export #:Vec2 #:Vec3 #:Vec4
           #:Quat #:DQuat
           #:qx #:qy #:qz #:qw
           #:qconjugate #:binary-q* #:q* #:rotate-vector #:qrotation
           #:Interpolatable #:lerp
           #:quaternion-from-to #:quaternion-x-axis #:quaternion-y-axis #:quaternion-z-axis
           #:matrix-from-quaternion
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
           #:ScalarProduct #:scalar-product
           #:Multipliable #:binary-m* #:m*
           #:MatrixAccess #:marr #:mref #:mrows #:mcols
           #:MatrixTranspose #:mtranspose
           #:MatrixDeterminant #:mdet
           #:MatrixInverse #:minv
           #:MatrixTransform #:mtranslate #:mscale
           #:MatrixLookat #:lookat-rh #:lookat-lh
           #:VectorArithmetic #:VectorDivision #:VectorEquality #:VectorComparison
           #:VectorMetric #:VectorNorm #:VectorCross
           #:binary-v+ #:binary-v- #:binary-v* #:binary-v/
           #:binary-v= #:binary-v/= #:binary-v< #:binary-v<= #:binary-v> #:binary-v>=
           #:v+ #:v- #:v* #:v/ #:v= #:v/= #:v< #:v<= #:v> #:v>=
           #:v. #:vc #:vsqrlength #:vsqrdistance #:vlength #:vunit #:vangle
           #:mperspective-vulkan #:mortho-vulkan
           ))
