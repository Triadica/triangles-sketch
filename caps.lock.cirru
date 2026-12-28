
{} (:schema-version |1)
  :modules $ {}
    |Respo/alerts.calcit $ {} (:commit |e78d3eac0d7405ae3cd70bfa990cbc22367e91b7)
      :ref-kind :tag
      :reference |0.15.0
      :repository |Respo/alerts.calcit
      :dependencies $ {} (|Respo/respo-ui.calcit |0.17.0)
        |Respo/respo.calcit |0.21.0
        |calcit-lang/js-ffi |0.2.55
    |Respo/reel.calcit $ {} (:commit |755845e1e3adf5b23a0a58734ee2354f55b9314f)
      :ref-kind :tag
      :reference |0.12.0
      :repository |Respo/reel.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.21.0)
        |calcit-lang/js-ffi |0.2.55
    |Respo/respo-router.calcit $ {} (:commit |a3eba262b2710e5bfb54c9277950010fd5768478)
      :ref-kind :tag
      :reference |0.12.42
      :repository |Respo/respo-router.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.21.0)
        |calcit-lang/js-ffi |0.2.55
    |Respo/respo-ui.calcit $ {} (:commit |2503dabb7ae63f1a5993b1ef023c4d0333b5d02f)
      :ref-kind :tag
      :reference |0.17.0
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.12.42)
        |Respo/respo.calcit |0.21.0
        |calcit-lang/js-ffi |0.2.55
    |Respo/respo.calcit $ {} (:commit |ff99569f75200ab1ff8450e06a6d220c75a3b417)
      :ref-kind :tag
      :reference |0.21.1
      :repository |Respo/respo.calcit
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.55
    |Triadica/touch-control $ {} (:commit |55822c86baa19c70281e54c501f385463c580b3d)
      :ref-kind :tag
      :reference |0.0.68
      :repository |Triadica/touch-control
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.55
    |Triadica/triadica-space $ {} (:commit |4c2d06d2dc4f3530f498272b8c4567beb0be99b0)
      :ref-kind :tag
      :reference |0.1.0
      :repository |Triadica/triadica-space
      :dependencies $ {} (|Triadica/touch-control |0.0.67)
        |calcit-lang/js-ffi |0.2.55
        |calcit-lang/quaternion |0.2.48
    |calcit-lang/js-ffi $ {} (:commit |677bd7730cacf26e46af310e828405393c51a223)
      :ref-kind :tag
      :reference |0.2.57
      :repository |calcit-lang/js-ffi
      :dependencies $ {}
    |calcit-lang/quaternion $ {} (:commit |225ed225a5666f9efa4371d5e04a3163aba5fa59)
      :ref-kind :tag
      :reference |0.2.48
      :repository |calcit-lang/quaternion
      :dependencies $ {}
