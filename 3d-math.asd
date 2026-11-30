(defsystem 3d-math
  :description "Generic 3d math common lisp library for 3d graphics applications."
  :author "Andrew Kenneth Wolven <awolven@gmail.com>"
  :license "MIT"
  :depends-on ("3d-math/coalton")
  :serial t
  :components
  ((:file "generic")
   (:file "coalton-method-kernels")
   (:file "kind-methods")
   (:file "coalton-compatibility")
   (:file "coalton-constructors")))

(setf (logical-pathname-translations "3D-MATH-SUBMODULES")
      (list (list "**;*.*.*"
		  (merge-pathnames (make-pathname
				    :directory '(:relative :wild-inferiors)
				    :name :wild
				    :type :wild
				    :version :wild)
				   (asdf/system:system-relative-pathname :3d-math "submodules/")))))

(let ((directories (list #p"3d-math-submodules:sealable-metaobjects;code;"
			 #p"3d-math-submodules:fast-generic-functions;code;")))
  (loop for directory in directories
	do (pushnew (translate-logical-pathname directory) asdf:*central-registry*)))


;; Native representations precede the Coalton aliases.
(asdf:defsystem "3d-math/types"
  :depends-on (:fast-generic-functions)
  :serial t
  :components ((:file "package")
               (:file "macros")
               (:file "concrete-types")))

(asdf:defsystem "3d-math/coalton"
  :defsystem-depends-on ("coalton-asdf")
  :description "Pure Coalton matrix and vector multiplication."
  :depends-on ("coalton" "3d-math/types")
  :serial t
  :components ((:file "coalton-package")
               (:ct-file "representations")
               (:file "coalton-macros")
               (:ct-file "multiplication")
               (:ct-file "numerics")
               (:ct-file "numerics-cl-interface"))
  :in-order-to ((asdf:test-op (asdf:test-op "3d-math/coalton/tests"))))

(asdf:defsystem "3d-math/coalton/tests"
  :defsystem-depends-on ("coalton-asdf")
  :depends-on ("3d-math/coalton")
  :serial t
  :components ((:file "coalton-tests-package")
               (:ct-file "tests"))
  :perform (asdf:test-op (op system)
             (declare (ignore op system))
             (uiop:symbol-call :3dm.coalton.tests :run-tests)))

(asdf:defsystem "3d-math/port-tests"
  :depends-on ("3d-math")
  :components ((:file "coalton-port-tests"))
  :perform (asdf:test-op (op system)
             (declare (ignore op system))
             (uiop:symbol-call :3dm.port-tests :run-tests)))
