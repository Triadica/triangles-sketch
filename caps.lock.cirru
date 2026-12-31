
{} (:schema-version |1)
  :modules $ {}
    |Respo/alerts.calcit $ {} (:commit |48298aaa587f3b1fa2c17480885e305a3d38be2a)
      :ref-kind :tag
      :reference |0.15.3
      :repository |Respo/alerts.calcit
      :dependencies $ {} (|Respo/respo-ui.calcit |0.21.0)
        |Respo/respo.calcit |0.24.0
        |calcit-lang/js-ffi |0.2.59
    |Respo/reel.calcit $ {} (:commit |4f309008f3ff9cbedfeae2d8203b3e057143cb03)
      :ref-kind :tag
      :reference |0.12.4
      :repository |Respo/reel.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.24.0)
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo-router.calcit $ {} (:commit |9e2fb5d77f14a53e16d692b252623e1c62793690)
      :ref-kind :tag
      :reference |0.13.2
      :repository |Respo/respo-router.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.24.0)
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo-ui.calcit $ {} (:commit |90beee563e4846496c83730d7b54f24c786c60cd)
      :ref-kind :tag
      :reference |0.21.0
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.13.2)
        |Respo/respo.calcit |0.24.0
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo.calcit $ {} (:commit |1c9f628c36e3462f3bff8544e7efe2cd8d8cb690)
      :ref-kind :tag
      :reference |0.24.0
      :repository |Respo/respo.calcit
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.59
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
    |calcit-lang/js-ffi $ {} (:commit |b51b44bbd8c320181953c46af0f351b81ff14390)
      :ref-kind :tag
      :reference |0.2.59
      :repository |calcit-lang/js-ffi
      :dependencies $ {}
    |calcit-lang/quaternion $ {} (:commit |225ed225a5666f9efa4371d5e04a3163aba5fa59)
      :ref-kind :tag
      :reference |0.2.48
      :repository |calcit-lang/quaternion
      :dependencies $ {}
