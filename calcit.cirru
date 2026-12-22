
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ [] |touch-control/ |respo.calcit/ |triadica-space/ |respo-ui.calcit/ |alerts.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defn comp-container (store)
            group ({})
              comp-landscape $ :shapes store
              comp-axis
              match (focused-shape store)
                (:none)
                  group $ {}
                (:some focused)
                  let
                      focused-id $ .unwrap $ :current-focus store
                    group ({})
                      comp-drag-point
                        drag-point-props $ :p0 focused
                        fn (p d!)
                          d! (DispatchOp :action :move-point)
                            any:box $ app.schema/MovePoint :id focused-id :point (app.schema/VertexSlot :p0) :position p
                      comp-drag-point
                        drag-point-props $ :p1 focused
                        fn (p d!)
                          d! (DispatchOp :action :move-point)
                            any:box $ app.schema/MovePoint :id focused-id :point (app.schema/VertexSlot :p1) :position p
                      comp-drag-point
                        drag-point-props $ :p2 focused
                        fn (p d!)
                          d! (DispatchOp :action :move-point)
                            any:box $ app.schema/MovePoint :id focused-id :point (app.schema/VertexSlot :p2) :position p
                      comp-hint-line focused
          :schema $ quote $ Fn app.schema/Store (-> SceneTree) (:features :io :js-ffi :state)
        'comp-hint-line $ %{} 'CodeEntry
          :code $ quote $ defn comp-hint-line (shape)
            object $ hint-line-options shape
          :schema $ quote $ Fn app.schema/Shape (-> SceneTree) (:features :js-ffi)
        'hint-line-options $ %{} 'CodeEntry
          :code $ quote $ defn hint-line-options (shape)
            assoc
              object-spec :line-loop (inline-shader |line.vert) (inline-shader |line.frag)
              , :points $ Some $ []
                &v+ (:p0 shape) ([] 0 2 0)
                &v+ (:p1 shape) ([] 0 2 0)
                &v+ (:p2 shape) ([] 0 2 0)
          :schema $ quote $ Fn app.schema/Shape (-> ObjectSpec)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require
          app.config :refer $ inline-shader
          triadica.alias :refer $ object group object-spec ObjectSpec
          triadica.global :refer $ SceneTree DispatchOp
          triadica.comp.axis :refer $ comp-axis
          app.comp.landscape :refer $ comp-landscape
          triadica.comp.drag-point :refer $ comp-drag-point drag-point-props
          triadica.vector :refer $ &v+
          app.updater :refer $ focused-shape
    'app.comp.controller $ %{} 'FileEntry
      :defs $ {}
        '*index-cache $ %{} 'CodeEntry
          :code $ quote $ defref *index-cache 0
          :schema $ quote $ Ref Number
        'MenuItem $ %{} 'CodeEntry
          :code $ quote $ defenum MenuItem (:item Tag String)
          :schema $ quote EnumDef
        'actions $ %{} 'CodeEntry
          :code $ quote $ def actions
            [] $ MenuItem :item :delete |DELETE
          :schema $ quote $ List MenuItem
        'assemble-new-shape $ %{} 'CodeEntry
          :code $ quote $ defn assemble-new-shape (color-type)
            let
                viewer @perspective/*viewer-position
                forward @perspective/*viewer-forward
                upward @perspective/*viewer-upward
                rightward $ v-cross forward upward
                p0 $ &v+ viewer $ v-scale forward 200
              Shape :p0 p0 :p1
                &v+ p0 $ v-scale rightward 200
                , :p2
                  &v+
                    &v+ p0 $ v-scale upward 100
                    v-scale forward 20
                  , :color-type color-type :index (get-index!) :id None :name None
          :schema $ quote $ Fn Number (-> Shape) (:features :state)
        'color-types $ %{} 'CodeEntry
          :code $ quote $ def color-types
            []
              ColorChoice :value 0 :display $ comp-color-sample 0
              ColorChoice :value 1 :display $ comp-color-sample 1
              ColorChoice :value 2 :display $ comp-color-sample 2
              ColorChoice :value 3 :display $ comp-color-sample 3
              ColorChoice :value 4 :display $ comp-color-sample 4
              ColorChoice :value 5 :display $ comp-color-sample 5
              ColorChoice :value 6 :display $ comp-color-sample 6
              ColorChoice :value 7 :display $ comp-color-sample 7
          :schema $ quote $ List ColorChoice
        'comp-color-sample $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-color-sample (i)
            div
              {} (:class-name css-color-sample)
                :style $ {}
                  :background-color $ index->color i
                  :margin "|4px 8px"
              <> (str i)
                {} (:font-family ui/font-code) (:opacity 0.8)
          :schema $ quote $ Fn Number (-> respo.schema/Component)
        'comp-controller $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-controller (store)
            let
                states $ :states store
                cursor $ []
                state $ match (get states :data)
                  (:some raw)
                    match raw
                      (Map fields)
                        decode-map-as fields $ Map Tag Bool
                      (Bool _) (raise |invalid-controller-state)
                  (:none)
                    {} $ :show-list? false
                show-list? $ .unwrap-or (get state :show-list?) false
                focused $ focused-shape store
                color-type $ :current-color-type store
                colors-plugin $ respo-alerts.core/use-modal-with (>> states :colors)
                  {} (:title "|select color type")
                    :render $ fn (on-close)
                      list->
                        {} $ :style $ merge ui/row-middle
                          {} $ :padding |8px
                        map color-types $ fn (info)
                          [] (:value info)
                            div
                              {}
                                :style $ {} $ :cursor :pointer
                                :on-click $ fn (e d!)
                                  fn-type $ Fn respo.schema/RespoEvent
                                    Fn app.schema/Op $ -> Unit
                                    -> Unit
                                  d! $ app.schema/Op :color-type $ :value info
                                  on-close d!
                                  , &unit
                              :display info
                  , modal-state-op
                more-actions-plugin $ respo-alerts.core/use-modal-menu-with (>> states :more)
                  {} (:title |actions) (:items actions)
                    :on-result $ fn (result d!)
                      fn-type $ Fn (JsNullish respo-alerts.schema/MenuItem)
                        Fn app.schema/Op $ -> Unit
                        -> Unit
                      if (js-nullish? result) &unit $ match result $
                        :item value label
                        match
                          decode-map-as value $ quote Tag
                          :delete $ match (:current-focus store)
                            (:none) &unit
                            (:some id)
                              d! $ app.schema/Op :delete-shape id
                          :reset-color-type $ d! $ app.schema/Op :reset-color-type
                          _ &unit
                  , modal-state-op
              div
                {} $ :class-name $ str-spaced css/global css/row-middle css-controller
                span
                  {} (:class-name css-action) (:style ui/row-middle)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn app.schema/Op $ -> Unit
                        -> Unit
                      .show colors-plugin d!
                      , &unit
                  <> |ColorType:
                  comp-color-sample color-type
                span $ {} (:class-name css-action) (:inner-text |List)
                  :on-click $ fn (e d!)
                    d! $ app.schema/Op :states cursor $ assoc state :show-list? (not show-list?)
                span $ {} (:class-name css-action) (:inner-text |Add)
                  :on-click $ fn (e d!)
                    d! $ app.schema/Op :new-shape $ assemble-new-shape color-type
                span $ {} (:class-name css-action) (:inner-text |Duplicate)
                  :on-click $ fn (e d!)
                    match focused
                      (:none) &unit
                      (:some shape)
                        d! $ app.schema/Op :new-shape $ assoc shape :index (get-index!)
                span $ {} (:class-name css-action) (:inner-text |color!)
                  :on-click $ fn (e d!)
                    d! $ app.schema/Op :reset-color-type
                span $ {} (:class-name css-action) (:inner-text |more...)
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn app.schema/Op $ -> Unit
                      -> Unit
                    .show more-actions-plugin d!
                    , &unit
                .render colors-plugin
                .render more-actions-plugin
                if show-list?
                  comp-shapes-list (:shapes store) (:current-focus store)
                  , nil
          :schema $ quote $ Fn app.schema/Store (-> respo.schema/Component) (:features :io :js-ffi :state) (:open :decode)
        'comp-shapes-list $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-shapes-list (shapes focused-id)
            list->
              {} $ :class-name css-shapes-list
              ->
                .to-list $ .distinct-values shapes
                .sort-by $ fn (shape)
                  fn-type $ Fn Shape $ -> Number
                  :index shape
                map $ fn (shape)
                  let
                      shape-id $ .unwrap $ :id shape
                      focused? $ match focused-id
                        (:none) false
                        (:some id) (= id shape-id)
                    [] shape-id $ div
                      {} (:class-name css-shape)
                        :style $ if focused?
                          {} $ :background-color $ hsl 200 0 90
                          {}
                        :on-click $ fn (e d!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn app.schema/Op $ -> Unit
                            -> Unit
                          d! $ app.schema/Op :focus-to shape-id
                      <>
                        str $ :index shape
                        {} (:font-family ui/font-code)
                          :color $ hsl 0 0 60
                      space-x 8
                      comp-color-sample $ :color-type shape
          :schema $ quote $ Fn (Map String Shape) (Option String) (-> respo.schema/Component)
        'css-action $ %{} 'CodeEntry
          :code $ quote $ defstyle css-action
            {} $ |$0 $ {} (:margin "|0 8px") (:cursor :pointer) (:user-select :none)
          :schema $ quote String
        'css-color-sample $ %{} 'CodeEntry
          :code $ quote $ defstyle css-color-sample
            {} $ |$0 $ {} (:display |flex) (:flex-direction |column) (:justify-content |center) (:align-items |center) (:width 20) (:height 20) (:border-radius |4px) (:color :white)
              :border $ str "|1px solid " $ hsl 0 0 90
              :font-size 10
              :text-shadow "|0 0 2px black"
          :schema $ quote String
        'css-controller $ %{} 'CodeEntry
          :code $ quote $ defstyle css-controller
            {} $ |$0 $ {} (:position :absolute) (:top 4) (:left 0) (:color :white) (:padding "|4px 12px")
          :schema $ quote String
        'css-shape $ %{} 'CodeEntry
          :code $ quote $ defstyle css-shape
            {} $ |$0 $ {} (:display :flex) (:align-items :center) (:justify-content :flex-start) (:flex-direction :row) (:color :black) (:line-height |24px) (:padding "|4px 8px") (:cursor :pointer)
          :schema $ quote String
        'css-shapes-list $ %{} 'CodeEntry
          :code $ quote $ defstyle css-shapes-list
            {} $ |$0 $ {} (:position :fixed) (:z-index 1001) (:top 44) (:left 120) (:min-width 40) (:max-height |84vh) (:padding "|8px 0") (:border-radius |4px) (:z-index 80) (:overflow :auto) (:padding-bottom 100) (:line-height |20px)
              :background-color $ hsl 0 0 100 $ Some 0.8
          :schema $ quote String
        'get-index! $ %{} 'CodeEntry
          :code $ quote $ defn get-index! ()
            let
                v @*index-cache
              swap! *index-cache inc
              , v
          :schema $ quote $ Fn (-> Number) (:features :state)
        'index->color $ %{} 'CodeEntry
          :code $ quote $ defn index->color (i)
            match i (0 |white) (1 |red) (2 |green) (3 |blue) (4 |#ff0) (5 |#f0f) (6 |#0ff) (_ |black)
          :schema $ quote $ Fn Number (-> String)
        'modal-state-op $ %{} 'CodeEntry
          :code $ quote $ defn modal-state-op (cursor state)
            app.schema/Op :states cursor $ decode-map-as state $ Map Tag Bool
          :schema $ quote $ Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> app.schema/Op) (:open :decode)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.controller $ :require (respo-ui.core :as ui)
          respo-ui.core :refer $ hsl
          respo.core :refer $ defcomp defeffect <> >> div button textarea span input list->
          respo.comp.space :refer $ space-x
          respo.css :refer $ defstyle
          respo-ui.css :as css
          respo-alerts.core :refer $ use-modal-menu use-modal
          triadica.perspective :as perspective
          triadica.vector :refer $ v-cross v-scale &v+
          app.schema :refer $ Shape ColorChoice
          app.updater :refer $ focused-shape
    'app.comp.landscape $ %{} 'FileEntry
      :defs $ {}
        'comp-landscape $ %{} 'CodeEntry
          :code $ quote $ defn comp-landscape (shapes)
            if (empty? shapes)
              group $ {}
              let
                  shape-list $ .to-list $ .distinct-values shapes
                object $ landscape-options shape-list
          :schema $ quote $ Fn (Map String app.schema/Shape) (-> SceneTree) (:features :js-ffi)
        'landscape-colors $ %{} 'CodeEntry
          :code $ quote $ defn landscape-colors (shape-list)
            concat & $ map shape-list $ fn (shape)
              repeat (:color-type shape) 3
          :schema $ quote $ Fn (List app.schema/Shape)
            -> $ List Number
        'landscape-options $ %{} 'CodeEntry
          :code $ quote $ defn landscape-options (shape-list)
            ->
              object-spec :triangles (inline-shader |shape.vert) (inline-shader |shape.frag)
              assoc :points $ Some $ landscape-vertices shape-list
              assoc :attributes $ Some $ {}
                :color_index $ landscape-colors shape-list
          :schema $ quote $ Fn (List app.schema/Shape) (-> ObjectSpec)
        'landscape-vertices $ %{} 'CodeEntry
          :code $ quote $ defn landscape-vertices (shape-list)
            concat & $ map shape-list shape-vertices
          :schema $ quote $ Fn (List app.schema/Shape)
            -> $ List $ List Number
        'shape-vertices $ %{} 'CodeEntry
          :code $ quote $ defn shape-vertices (shape)
            [] (:p0 shape) (:p1 shape) (:p2 shape)
          :schema $ quote $ Fn app.schema/Shape
            -> $ Tuple (List Number) (List Number) (List Number)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.landscape $ :require
          app.config :refer $ inline-shader
          triadica.alias :refer $ object group object-spec ObjectSpec
          triadica.global :refer $ SceneTree
    'app.config $ %{} 'FileEntry
      :defs $ {} $ 'inline-shader
        %{} 'CodeEntry
          :code $ quote $ defmacro inline-shader (file)
            let
                p $ str |shaders/ file
              quasiquote $ include-text ~p
          :schema $ quote $ Macro Syntax
            -> $ Expr String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry
          :code $ quote $ defref *store schema/store
          :schema $ quote $ Ref schema/Store
        'CanvasHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CanvasHost
            .get-context $ Fn app.main/CanvasHost String JsObject $ -> (JsNullish JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'apply-op! $ %{} 'CodeEntry
          :code $ quote $ defn apply-op! (action)
            let
                store @*store
                gen-id $ js-cast nanoid $ Fn (-> String)
                op-id $ gen-id
                next $ updater store action op-id
              when
                not $ identical? next store
                reset! *store next
                render-app!
            , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'canvas $ %{} 'CodeEntry
          :code $ quote $ def canvas
            .unwrap $ query-selector |canvas
          :schema $ quote js-ffi.browser/DomElementHost
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op data)
            match op
              (:action tag)
                if (= tag :move-point)
                  match (any:downcast data schema/MovePoint)
                    (:some mp)
                      apply-op! $ schema/Op :move-point mp
                    (:none) (js/console.warn "|invalid move-point payload" data)
                  js/console.warn "|unknown scene op" op
              (:state cursor)
                match
                  any:downcast data $ Map Tag Bool
                  (:some st)
                    apply-op! $ schema/Op :states
                      map cursor $ fn (k)
                        fn-type $ Fn Tag $ -> respo.schema/CoordKey
                        , k
                      , st
                  (:none) (js/console.warn "|invalid state payload" data)
            , &unit
          :schema $ quote $ Fn DispatchOp Any (-> Unit) (:features :io :js-ffi :state)
        'dispatch-view! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-view! (op) (apply-op! op)
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            if dev? $ calcit.js/load-console-formatter!
            twgl/setDefaults $ calcit.js/&js-object :attribPrefix |a_
            inject-hud!
            reset-canvas-size! canvas
            let
                host $ js-cast canvas 'app.main/CanvasHost
                context $ host .get-context |webgl $ calcit.js/&js-object :antialias true
              if (js-present? context)
                reset! *gl-context $ Some context
                raise |WebGL-context-unavailable
            render-app!
            render-control!
            start-control-loop! 10 on-control-event
            calcit.js/set! js/window.onresize $ fn (event) (reset-canvas-size! canvas) (render-app!)
            setup-mouse-events! canvas
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ def mount-target
            .unwrap $ respo-browser/query-selector |.controller
          :schema $ quote respo.dom/DomElement
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (respo/clear-cache!) (replace-control-loop! 10 on-control-event)
                calcit.js/set! js/window.onresize $ fn (event) (reset-canvas-size! canvas) (render-app!)
                setup-mouse-events! canvas
                render-app!
                let
                    hud-ok! $ js-cast hud! $ Fn String String (-> Unit)
                  hud-ok! |ok~ |OK
              let
                  hud-err! $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
                hud-err! |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            load-objects! (comp-container @*store) dispatch!
            paint-canvas!
            respo/render-with! mount-target
              fn () $ comp-controller @*store
              , dispatch-view!
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require (|./calcit.build-errors :default build-errors) (|bottom-tip :default hud!)
          triadica.config :refer $ dev? dpr
          |twgl.js :as twgl
          respo.core :as respo
          touch-control.core :refer $ render-control! start-control-loop! replace-control-loop!
          triadica.core :refer $ handle-key-event on-control-event load-objects! paint-canvas! handle-screen-click! setup-mouse-events! reset-canvas-size!
          triadica.global :refer $ *gl-context *uniform-data DispatchOp
          triadica.hud :refer $ inject-hud!
          app.comp.container :refer $ comp-container
          app.comp.controller :refer $ comp-controller
          triadica.alias :refer $ group
          app.schema :as schema
          app.updater :refer $ updater
          |nanoid :refer $ nanoid
          js-ffi.contract :refer $ expect-string
          respo.ffi.browser :as respo-browser
          js-ffi.browser :refer $ query-selector
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'ColorChoice $ %{} 'CodeEntry
          :code $ quote $ defstruct ColorChoice (:value Number) (:display respo.schema/Component)
          :schema $ quote StructDef
        'ControlNode $ %{} 'CodeEntry
          :code $ quote $ defunion ControlNode Bool (Map respo.schema/CoordKey ControlNode)
          :schema $ quote UnionDef
        'MeshField $ %{} 'CodeEntry
          :code $ quote $ defunion MeshField Tag String
            List $ List Number
            Map Tag $ List Number
          :schema $ quote UnionDef
        'MovePoint $ %{} 'CodeEntry
          :code $ quote $ defstruct MovePoint (:id String) (:point VertexSlot)
            :position $ List Number
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) (Map Tag Bool)
            :color-type Number
            :new-shape app.schema/Shape
            :rename-shape app.schema/RenameShape
            :move-point app.schema/MovePoint
            :delete-shape String
            :reset-color-type
            :focus-to String
          :schema $ quote EnumDef
        'RenameShape $ %{} 'CodeEntry
          :code $ quote $ defstruct RenameShape (:id String) (:name String)
          :schema $ quote StructDef
        'Shape $ %{} 'CodeEntry
          :code $ quote $ defstruct Shape
            :p0 $ List Number
            :p1 $ List Number
            :p2 $ List Number
            :color-type Number
            :name $ Option String
            :id $ Option String
            :index Number
          :schema $ quote StructDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :shapes $ Map String app.schema/Shape
            :states $ Map Tag app.schema/ControlNode
            :current-color-type Number
            :current-focus $ Option String
          :schema $ quote StructDef
        'VertexSlot $ %{} 'CodeEntry
          :code $ quote $ defenum VertexSlot (:p0) (:p1) (:p2)
          :schema $ quote EnumDef
        'shape $ %{} 'CodeEntry
          :code $ quote $ def shape
            Shape :p0 ([] 0 0 0) :p1 ([] 0 0 0) :p2 ([] 0 0 0) :color-type 0 :name (Some |) :id None :index 0
          :schema $ quote Shape
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :shapes ({}) :states ({}) :current-color-type 0 :current-focus None
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'focused-shape $ %{} 'CodeEntry
          :code $ quote $ defn focused-shape (store)
            match (:current-focus store)
              (:none) None
              (:some id)
                get (:shapes store) id
          :schema $ quote $ Fn schema/Store
            -> $ Option schema/Shape
        'updater $ %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id)
            match op
              (:states cursor data)
                assoc store :states $ decode-map-as
                  update-state-tree (:states store) cursor data
                  Map Tag app.schema/ControlNode
              (:color-type color) (assoc store :current-color-type color)
              (:new-shape candidate)
                let
                    shape $ assoc candidate :id $ Some op-id
                  -> store
                    assoc :current-focus $ Some op-id
                    assoc :shapes $ assoc (:shapes store) op-id shape
              (:rename-shape change)
                let
                    shapes $ :shapes store
                    id $ :id change
                    shape $ .unwrap $ get shapes id
                  assoc store :shapes $ assoc shapes id $ assoc shape :name
                    Some $ :name change
              (:move-point change)
                let
                    shapes $ :shapes store
                    id $ :id change
                    shape $ .unwrap $ get shapes id
                    position $ :position change
                    next $ match (:point change)
                      (:p0) (assoc shape :p0 position)
                      (:p1) (assoc shape :p1 position)
                      (:p2) (assoc shape :p2 position)
                  assoc store :shapes $ assoc shapes id next
              (:delete-shape id)
                assoc store :shapes $ dissoc (:shapes store) id
              (:reset-color-type)
                match (focused-shape store)
                  (:none) store
                  (:some shape)
                    let
                        id $ .unwrap $ :id shape
                      assoc store :shapes $ assoc (:shapes store) id $ assoc shape :color-type (:current-color-type store)
              (:focus-to id)
                assoc store :current-focus $ Some id
          :schema $ quote $ Fn schema/Store schema/Op String (-> schema/Store)
          :tests $ [] $ %{} 'TestEntry (:name |moves-each-vertex-independently)
            :code $ quote $ let
                initial $ updater schema/store (schema/Op :new-shape schema/shape) |triangle
                move $ fn (db slot point)
                  fn-type $ Fn schema/Store schema/VertexSlot (List Number) (-> schema/Store)
                  updater db
                    schema/Op :move-point $ schema/MovePoint :id |triangle :point slot :position point
                    , |drag
                p0 $ [] 1 2 3
                p1 $ [] 4 5 6
                p2 $ [] 7 8 9
                after-p0 $ move initial (schema/VertexSlot :p0) p0
                next $ move after-p0 (schema/VertexSlot :p1) p1
                final $ move next (schema/VertexSlot :p2) p2
                expected $ -> schema/shape
                  assoc :id $ Some |triangle
                  assoc :p0 p0
                  assoc :p1 p1
                  assoc :p2 p2
              assert= (Some expected) (focused-shape final)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require
          respo.cursor :refer $ update-state-tree
          app.schema :as schema
