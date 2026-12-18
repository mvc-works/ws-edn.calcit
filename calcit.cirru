
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |ws-edn
  :entries $ {}
    :default $ {} (:description |) (:init-fn 'ws-edn.app.page/main!) (:mode :js) (:reload-fn 'ws-edn.app.page/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |cumulo-util.calcit/ |js-ffi/
      :type-slots $ {}
    :server $ {} (:description |) (:init-fn 'ws-edn.app.server/main!) (:mode :js) (:reload-fn 'ws-edn.app.server/reload!) (:target :node)
      :feature-policy $ {}
      :modules $ []
      :type-slots $ {}
  :files $ {}
    'ws-edn.app.page $ %{} 'FileEntry
      :defs $ {}
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (println |start) (calcit.js/load-console-formatter!)
            let
                on-open $ fn (event)
                  fn-type $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
                  println |open
                  ws-send! $ : test
                  , &unit
                on-data $ fn (data) (js/console.log |data data) &unit
                on-close $ fn (event) (println |close) &unit
              ws-edn.client/ws-connect-typed! (do |wss://localhost:5001 |ws://localhost:9001)
                ws-edn.client/ClientConfig :retry-base-ms None :retry-max-ms None :retry-jitter None :heartbeat-timeout-ms None :class-mapper $ {} $ :Track
                  any:box $ Track :message | :time |
                ws-edn.client/ClientCallbacks :on-open (Some on-open) :on-close (Some on-close) :on-error None :on-data $ Some on-data
            js/setInterval
              fn ()
                println "|connected try send" $ ws-connected?
                ws-send! $ {} $ :data "|just message"
                ws-send! $ : message |in |string
                ws-send! $ Track :message "|from client" :time $ current-iso-time!
              , 2000
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            ws-set-on-data! $ fn (data)
              fn-type $ Fn T (-> Unit) (:generics T) (:features :io)
              println "|reloaded 8:" data
            println |reload
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns ws-edn.app.page
          :require
            ws-edn.client :refer $ ws-connect! ws-send! ws-connected? ws-set-on-data!
            ws-edn.schema :refer $ Track
            ws-edn.util :refer $ current-iso-time!
    'ws-edn.app.server $ %{} 'FileEntry
      :defs $ {}
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (println |started) (calcit.js/load-console-formatter!)
            let
                on-listening $ fn () (println "|server listening") &unit
                on-open $ fn (sid socket)
                  fn-type $ Fn String ws-edn.server/NodeWebSocketHost (-> Unit) (:features :js-ffi)
                  println |opened sid
                  wss-send! sid $ : op "|initial message"
                  , &unit
                on-data $ fn (sid data) (js/console.log "|just data" sid data) &unit
                on-close $ fn (sid code) (println |close sid) &unit
              ws-edn.server/wss-serve-typed! 9001
                ws-edn.server/ServerConfig :host None :cert None :key None :class-mapper $ {} $ :Track
                  any:box $ Track :message | :time |
                ws-edn.server/ServerCallbacks :on-listening (Some on-listening) :on-open (Some on-open) :on-data (Some on-data) :on-close (Some on-close) :on-error None
            js/setInterval
              fn () (println |heartbeat)
                wss-each! $ fn (sid socket)
                  fn-type $ Fn String ws-edn.server/NodeWebSocketHost (-> Unit) (:features :js-ffi)
                  js/console.log sid
                  wss-send! sid $ : message "|event 2s"
                  wss-send! sid $ Track :message "|from server" :time $ current-iso-time!
              , 2000
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            wss-set-on-data! $ fn (sid data) (js/console.log "|reloaded 8:" sid data) &unit
            println |reload!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns ws-edn.app.server
          :require
            ws-edn.server :refer $ wss-serve! wss-send! wss-each! wss-set-on-data!
            ws-edn.schema :refer $ Track
            ws-edn.util :refer $ current-iso-time!
    'ws-edn.client $ %{} 'FileEntry
      :defs $ {}
        '*global-client $ %{} 'CodeEntry
          :doc "|Global Ref that stores the WebSocket instance. Used internally to track the current connection."
          :code $ quote $ defref *global-client None
          :examples $ []
          :schema $ quote $ Ref (Option WsClient)
        'BrowserMessageEventHost $ %{} 'CodeEntry
          :doc "|Typed message-event payload exposed by browser WebSocket callbacks."
          :code $ quote $ deftrait BrowserMessageEventHost (:data 'JsValue)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'BrowserWebSocketHost $ %{} 'CodeEntry
          :doc "|Typed browser WebSocket surface used by the client lifecycle adapter."
          :code $ quote $ deftrait BrowserWebSocketHost
            :onopen $ Fn js-ffi.browser/EventHost $ -> Unit
            :onmessage $ Fn BrowserMessageEventHost $ -> Unit
            :onclose $ Fn js-ffi.browser/EventHost $ -> Unit
            :onerror $ Fn js-ffi.browser/EventHost $ -> Unit
            .send $ Fn BrowserWebSocketHost String $ -> Unit
            .close $ Fn BrowserWebSocketHost $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :onclose :onerror :onmessage :onopen
          :schema $ quote Trait
        'ClientCallbackMode $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum ClientCallbackMode (:legacy) (:typed ClientCallbacks)
          :examples $ []
          :schema $ quote EnumDef
        'ClientCallbacks $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct ClientCallbacks
            :on-open $ Option $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
            :on-close $ Option $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
            :on-error $ Option $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
            :on-data $ Option $ Fn EdnValue (-> Unit) (:features :io :js-ffi :state)
          :examples $ []
          :schema $ quote StructDef
        'ClientConfig $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct ClientConfig
            :retry-base-ms $ Option Number
            :retry-max-ms $ Option Number
            :retry-jitter $ Option Number
            :heartbeat-timeout-ms $ Option Number
            :class-mapper $ Map Tag Any
          :examples $ []
          :schema $ quote StructDef
        'WsClient $ %{} 'CodeEntry
          :doc "|Browser WebSocket client with nominal lifecycle methods."
          :code $ quote $ defstruct WsClient
            :state $ Ref WsClientState
            :url String
            :options $ Map Tag Number
            :callbacks ClientCallbackMode
            :on-data $ Ref $ Option
              Fn EdnValue (-> Unit) (:features :state :io :js-ffi)
            :socket-factory $ Fn String (-> ws-edn.client/BrowserWebSocketHost) (:features :js-ffi)
            :lifecycle-cleanup $ Ref $ Option
              Fn $ -> Unit
            :retry-state $ Ref cumulo-util.realtime/RetryBackoff
            :reconnect-timer $ Ref $ Option Number
            :heartbeat-timeout-ms $ Option Number
            :heartbeat-lease $ Ref $ Option cumulo-util.realtime/HeartbeatLease
            :heartbeat-timer $ Ref $ Option Number
            :impls WsClientOps
          :examples $ []
          :schema $ quote StructDef
        'WsClientOps $ %{} 'CodeEntry (:doc "|Method contract for browser WebSocket clients.")
          :code $ quote $ deftrait WsClientOps
            .connected? $ Fn Self (-> Bool) (:features :state)
            .send $ Fn Self D (-> ws-edn.client/WsSendOutcome) (:generics D) (:features :js-ffi :state)
            .close $ Fn Self (-> Unit) (:features :js-ffi :state)
            .reconnect $ Fn Self (-> Unit) (:features :js-ffi :state)
          :examples $ []
          :schema $ quote Trait
        'WsClientOpsImpl $ %{} 'CodeEntry (:doc "|Lifecycle method implementation for WsClient.")
          :code $ quote $ defimpl WsClient WsClientOps (.connected? client-connected?) (.send client-send) (.close client-close!) (.reconnect client-reconnect!)
          :examples $ []
          :schema $ quote Impl
        'WsClientState $ %{} 'CodeEntry
          :doc "|Generation, phase, and current host socket for one browser client."
          :code $ quote $ defstruct WsClientState (:generation Number) (:phase WsConnectionPhase)
            :socket $ Option BrowserWebSocketHost
          :examples $ []
          :schema $ quote StructDef
        'WsConnectionPhase $ %{} 'CodeEntry (:doc "|Explicit browser WebSocket lifecycle phase.")
          :code $ quote $ defenum WsConnectionPhase (:connecting) (:open) (:backoff) (:closing) (:closed)
          :examples $ []
          :schema $ quote EnumDef
        'WsSendOutcome $ %{} 'CodeEntry
          :doc "|Typed outcome from attempting a browser WebSocket send."
          :code $ quote $ defenum WsSendOutcome (:sent) (:not-open WsConnectionPhase)
          :examples $ []
          :schema $ quote EnumDef
        'cancel-client-heartbeat! $ %{} 'CodeEntry
          :doc "|Cancels and clears the heartbeat deadline timer and lease."
          :code $ quote $ defn cancel-client-heartbeat! (client)
            let
                timer-ref $ :heartbeat-timer client
              match @timer-ref
                (:some timer) (js/clearTimeout timer)
                (:none) &unit
              reset! timer-ref None
              reset! (:heartbeat-lease client) None
              , &unit
          :examples $ []
          :schema $ quote $ Fn WsClient (-> Unit) (:features :js-ffi :state)
        'cancel-client-reconnect! $ %{} 'CodeEntry
          :doc "|Cancels and clears the single pending reconnect timer."
          :code $ quote $ defn cancel-client-reconnect! (client)
            let
                timer-ref $ :reconnect-timer client
              match @timer-ref
                (:some timer)
                  do (js/clearTimeout timer) (reset! timer-ref None) &unit
                (:none) &unit
          :examples $ []
          :schema $ quote $ Fn WsClient (-> Unit) (:features :js-ffi :state)
        'checked-message-text $ %{} 'CodeEntry (:doc "|在浏览器 WebSocket 边界确认消息为文本。")
          :code $ quote $ defn checked-message-text (data)
            match (try-decode-map-as data 'String)
              (:ok text) text
              (:err _) (raise "|ws-edn expected a text WebSocket message")
          :examples $ []
          :schema $ quote $ Fn T (-> String) (:generics T) (:features :js-ffi)
        'checked-now-ms $ %{} 'CodeEntry (:doc "|读取浏览器当前毫秒时间，并在 JS 边界检查其为 Number。")
          :code $ quote $ defn checked-now-ms ()
            match
              try-decode-map-as (js/Date.now) 'Number
              (:ok now) now
              (:err _) (raise "|ws-edn expected Date.now to return a Number")
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'checked-random-number $ %{} 'CodeEntry (:doc "|在 JS 边界读取随机数并检查其为 Number。")
          :code $ quote $ defn checked-random-number ()
            match
              try-decode-map-as (js/Math.random) 'Number
              (:ok value) value
              (:err _) (raise "|ws-edn expected Math.random to return a Number")
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'cleanup-client-lifecycle! $ %{} 'CodeEntry
          :doc "|Runs and clears the optional browser lifecycle cleanup capability."
          :code $ quote $ defn cleanup-client-lifecycle! (client)
            let
                cleanup-ref $ :lifecycle-cleanup client
              match @cleanup-ref
                (:some cleanup)
                  do (cleanup) (reset! cleanup-ref None) &unit
                (:none) &unit
          :examples $ []
          :schema $ quote $ Fn WsClient (-> Unit) (:features :state)
        'client-close! $ %{} 'CodeEntry
          :doc "|Method implementation for explicitly closing a client."
          :code $ quote $ defn client-close! (client) (cancel-client-reconnect! client) (cancel-client-heartbeat! client) (cleanup-client-lifecycle! client)
            let
                state-ref $ :state client
                state @state-ref
              assert-type state WsClientState
              match (:socket state)
                (:some socket)
                  do
                    reset! state-ref $ .assoc state :phase $ WsConnectionPhase :closing
                    .!close socket
                    , &unit
                (:none)
                  do
                    reset! state-ref $ .assoc state :phase $ WsConnectionPhase :closed
                    , &unit
          :examples $ []
          :schema $ quote $ Fn WsClient (-> Unit) (:features :js-ffi :state)
        'client-connected? $ %{} 'CodeEntry
          :doc "|Method implementation for checking the open phase."
          :code $ quote $ defn client-connected? (client)
            let
                state $ deref $ :state client
              assert-type state WsClientState
              = (WsConnectionPhase :open) (:phase state)
          :examples $ []
          :schema $ quote $ Fn WsClient (-> Bool) (:features :state)
        'client-option-callback $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn client-option-callback (options key)
            match (get options key)
              (:some value)
                if (fn? value) (Some value) None
              (:none) None
          :examples $ []
          :schema $ quote $ Fn (Map Tag V) Tag
            -> $ Option AnyFn
            :generics V
            :features :js-ffi
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |rejects-missing-callback)
              :code $ quote $ assert= None
                client-option-callback ({}) :on-data
              :tags $ #{} :unit
            %{} 'TestEntry (:name |rejects-number-callback)
              :code $ quote $ assert= None
                client-option-callback
                  {} $ :on-data 42
                  , :on-data
              :tags $ #{} :unit
            %{} 'TestEntry (:name |rejects-tag-callback)
              :code $ quote $ assert= None
                client-option-callback
                  {} $ :on-data :event
                  , :on-data
              :tags $ #{} :unit
            %{} 'TestEntry (:name |preserves-zero-arity-callback)
              :code $ quote $ let
                  callback $ fn () &unit
                assert= (Some callback)
                  client-option-callback
                    {} $ :on-data callback
                    , :on-data
              :tags $ #{} :unit
            %{} 'TestEntry (:name |preserves-one-arity-callback)
              :code $ quote $ let
                  callback $ fn (data) &unit
                assert= (Some callback)
                  client-option-callback
                    {} $ :on-data callback
                    , :on-data
              :tags $ #{} :unit
            %{} 'TestEntry (:name |retains-callback-identity-without-calling)
              :code $ quote $ let
                  calls $ ref 0
                  callback $ fn () (swap! calls inc) &unit
                assert= None $ ws-edn.client/client-option-callback
                  {} $ :on-data None
                  , :on-data
                assert= None $ ws-edn.client/client-option-callback
                  {} $ :on-data false
                  , :on-data
                assert= None $ ws-edn.client/client-option-callback
                  {} $ :on-data |
                  , :on-data
                assert= None $ ws-edn.server/server-option-callback
                  {} $ :on-data None
                  , :on-data
                assert= None $ ws-edn.server/server-option-callback
                  {} $ :on-data false
                  , :on-data
                assert= None $ ws-edn.server/server-option-callback
                  {} $ :on-data |
                  , :on-data
                assert= (Some callback)
                  ws-edn.client/client-option-callback
                    {} $ :on-data callback
                    , :on-data
                assert= (Some callback)
                  ws-edn.server/server-option-callback
                    {} $ :on-data callback
                    , :on-data
                assert= 0 @calls
              :tags $ #{} :options-contract :unit
        'client-option-number $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn client-option-number (options key)
            match (get options key)
              (:some value)
                match (try-decode-map-as value 'Number)
                  (:ok number) (Some number)
                  (:err _) None
              (:none) None
          :examples $ []
          :schema $ quote $ Fn (Map Tag V) Tag
            -> $ Option Number
            :generics V
            :features :js-ffi
          :tests $ []
            %{} 'TestEntry (:name |missing-number-option-is-none)
              :code $ quote $ assert= None
                client-option-number ({}) :retry-base-ms
              :tags $ #{} :options-contract :unit
            %{} 'TestEntry (:name |wrong-number-option-is-none)
              :code $ quote $ do
                assert= None $ client-option-number
                  {} $ :retry-base-ms |500
                  , :retry-base-ms
                assert= None $ client-option-number
                  {} $ :retry-base-ms false
                  , :retry-base-ms
                assert= None $ client-option-number
                  {} $ :retry-base-ms None
                  , :retry-base-ms
              :tags $ #{} :options-contract :unit
            %{} 'TestEntry (:name |zero-number-option-is-preserved)
              :code $ quote $ assert= (Some 0)
                client-option-number
                  {} $ :retry-base-ms 0
                  , :retry-base-ms
              :tags $ #{} :options-contract :unit
            %{} 'TestEntry
              :name |number-option-retains-negative-and-fractional-values
              :code $ quote $ do
                assert= (Some -1)
                  client-option-number
                    {} $ :retry-base-ms -1
                    , :retry-base-ms
                assert= (Some 0.25)
                  client-option-number
                    {} $ :retry-base-ms 0.25
                    , :retry-base-ms
              :tags $ #{} :options-contract :unit
        'client-reconnect! $ %{} 'CodeEntry
          :doc "|Method implementation for replacing the active generation."
          :code $ quote $ defn client-reconnect! (client) (cancel-client-reconnect! client) (connect-client! client)
          :examples $ []
          :schema $ quote $ Fn WsClient (-> Unit) (:features :io :js-ffi :state)
        'client-recover! $ %{} 'CodeEntry
          :doc "|Reconnects from closed or backoff after cancelling a pending timer, preserving single-flight attempts."
          :code $ quote $ defn client-recover! (client)
            let
                state $ deref $ :state client
              assert-type state WsClientState
              if
                or
                  = (WsConnectionPhase :closed) (:phase state)
                  = (WsConnectionPhase :backoff) (:phase state)
                do (cancel-client-reconnect! client) (connect-client! client) &unit
                , &unit
          :examples $ []
          :schema $ quote $ Fn WsClient (-> Unit) (:features :io :state)
        'client-send $ %{} 'CodeEntry
          :doc "|Method implementation returning a typed send outcome."
          :code $ quote $ defn client-send (client data)
            let
                state $ deref $ :state client
              assert-type state WsClientState
              if
                = (WsConnectionPhase :open) (:phase state)
                match (:socket state)
                  (:some socket)
                    do
                      .!send socket $ format-cirru-edn data
                      WsSendOutcome :sent
                  (:none)
                    WsSendOutcome :not-open $ :phase state
                WsSendOutcome :not-open $ :phase state
          :examples $ []
          :schema $ quote $ Fn WsClient D (-> WsSendOutcome) (:generics D) (:features :js-ffi :state)
        'client-state-handle $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn client-state-handle (value)
            match (try-struct->map value)
              (:some _)
                struct-match value (WsClient client client)
                  _ _ $ raise "|[ws-edn] expected a WsClient state handle"
              (:none) (raise "|[ws-edn] expected a WsClient state handle")
          :examples $ []
          :schema $ quote $ Fn ClientInput (-> WsClient) (:generics ClientInput) (:open :decode)
          :tests $ []
            %{} 'TestEntry (:expect-trap "|[ws-edn] expected a WsClient state handle") (:name |rejects-invalid-handles)
              :code $ quote $ client-state-handle None
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:expect-trap "|[ws-edn] expected a WsClient state handle") (:name |rejects-invalid-handle-number)
              :code $ quote $ client-state-handle 0
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:expect-trap "|[ws-edn] expected a WsClient state handle") (:name |rejects-invalid-handle-bool)
              :code $ quote $ client-state-handle false
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:expect-trap "|[ws-edn] expected a WsClient state handle") (:name |rejects-invalid-handle-map)
              :code $ quote $ client-state-handle ({})
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:expect-trap "|[ws-edn] expected a WsClient state handle") (:name |rejects-invalid-handle-list)
              :code $ quote $ client-state-handle ([])
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:expect-trap "|[ws-edn] expected a WsClient state handle") (:name |rejects-invalid-handle-state)
              :code $ quote $ client-state-handle
                WsClientState :generation 0 :phase (WsConnectionPhase :closed) :socket None
              :tags $ #{} :regression :unit
        'client-typed-options $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn client-typed-options (config callbacks)
            let
                initial $ assert-type ({}) (Map Tag Number)
                base $ match (:retry-base-ms config)
                  (:some v) (.assoc initial :retry-base-ms v)
                  (:none) initial
                max-retry $ match (:retry-max-ms config)
                  (:some v) (.assoc base :retry-max-ms v)
                  (:none) base
                jitter $ match (:retry-jitter config)
                  (:some v) (.assoc max-retry :retry-jitter v)
                  (:none) max-retry
              match (:heartbeat-timeout-ms config)
                (:some v) (.assoc jitter :heartbeat-timeout-ms v)
                (:none) jitter
          :examples $ []
          :schema $ quote $ Fn ClientConfig ClientCallbacks
            -> $ Map Tag Number
        'connect-client! $ %{} 'CodeEntry
          :doc "|Starts a new generation and installs stale-event-safe host callbacks."
          :code $ quote $ defn connect-client! (client) (cancel-client-heartbeat! client)
            let
                state-ref $ :state client
                previous @state-ref
              assert-type previous WsClientState
              let
                  generation $ inc $ :generation previous
                  connecting-state $ WsClientState :generation generation :phase (WsConnectionPhase :connecting) :socket None
                reset! state-ref connecting-state
                match (:socket previous)
                  (:some socket)
                    do (.!close socket) &unit
                  (:none) &unit
                let
                    socket $
                      :socket-factory client
                      :url client
                  reset! state-ref $ WsClientState :generation generation :phase (WsConnectionPhase :connecting) :socket $ Some socket
                  calcit.js/set! (.-onopen socket)
                    fn (event)
                      fn-type $ Fn js-ffi.browser/EventHost $ -> Unit
                      when (generation-current? @state-ref generation) (cancel-client-reconnect! client)
                        let
                            retry-state $ assert-type
                              deref $ :retry-state client
                              , 'cumulo-util.realtime/RetryBackoff
                          reset! (:retry-state client) (retry-state .reset)
                        reset! state-ref $ .assoc @state-ref :phase $ WsConnectionPhase :open
                        renew-client-heartbeat! client generation
                        match (:callbacks client)
                          (:legacy) &unit
                          (:typed callbacks)
                            match (:on-open callbacks)
                              (:some callback) (callback event)
                              (:none) &unit
                      , &unit
                  calcit.js/set! (.-onmessage socket)
                    fn (event)
                      fn-type $ Fn BrowserMessageEventHost $ -> Unit
                      when (generation-current? @state-ref generation) (renew-client-heartbeat! client generation)
                        match
                          deref $ :on-data client
                          (:some callback)
                            let
                                parsed $ parse-client-message (.-data event) edn:parse
                              match parsed
                                (:ok data) (callback data)
                                (:err message)
                                  let
                                      failure $ calcit.js/new js/Error message
                                    if (notify-client-error! client failure) &unit $ raise message
                          (:none) &unit
                      , &unit
                  calcit.js/set! (.-onclose socket)
                    fn (event)
                      fn-type $ Fn js-ffi.browser/EventHost $ -> Unit
                      when (generation-current? @state-ref generation) (cancel-client-heartbeat! client)
                        let
                            current-state $ assert-type (deref state-ref) WsClientState
                            explicit-close? $ = (WsConnectionPhase :closing) (:phase current-state)
                          reset! state-ref $ WsClientState :generation generation :phase (WsConnectionPhase :closed) :socket None
                          match (:callbacks client)
                            (:legacy) &unit
                            (:typed callbacks)
                              match (:on-close callbacks)
                                (:some callback) (callback event)
                                (:none) &unit
                          when (not explicit-close?) (schedule-client-reconnect! client)
                      , &unit
                  calcit.js/set! (.-onerror socket)
                    fn (error)
                      fn-type $ Fn js-ffi.browser/EventHost $ -> Unit
                      when (generation-current? @state-ref generation) (js/console.error |Failed-to-establish-WebSocket-connection error) (notify-client-error! client error)
                      , &unit
                  , &unit
          :examples $ []
          :schema $ quote $ Fn WsClient (-> Unit) (:features :io :js-ffi :state)
        'create-client-with! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn create-client-with! (url options socket-factory)
            create-client-with-callbacks! url options (ClientCallbackMode :legacy) socket-factory
          :examples $ []
          :schema $ quote $ Fn String (Map Tag V)
            Fn String $ -> BrowserWebSocketHost
            -> WsClient
            :generics V
            :features :io :js-ffi :state
        'create-client-with-callbacks! $ %{} 'CodeEntry
          :doc "|Creates a client with an injected socket factory, primarily for tests and adapters."
          :code $ quote $ defn create-client-with-callbacks! (url options callbacks socket-factory)
            let
                state-ref $ ref $ WsClientState :generation 0 :phase (WsConnectionPhase :closed) :socket None
                on-data-ref $ assert-type (ref None)
                  Ref $ Option $ Fn EdnValue (-> Unit) (:features :io :state :js-ffi)
                lifecycle-cleanup-ref $ assert-type (ref None)
                  Ref $ Option $ Fn (-> Unit)
                retry-base-ms $ match (client-option-number options :retry-base-ms)
                  (:some value) value
                  (:none) 500
                retry-max-ms $ match (client-option-number options :retry-max-ms)
                  (:some value) value
                  (:none) 30000
                retry-jitter $ match (client-option-number options :retry-jitter)
                  (:some value) value
                  (:none) 0.2
                retry-state-ref $ ref $ retry-backoff retry-base-ms retry-max-ms retry-jitter
                reconnect-timer-ref $ ref $ assert-type None (Option Number)
                heartbeat-timeout-ms $ client-option-number options :heartbeat-timeout-ms
                heartbeat-lease-ref $ ref $ assert-type None (Option cumulo-util.realtime/HeartbeatLease)
                heartbeat-timer-ref $ ref $ assert-type None (Option Number)
                resolved-callbacks $ match callbacks
                  (:legacy)
                    let
                        legacy-on-open $ match (client-option-callback options :on-open)
                          (:some cb)
                            let
                                typed-cb $ js-cast cb $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
                              Some $ fn (event)
                                fn-type $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
                                typed-cb event
                                , &unit
                          (:none) None
                        legacy-on-close $ match (client-option-callback options :on-close)
                          (:some cb)
                            let
                                typed-cb $ js-cast cb $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
                              Some $ fn (event)
                                fn-type $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
                                typed-cb event
                                , &unit
                          (:none) None
                        legacy-on-error $ match (client-option-callback options :on-error)
                          (:some cb)
                            let
                                typed-cb $ js-cast cb $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
                              Some $ fn (err)
                                fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
                                typed-cb err
                                , &unit
                          (:none) None
                        legacy-on-data $ match (client-option-callback options :on-data)
                          (:some cb)
                            let
                                typed-cb $ js-cast cb $ Fn JsValue (-> Unit) (:features :io :state :js-ffi)
                              Some $ fn (data)
                                fn-type $ Fn EdnValue (-> Unit) (:features :io :state :js-ffi)
                                typed-cb $ js-value:from data
                                , &unit
                          (:none) None
                      ClientCallbackMode :typed $ ClientCallbacks :on-open legacy-on-open :on-close legacy-on-close :on-error legacy-on-error :on-data legacy-on-data
                  (:typed typed-callbacks) (ClientCallbackMode :typed typed-callbacks)
                numeric-options $ assert-type ({}) (Map Tag Number)
                client $ WsClient :state state-ref :url url :options numeric-options :callbacks resolved-callbacks :on-data on-data-ref :socket-factory socket-factory :lifecycle-cleanup lifecycle-cleanup-ref :retry-state retry-state-ref :reconnect-timer reconnect-timer-ref :heartbeat-timeout-ms heartbeat-timeout-ms :heartbeat-lease heartbeat-lease-ref :heartbeat-timer heartbeat-timer-ref
              match resolved-callbacks
                (:legacy) &unit
                (:typed typed-callbacks)
                  reset! on-data-ref $ :on-data typed-callbacks
              connect-client! $ client-state-handle client
              , client
          :examples $ []
          :schema $ quote $ Fn String (Map Tag V) ClientCallbackMode
            Fn String $ -> BrowserWebSocketHost
            -> WsClient
            :generics V
            :features :io :js-ffi :state
        'create-client-with-typed! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn create-client-with-typed! (url config callbacks socket-factory)
            create-client-with-callbacks! url (client-typed-options config callbacks) (ClientCallbackMode :typed callbacks) socket-factory
          :examples $ []
          :schema $ quote $ Fn String ClientConfig ClientCallbacks
            Fn String (-> BrowserWebSocketHost) (:features :js-ffi)
            -> WsClient
            :features :io :js-ffi :state
        'generation-current? $ %{} 'CodeEntry
          :doc "|Returns whether an event belongs to the active socket generation."
          :code $ quote $ defn generation-current? (state generation)
            = (:generation state) generation
          :examples $ []
          :schema $ quote $ Fn WsClientState Number (-> Bool)
          :tests $ [] $ %{} 'TestEntry (:name |accepts-only-current-generation)
            :code $ quote $ let
                state $ WsClientState :generation 2 :phase (WsConnectionPhase :connecting) :socket None
              assert "|current generation should match" $ = true $ generation-current? state 2
              assert "|stale generation should not match" $ = false $ generation-current? state 1
            :tags $ #{} :unit
        'install-browser-lifecycle! $ %{} 'CodeEntry
          :doc "|Installs visibility and online recovery signals for a browser client."
          :code $ quote $ defn install-browser-lifecycle! (input)
            let
                client $ client-state-handle input
              cleanup-client-lifecycle! client
              let
                  cleanup $ watch-browser-lifecycle!
                    fn (signal)
                      when
                        or (= signal :visible) (= signal :online)
                        client-recover! client
                      , &unit
                    , None
                reset! (:lifecycle-cleanup client) (Some cleanup)
                , &unit
          :examples $ []
          :schema $ quote $ Fn ClientInput (-> Unit) (:generics ClientInput) (:features :io :js-ffi :state)
        'notify-client-error! $ %{} 'CodeEntry
          :doc "|调用已有 on-error 一次并报告是否通知；保留开放宿主错误对象与 callback 的异常传播。"
          :code $ quote $ defn notify-client-error! (client error)
            match (:callbacks client)
              (:legacy) false
              (:typed callbacks)
                match (:on-error callbacks)
                  (:some callback)
                    do
                      callback $ expect-object |client-error error
                      , true
                  (:none) false
          :examples $ []
          :schema $ quote $ Fn WsClient E (-> Bool) (:generics E) (:features :io :js-ffi :state)
        'parse-client-message $ %{} 'CodeEntry
          :doc "|校验文本帧并用传入的 decoder 解析，返回 Result<Payload,String>；错误不携带原始帧或解析器诊断。payload 类型由 decoder 决定，connect-client! 传入带 class-mapper 的开放 EDN 解析。"
          :code $ quote $ defn parse-client-message (data decode)
            match (try-decode-map-as data 'String)
              (:ok text)
                match (decode text)
                  (:ok payload) (Result :ok payload)
                  (:err _) (Result :err "|[ws-edn/message] invalid Cirru EDN")
              (:err _)
                Result :err "|[ws-edn/message] expected a text WebSocket message"
          :examples $ []
          :schema $ quote $ Fn Data
            Fn String $ -> $ Result Payload String
            -> $ Result Payload String
            :generics Data Payload
          :tests $ []
            %{} 'TestEntry (:name |valid-open-payloads)
              :code $ quote $ do
                assert=
                  Result :ok $ EdnValue :nil
                  parse-client-message "|do nil" edn:parse
                assert=
                  Result :ok $ EdnValue :bool false
                  parse-client-message "|do false" edn:parse
                assert=
                  Result :ok $ EdnValue :list $ [] (EdnValue :number 1) (EdnValue :number 2)
                  parse-client-message "|[] 1 2" edn:parse
              :tags $ #{} :message-boundary :unit
            %{} 'TestEntry (:name |rejects-non-text)
              :code $ quote $ do
                assert=
                  Result :err "|[ws-edn/message] expected a text WebSocket message"
                  parse-client-message None edn:parse
                assert=
                  Result :err "|[ws-edn/message] expected a text WebSocket message"
                  parse-client-message 42 edn:parse
                assert=
                  Result :err "|[ws-edn/message] expected a text WebSocket message"
                  parse-client-message false edn:parse
              :tags $ #{} :message-boundary :unit
            %{} 'TestEntry (:name |rejects-malformed-edn)
              :code $ quote $ assert= (Result :err "|[ws-edn/message] invalid Cirru EDN") (parse-client-message |{ edn:parse)
              :tags $ #{} :message-boundary :unit
            %{} 'TestEntry (:name |redacts-private-frame)
              :code $ quote $ assert= (Result :err "|[ws-edn/message] invalid Cirru EDN") (parse-client-message "|{} $ :token $ unrecognized-private-token-7f12" edn:parse)
              :tags $ #{} :message-boundary :unit
        'renew-client-heartbeat! $ %{} 'CodeEntry
          :doc "|Renews an enabled heartbeat lease and closes the current generation after its deadline."
          :code $ quote $ defn renew-client-heartbeat! (client generation)
            match (:heartbeat-timeout-ms client)
              (:none) &unit
              (:some timeout-ms)
                do (cancel-client-heartbeat! client)
                  let
                      lease-ref $ :heartbeat-lease client
                      timer-ref $ :heartbeat-timer client
                      state-ref $ :state client
                      now-ms $ checked-now-ms
                      lease $ heartbeat-lease now-ms timeout-ms
                      this-timer-ref $ ref $ assert-type None (Option Number)
                      timer $ set-timeout!
                        fn ()
                          match @timer-ref
                            (:some active-timer)
                              match @this-timer-ref
                                (:some expected-timer)
                                  when (= active-timer expected-timer) (reset! timer-ref None)
                                    let
                                        state $ assert-type (deref state-ref) WsClientState
                                        current-now $ checked-now-ms
                                      when
                                        and (generation-current? state generation)
                                          = (WsConnectionPhase :open) (:phase state)
                                        match @lease-ref
                                          (:some current-lease)
                                            let
                                                current-lease $ assert-type current-lease 'cumulo-util.realtime/HeartbeatLease
                                              when (current-lease .expired? current-now)
                                                match (:socket state)
                                                  (:some socket) (.!close socket)
                                                  (:none) &unit
                                          (:none) &unit
                                (:none) &unit
                            (:none) &unit
                          , &unit
                        , timeout-ms
                    reset! this-timer-ref $ Some timer
                    reset! lease-ref $ Some lease
                    reset! timer-ref $ Some timer
                    , &unit
          :examples $ []
          :schema $ quote $ Fn WsClient Number (-> Unit) (:features :js-ffi :state)
        'schedule-client-reconnect! $ %{} 'CodeEntry
          :doc "|Schedules one bounded backoff retry unless one is already pending."
          :code $ quote $ defn schedule-client-reconnect! (client)
            let
                timer-ref $ :reconnect-timer client
              match @timer-ref
                (:some timer) &unit
                (:none)
                  let
                      retry-ref $ :retry-state client
                      state-ref $ :state client
                      retry-state $ assert-type (deref retry-ref) 'cumulo-util.realtime/RetryBackoff
                      step $ assert-type
                        retry-state .next $ checked-random-number
                        , 'cumulo-util.realtime/RetryStep
                      delay-ms $ :delay-ms step
                      timer $ set-timeout!
                        fn () (reset! timer-ref None)
                          let
                              state $ assert-type (deref state-ref) WsClientState
                            when
                              = (WsConnectionPhase :backoff) (:phase state)
                              connect-client! client
                          , &unit
                        , delay-ms
                    reset! retry-ref $ :next step
                    let
                        state $ assert-type (deref state-ref) WsClientState
                      reset! state-ref $ .assoc state :phase $ WsConnectionPhase :backoff
                    reset! timer-ref $ Some timer
                    , &unit
          :examples $ []
          :schema $ quote $ Fn WsClient (-> Unit) (:features :io :js-ffi :state)
        'transition-phase $ %{} 'CodeEntry
          :doc "|Applies a phase transition only for the active generation."
          :code $ quote $ defn transition-phase (state generation phase)
            if (generation-current? state generation)
              Some $ .assoc state :phase phase
              , None
          :examples $ []
          :schema $ quote $ Fn WsClientState Number WsConnectionPhase
            -> $ Option WsClientState
          :tests $ [] $ %{} 'TestEntry (:name |ignores-stale-transition)
            :code $ quote $ let
                state $ WsClientState :generation 2 :phase (WsConnectionPhase :connecting) :socket None
                open-state $ .assoc state :phase $ WsConnectionPhase :open
              match
                transition-phase state 2 $ WsConnectionPhase :open
                (:some next-state)
                  assert "|current generation should transition" $ = open-state next-state
                (:none) (raise "|current generation did not transition")
              match
                transition-phase state 1 $ WsConnectionPhase :open
                (:some _) (raise "|stale generation transitioned")
                (:none) &unit
            :tags $ #{} :unit
        'ws-connect! $ %{} 'CodeEntry
          :doc "|Establishes a WebSocket connection to the specified URL. Accepts options map with :on-open, :on-close, :on-data, :on-error, and :class-mapper callbacks."
          :code $ quote $ defn ws-connect! (ws-url options)
            match (try-decode-map-as ws-url 'String)
              (:ok _) &unit
              (:err _) (raise |required-an-url-for-WebSocket-server)
            match @*global-client
              (:some client) (client .close)
              (:none) &unit
            let
                client $ create-client-with! ws-url options $ fn (url)
                  js-cast (calcit.js/new js/WebSocket url) 'ws-edn.client/BrowserWebSocketHost
              install-browser-lifecycle! client
              assert-type client WsClient
              reset! *global-client $ Some client
              , client
          :examples $ [] $ quote
            ws-connect! |ws://localhost:8080 $ {}
              :on-open $ fn (event) (println |connected)
              :on-close $ fn (event) (println |closed)
              :on-data $ fn (data) (println |received: data)
          :schema $ quote $ Fn String (Map Tag V) (-> WsClient) (:generics V) (:features :io :js-ffi :state)
        'ws-connect-typed! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ws-connect-typed! (url config callbacks)
            match (try-decode-map-as url 'String)
              (:ok _) &unit
              (:err _) (raise |required-an-url-for-WebSocket-server)
            match @*global-client
              (:some client) (client .close)
              (:none) &unit
            let
                client $ create-client-with-typed! url config callbacks $ fn (socket-url)
                  js-cast (calcit.js/new js/WebSocket socket-url) 'ws-edn.client/BrowserWebSocketHost
              install-browser-lifecycle! client
              reset! *global-client $ Some client
              , client
          :examples $ []
          :schema $ quote $ Fn String ClientConfig ClientCallbacks (-> WsClient) (:features :io :js-ffi :state)
        'ws-connected? $ %{} 'CodeEntry
          :doc "|Returns true if WebSocket is currently connected, false otherwise."
          :code $ quote $ defn ws-connected? ()
            match @*global-client
              (:some client) (client .connected?)
              (:none) false
          :examples $ [] $ quote (ws-connected?)
          :schema $ quote $ Fn (-> Bool) (:features :state)
        'ws-send! $ %{} 'CodeEntry
          :doc "|Sends data through the WebSocket connection. Data will be formatted as Cirru EDN before sending."
          :code $ quote $ defn ws-send! (data)
            match @*global-client
              (:some client)
                match (client .send data)
                  (:sent) &unit
                  (:not-open phase) (js/console.warn |WebSocket-not-open phase)
              (:none) (js/console.warn |Missing-WebSocket-client)
            , &unit
          :examples $ [] $ quote
            ws-send! $ {} (:type |ping)
              :timestamp $ unix-time!
          :schema $ quote $ Fn Payload (-> Unit) (:generics Payload) (:features :js-ffi :state)
        'ws-set-on-data! $ %{} 'CodeEntry
          :doc "|Sets the message handler for incoming WebSocket data. Handler receives parsed Cirru EDN data."
          :code $ quote $ defn ws-set-on-data! (on-data)
            match @*global-client
              (:some client)
                let
                    state-handle $ client-state-handle client
                  reset! (:on-data state-handle)
                    Some $ fn (data)
                      fn-type $ Fn EdnValue (-> Unit) (:features :state :io :js-ffi)
                      on-data data
                      , &unit
              (:none) (js/console.warn |Missing-WebSocket-client)
            , &unit
          :examples $ [] $ quote
            ws-set-on-data! $ fn (data) (println "|New message:" data)
          :schema $ quote $ Fn
            Fn EdnValue (-> R) (:features :io :js-ffi :state)
            -> Unit
            :generics R
            :features :io :js-ffi :state
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns ws-edn.client
          :require
            ws-edn.util :refer $ when-let parse-data stringify-data
            cumulo-util.activity :refer $ watch-browser-lifecycle!
            cumulo-util.realtime :refer $ retry-backoff heartbeat-lease
            js-ffi.browser :refer $ set-timeout!
            js-ffi.contract :refer $ expect-object
    'ws-edn.schema $ %{} 'FileEntry
      :defs $ {}
        'Track $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Track (:message String) (:time String)
          :examples $ []
          :schema $ quote StructDef
        'decode-track $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-track (value) (decode-map-as value Track)
          :examples $ []
          :schema $ quote $ Fn Input (-> Track) (:generics Input)
          :tests $ []
            %{} 'TestEntry (:name |decodes-track-map)
              :code $ quote $ assert "|decoded track should retain fields"
                = (Track :message |hello :time |now)
                  decode-track $ {} (:message |hello) (:time |now)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |rejects-missing-time)
              :code $ quote $ is-throws
                decode-track $ {} $ :message |hello
              :tags $ #{} :unit
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns ws-edn.schema
          :require $ calcit.test :refer $ is-throws
    'ws-edn.server $ %{} 'FileEntry
      :defs $ {}
        '*global-connections $ %{} 'CodeEntry
          :doc "|Global Ref that stores active WebSocket connections as a map of session-id to socket."
          :code $ quote $ defref *global-connections ({})
          :examples $ []
          :schema $ quote $ Ref (Map String NodeWebSocketHost)
        '*proxied-data-listener $ %{} 'CodeEntry
          :doc "|Global Ref that stores the data listener callback function. Used internally for message handling."
          :code $ quote $ defref *proxied-data-listener None
          :examples $ []
          :schema $ quote $ Ref
            Option $ Fn String EdnValue $ -> Unit
        'NodeDataHost $ %{} 'CodeEntry
          :doc "|Typed string conversion surface for Node ws message payloads."
          :code $ quote $ deftrait NodeDataHost
            .to-string $ Fn NodeDataHost $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :to-string |toString
          :schema $ quote Trait
        'NodeHttpRequestHost $ %{} 'CodeEntry
          :doc "|Typed request URL surface used by the HTTPS upgrade diagnostic."
          :code $ quote $ deftrait NodeHttpRequestHost
            :url $ JsNullish String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'NodeHttpResponseHost $ %{} 'CodeEntry
          :doc "|Typed response methods used by the minimal HTTPS health response."
          :code $ quote $ deftrait NodeHttpResponseHost
            .write-head $ Fn NodeHttpResponseHost Number $ -> Unit
            .end $ Fn NodeHttpResponseHost String $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :write-head |writeHead
          :schema $ quote Trait
        'NodeHttpServerHost $ %{} 'CodeEntry
          :doc "|Typed HTTPS server event and listen surface used by secure WebSocket setup."
          :code $ quote $ deftrait NodeHttpServerHost
            .on-upgrade $ Fn NodeHttpServerHost String
              Fn ws-edn.server/NodeHttpRequestHost JsObject JsObject $ -> Unit
              -> NodeHttpServerHost
            .on-error $ Fn NodeHttpServerHost String
              Fn JsObject $ -> Unit
              -> NodeHttpServerHost
            .listen $ Fn NodeHttpServerHost Number
              Fn $ -> Unit
              -> NodeHttpServerHost
            .listen-host $ Fn NodeHttpServerHost Number String
              Fn $ -> Unit
              -> NodeHttpServerHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} (:listen-host |listen) (:on-error |on) (:on-upgrade |addListener)
          :schema $ quote Trait
        'NodeWebSocketHost $ %{} 'CodeEntry
          :doc "|Typed Node ws connection surface used by server lifecycle adapters."
          :code $ quote $ deftrait NodeWebSocketHost
            .on-message $ Fn NodeWebSocketHost String
              Fn ws-edn.server/NodeDataHost Bool $ -> Unit
              -> NodeWebSocketHost
            .on-close $ Fn NodeWebSocketHost String
              Fn Number ws-edn.server/NodeDataHost $ -> Unit
              -> NodeWebSocketHost
            .on-error $ Fn NodeWebSocketHost String
              Fn JsObject $ -> Unit
              -> NodeWebSocketHost
            .send $ Fn NodeWebSocketHost String $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} (:on-close |on) (:on-error |on) (:on-message |on)
          :schema $ quote Trait
        'NodeWebSocketServerHost $ %{} 'CodeEntry (:doc "|Typed Node ws server event surface.")
          :code $ quote $ deftrait NodeWebSocketServerHost
            .on-connection $ Fn NodeWebSocketServerHost String
              Fn ws-edn.server/NodeWebSocketHost NodeHttpRequestHost $ -> Unit
              -> NodeWebSocketServerHost
            .on-listening $ Fn NodeWebSocketServerHost String
              Fn $ -> Unit
              -> NodeWebSocketServerHost
            .on-error $ Fn NodeWebSocketServerHost String
              Fn JsObject $ -> Unit
              -> NodeWebSocketServerHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} (:on-connection |on) (:on-error |on) (:on-listening |on)
          :schema $ quote Trait
        'ServerCallbacks $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct ServerCallbacks
            :on-listening $ Option $ Fn (-> Unit) (:features :io :js-ffi :state)
            :on-open $ Option $ Fn String ws-edn.server/NodeWebSocketHost (-> Unit) (:features :io :js-ffi :state)
            :on-close $ Option $ Fn String Number (-> Unit) (:features :io :js-ffi :state)
            :on-error $ Option $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
            :on-data $ Option $ Fn String EdnValue (-> Unit) (:features :io :js-ffi :state)
          :examples $ []
          :schema $ quote StructDef
        'ServerConfig $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct ServerConfig
            :host $ Option String
            :cert $ Option String
            :key $ Option String
            :class-mapper $ Map Tag Any
          :examples $ []
          :schema $ quote StructDef
        'log-request-url! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn log-request-url! (request)
            js/console.log $ .-url request
            , &unit
          :examples $ []
          :schema $ quote $ Fn NodeHttpRequestHost (-> Unit) (:features :js-ffi)
        'log-server-error! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn log-server-error! (error) (js/console.error error) &unit
          :examples $ []
          :schema $ quote $ Fn E (-> Unit) (:generics E) (:features :js-ffi)
        'maintain-host-socket! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn maintain-host-socket! (raw-socket options) (maintain-socket! raw-socket options)
          :examples $ []
          :schema $ quote $ Fn NodeWebSocketHost (Map Tag V) (-> Unit) (:generics V) (:features :io :js-ffi :state)
        'maintain-socket! $ %{} 'CodeEntry
          :doc "|Registers and maintains a WebSocket connection. Sets up event handlers for message, close, and error events. Accepts options map with :on-open, :on-close, :on-data, :on-error, and :class-mapper callbacks."
          :code $ quote $ defn maintain-socket! (socket options)
            maintain-socket-typed! socket options $ server-callbacks-from-options options
          :examples $ []
          :schema $ quote $ Fn NodeWebSocketHost (Map Tag V) (-> Unit) (:generics V) (:features :io :js-ffi :state)
        'maintain-socket-typed! $ %{} 'CodeEntry
          :doc "|Registers socket handlers using checked ServerCallbacks; options retains the legacy class mapper."
          :code $ quote $ defn maintain-socket-typed! (socket options callbacks)
            let
                sid $ new-session-id!
                on-close $ :on-close callbacks
                on-error $ :on-error callbacks
              swap! *global-connections
                fn (connections key value) (.assoc connections key value)
                , sid socket
              match (:on-open callbacks)
                (:some callback) (callback sid socket)
                (:none) &unit
              match (:on-data callbacks)
                (:some callback)
                  reset! *proxied-data-listener $ Some $ fn (session-id data)
                    fn-type $ Fn String EdnValue $ -> Unit
                    callback session-id data
                    , &unit
                (:none) (reset! *proxied-data-listener None)
              .on-message socket |message $ fn (raw-data binary?)
                match @*proxied-data-listener
                  (:some callback)
                    match
                      edn:parse $ node-data-string raw-data
                      (:ok data) (callback sid data)
                      (:err _) &unit
                  (:none) &unit
                , &unit
              .on-close socket |close $ fn (code reason)
                swap! *global-connections
                  fn (connections key) (.dissoc connections key)
                  , sid
                match on-close
                  (:some callback) (callback sid code)
                  (:none) &unit
                , &unit
              .on-error socket |error $ fn (error)
                swap! *global-connections
                  fn (connections key) (.dissoc connections key)
                  , sid
                match on-error
                  (:some callback) (callback error)
                  (:none) &unit
                , &unit
              , &unit
          :examples $ []
          :schema $ quote $ Fn NodeWebSocketHost (Map Tag V) ServerCallbacks (-> Unit) (:generics V) (:features :io :js-ffi :state)
        'new-session-id! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn new-session-id! ()
            let
                gen-id $ js-cast nanoid $ Fn (-> String) (:features :js-ffi)
              gen-id
          :examples $ []
          :schema $ quote $ Fn (-> String) (:features :js-ffi)
        'node-data-string $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn node-data-string (data)
            match
              try-decode-map-as (.to-string data) 'String
              (:ok text) text
              (:err _) (raise |Expected-String-WebSocket-data)
          :examples $ []
          :schema $ quote $ Fn NodeDataHost (-> String) (:features :js-ffi)
        'server-callbacks-from-options $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn server-callbacks-from-options (options)
            ServerCallbacks :on-listening
              match (server-option-callback options :on-listening)
                (:some callback)
                  let
                      typed-cb $ js-cast callback $ Fn (-> Unit) (:features :io :js-ffi :state)
                    Some $ fn ()
                      fn-type $ Fn (-> Unit) (:features :io :js-ffi :state)
                      typed-cb
                      , &unit
                (:none) None
              , :on-open
                match (server-option-callback options :on-open)
                  (:some callback)
                    let
                        typed-cb $ js-cast callback $ Fn String ws-edn.server/NodeWebSocketHost (-> Unit) (:features :io :js-ffi :state)
                      Some $ fn (sid socket)
                        fn-type $ Fn String NodeWebSocketHost (-> Unit) (:features :io :js-ffi :state)
                        typed-cb sid socket
                        , &unit
                  (:none) None
                , :on-close
                  match (server-option-callback options :on-close)
                    (:some callback)
                      let
                          typed-cb $ js-cast callback $ Fn String Number (-> Unit) (:features :io :js-ffi :state)
                        Some $ fn (sid code)
                          fn-type $ Fn String Number (-> Unit) (:features :io :js-ffi :state)
                          typed-cb sid code
                          , &unit
                    (:none) None
                  , :on-error
                    match (server-option-callback options :on-error)
                      (:some callback)
                        let
                            typed-cb $ js-cast callback $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
                          Some $ fn (error)
                            fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
                            typed-cb error
                            , &unit
                      (:none) None
                    , :on-data $ match (server-option-callback options :on-data)
                      (:some callback)
                        let
                            typed-cb $ js-cast callback $ Fn String JsValue (-> Unit) (:features :io :js-ffi :state)
                          Some $ fn (sid data)
                            fn-type $ Fn String EdnValue (-> Unit) (:features :io :js-ffi :state)
                            typed-cb sid $ js-value:from data
                            , &unit
                      (:none) None
          :examples $ []
          :schema $ quote $ Fn (Map Tag V) (-> ServerCallbacks) (:generics V) (:features :js-ffi)
        'server-option-callback $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn server-option-callback (options key)
            match (get options key)
              (:some value)
                if (fn? value) (Some value) None
              (:none) None
          :examples $ []
          :schema $ quote $ Fn (Map Tag V) Tag
            -> $ Option AnyFn
            :generics V
            :features :js-ffi
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |accepts-function-option)
              :code $ quote $ let
                  callback $ fn (value) value
                  options $ {} $ :on-data callback
                assert= true $ match (server-option-callback options :on-data)
                  (:some found) (identical? found callback)
                  (:none) false
              :tags $ #{} :server :unit
            %{} 'TestEntry (:name |rejects-non-function-options)
              :code $ quote $ do
                assert= true $ .none? $ server-option-callback
                  {} $ :on-data 42
                  , :on-data
                assert= true $ .none? $ server-option-callback
                  {} $ :on-data :callable-tag
                  , :on-data
                assert= true $ .none? $ server-option-callback ({}) :on-data
              :tags $ #{} :server :unit
        'server-option-string $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn server-option-string (options key)
            match (get options key)
              (:some value)
                match (try-decode-map-as value 'String)
                  (:ok text) (Some text)
                  (:err _) None
              (:none) None
          :examples $ []
          :schema $ quote $ Fn (Map Tag V) Tag
            -> $ Option String
            :generics V
            :features :js-ffi
          :tests $ []
            %{} 'TestEntry (:name |preserves-empty-and-unicode-string-options)
              :code $ quote $ do
                assert= (Some |)
                  server-option-string
                    {} $ :cert |
                    , :cert
                assert= (Some "|证书🌱.pem")
                  server-option-string
                    {} $ :cert "|证书🌱.pem"
                    , :cert
              :tags $ #{} :server :unit
            %{} 'TestEntry (:name |missing-and-non-string-options-stay-none)
              :code $ quote $ do
                assert= None $ server-option-string ({}) :cert
                assert= None $ server-option-string
                  {} $ :cert None
                  , :cert
                assert= None $ server-option-string
                  {} $ :cert 42
                  , :cert
                assert= None $ server-option-string
                  {} $ :cert false
                  , :cert
                assert= None $ server-option-string
                  {} $ :cert $ fn () 1
                  , :cert
              :tags $ #{} :server :unit
        'server-typed-options $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn server-typed-options (config callbacks)
            let
                initial $ assert-type ({}) (Map Tag String)
                host-options $ match (:host config)
                  (:some v) (.assoc initial :host v)
                  (:none) initial
                cert-options $ match (:cert config)
                  (:some v) (.assoc host-options :cert v)
                  (:none) host-options
              match (:key config)
                (:some v) (.assoc cert-options :key v)
                (:none) cert-options
          :examples $ []
          :schema $ quote $ Fn ServerConfig ServerCallbacks
            -> $ Map Tag String
        'write-health-response! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn write-health-response! (response) (.write-head response 200) (.end response "|WSS Server") &unit
          :examples $ []
          :schema $ quote $ Fn NodeHttpResponseHost (-> Unit) (:features :js-ffi)
        'wss-each! $ %{} 'CodeEntry
          :doc "|Iterates over all active WebSocket connections. Handler function receives session-id and socket as arguments."
          :code $ quote $ defn wss-each! (handler)
            let
                connections $ assert-type @*global-connections $ Map String NodeWebSocketHost
              &doseq
                sid $ .keys connections
                match
                  get connections $ assert-type sid String
                  (:some socket) (handler sid socket)
                  (:none) &unit
              , &unit
          :examples $ [] $ quote
            wss-each! $ fn (sid socket) (println |Session: sid)
          :schema $ quote $ Fn
            Fn String NodeWebSocketHost $ -> Unit
            -> Unit
            :features :state
        'wss-send! $ %{} 'CodeEntry
          :doc "|Sends data to a specific WebSocket connection identified by session-id. Data will be formatted as Cirru EDN before sending."
          :code $ quote $ defn wss-send! (sid data)
            let
                socket $ get @*global-connections sid
              match socket
                (:some socket)
                  .!send socket $ format-cirru-edn data
                (:none) (js/console.warn "|socket not found for" sid)
              , &unit
          :examples $ [] $ quote
            wss-send! |session-123 $ {} (:type |notification) (:message "|Hello client")
          :schema $ quote $ Fn String Payload (-> Unit) (:generics Payload) (:features :js-ffi :state)
        'wss-serve! $ %{} 'CodeEntry
          :doc "|Starts a WebSocket server on the specified port. Optional :host String selects the bind address for WS and TLS; omission preserves the Node default. Other options: :cert, :key, :on-listening, :on-open, :on-close, :on-data, :on-error, :class-mapper."
          :code $ quote $ defn wss-serve! (port options)
            wss-serve-with-callbacks! port options $ server-callbacks-from-options options
          :examples $ [] $ quote
            wss-serve! 8080 $ {}
              :on-listening $ fn () $ println "|Server listening on 8080"
              :on-data $ fn (sid data) (println "|Received from" sid : data)
          :schema $ quote $ Fn Number (Map Tag V) (-> NodeWebSocketServerHost) (:generics V) (:features :io :js-ffi :state)
        'wss-serve-typed! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn wss-serve-typed! (port options callbacks)
            let
                initial $ assert-type ({}) (Map Tag String)
                host-options $ match (:host options)
                  (:some v) (.assoc initial :host v)
                  (:none) initial
                cert-options $ match (:cert options)
                  (:some v) (.assoc host-options :cert v)
                  (:none) host-options
                config-map $ match (:key options)
                  (:some v) (.assoc cert-options :key v)
                  (:none) cert-options
              wss-serve-with-callbacks! port config-map callbacks
          :examples $ []
          :schema $ quote $ Fn Number ServerConfig ServerCallbacks (-> NodeWebSocketServerHost) (:features :io :js-ffi :state)
        'wss-serve-with-callbacks! $ %{} 'CodeEntry
          :doc "|Starts a WebSocket server with checked ServerCallbacks and the existing host and TLS options."
          :code $ quote $ defn wss-serve-with-callbacks! (port options callbacks)
            let
                cert-path $ server-option-string options :cert
                key-path $ server-option-string options :key
                host $ server-option-string options :host
                on-listening $ :on-listening callbacks
                on-error $ :on-error callbacks
              when
                and (contains? options :host) (.none? host)
                raise "|ws-edn :host must be a String"
              assert "|SSL requires both :cert and :key options" $ = (.some? cert-path) (.some? key-path)
              let
                  wss $ match cert-path
                    (:some cert-file)
                      match key-path
                        (:some key-file)
                          let
                              ssl-options $ calcit.js/&js-object :key (fs/readFileSync key-file) :cert $ fs/readFileSync cert-file
                              raw-server $ https/createServer ssl-options $ fn (req res)
                                fn-type $ Fn JsObject JsObject (-> Unit) (:features :js-ffi)
                                write-health-response! $ js-cast res 'NodeHttpResponseHost
                                , &unit
                              server $ js-cast raw-server 'NodeHttpServerHost
                            .on-upgrade server |upgrade $ fn (req res head) (log-request-url! req)
                            .on-error server |error $ fn (error) (log-server-error! error)
                            match host
                              (:some hostname)
                                .listen-host server port hostname $ fn () $ println "|server at" port
                              (:none)
                                .listen server port $ fn () $ println "|server at" port
                            js-cast
                              calcit.js/new WebSocketServer $ calcit.js/&js-object :server server :path |/
                              , 'NodeWebSocketServerHost
                        (:none) (raise "|missing SSL key")
                    (:none)
                      js-cast
                        calcit.js/new WebSocketServer $ match host
                          (:some hostname) (calcit.js/&js-object :port port :host hostname)
                          (:none) (calcit.js/&js-object :port port)
                        , 'NodeWebSocketServerHost
                .on-connection wss |connection $ fn (socket req) (maintain-socket-typed! socket options callbacks) &unit
                .on-listening wss |listening $ fn ()
                  match on-listening
                    (:some callback) (callback)
                    (:none) &unit
                  , &unit
                .on-error wss |error $ fn (error)
                  match on-error
                    (:some callback) (callback error)
                    (:none) (log-server-error! error)
                  , &unit
                , wss
          :examples $ []
          :schema $ quote $ Fn Number (Map Tag V) ServerCallbacks (-> NodeWebSocketServerHost) (:generics V) (:features :io :js-ffi :state)
        'wss-set-on-data! $ %{} 'CodeEntry
          :doc "|Sets the global listener for a String session ID and parsed Cirru EDN payload. The callback return value is ignored."
          :code $ quote $ defn wss-set-on-data! (on-data)
            reset! *proxied-data-listener $ Some $ fn (session-id data)
              fn-type $ Fn String EdnValue $ -> Unit
              on-data session-id data
              , &unit
            , &unit
          :examples $ [] $ quote
            wss-set-on-data! $ fn (sid data) (println "|New message from" sid : data)
          :schema $ quote $ Fn
            Fn String EdnValue $ -> R
            -> Unit
            :generics R
            :features :state
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns ws-edn.server
          :require
            |ws :refer $ WebSocketServer
            ws-edn.util :refer $ when-let parse-data
            |nanoid :refer $ nanoid
            |https :as https
            |fs :as fs
    'ws-edn.util $ %{} 'FileEntry
      :defs $ {}
        'DateHost $ %{} 'CodeEntry
          :doc "|Typed JavaScript Date formatting surface shared by generated page and server payloads."
          :code $ quote $ deftrait DateHost
            .to-iso-string $ Fn DateHost $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
            :names $ {} $ :to-iso-string |toISOString
          :schema $ quote Trait
        'current-iso-time! $ %{} 'CodeEntry
          :doc "|Returns the current JavaScript time as an ISO string through the typed Date adapter."
          :code $ quote $ defn current-iso-time! ()
            let
                date $ js-cast (calcit.js/new js/Date) 'DateHost
              match
                try-decode-map-as (.to-iso-string date) 'String
                (:ok text) text
                (:err _) (raise |Expected-String-ISO-time)
          :examples $ []
          :schema $ quote $ Fn (-> String) (:features :js-ffi)
        'when-let $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro when-let (pair & body)
            assert "|expected 2 tokens" $ = 2 $ .len pair
            quasiquote $ &let ~pair $ when
              non-nil? $ ~ $ .unwrap (first pair)
              , ~@body
          :examples $ []
          :schema $ quote $ Macro SyntaxList (& Syntax)
            -> $ Expr Dynamic
          :tests $ [] $ %{} 'TestEntry (:name |legacy-nil-binding-keeps-symbol)
            :code $ quote $ do
              ws-edn.util/when-let (x 1) (assert= 1 x)
              ws-edn.util/when-let (x false) (assert= false x)
              , &unit
            :tags $ #{} :legacy-when-let :unit
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns ws-edn.util
