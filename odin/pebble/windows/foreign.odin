package windows

import "../graphics"

@(link_prefix = "window_")
@(default_calling_convention = "c")
foreign _ {
	// Creates a new Window on the heap and initalizes it with the default values.
	//
	// * Background color : `GColorWhite`
	// * Root layer's `update_proc` : function that fills the window's background using `background_color`.
	// * `click_config_provider` : `nil`
	// * `window_handlers` : all `nil`
	// @return A pointer to the window. `nil` if the window could not be created
	@(require_results)
	create :: proc() -> Window ---
	// Destroys a Window previously created by window_create.
	destroy :: proc(window: Window) ---
	// Sets the click configuration provider callback function on the window.
	// This will automatically setup the input handlers of the window as well to use
	// the click recognizer subsystem.
	set_click_config_provider :: proc(window: Window, provider: Click_Config_Provider) ---
	// Sets the click configuration provider callback function on the window.
	// This will automatically setup the input handlers of the window as well to use
	// the click recognizer subsystem.
	set_click_config_provider_with_context :: proc(window: Window, provider: Click_Config_Provider, ctx: rawptr = nil) ---
	// Gets the current click configuration provider of the window.
	@(require_results)
	get_click_config_provider :: proc(window: Window) -> Click_Config_Provider ---
	// Gets the current click configuration provider context of the window.
	@(require_results)
	get_click_config_context :: proc(window: Window) -> rawptr ---
	// Sets the window handlers of the window.
	// These handlers get called e.g. when the user enters or leaves the window.
	set_window_handlers :: proc(window: Window, handlers: Window_Handlers) ---
	// Gets the root Layer of the window.
	// The root layer is the layer at the bottom of the layer hierarchy for this window.
	// It is the window's "canvas" if you will. By default, the root layer only draws
	// a solid fill with the window's background color.
	@(require_results)
	get_root_layer :: proc(window: Window) -> graphics.Layer ---
	// Sets the background color of the window, which is drawn automatically by the
	// root layer of the window.
	set_background_color :: proc(window: Window, background_color: graphics.Color) ---
	// Gets whether the window has been loaded.
	// If a window is loaded, its `.load` handler has been called (and the `.unload` handler
	// has not been called since).
	is_loaded :: proc(window: Window) -> bool ---
	// Sets a pointer to developer-supplied data that the window uses, to
	// provide a means to access the data at later times in one of the window event handlers.
	set_user_data :: proc(window: Window, data: rawptr) ---
	// Gets the pointer to developer-supplied data that was previously
	// set using window.get_user_data().
	get_user_data :: proc(window: Window) -> rawptr ---
	// Subscribe to single click events.
	//
	// Must be called from the \ref ClickConfigProvider.
	// \ref window_single_click_subscribe() and \ref window_single_repeating_click_subscribe() conflict, and cannot both be used on the same button.
	// When there is a multi_click and/or long_click setup, there will be a delay before the single click
	// handler will get fired. On the other hand, when there is no multi_click nor long_click setup, the single click handler will fire directly on button down.
	single_click_subscribe :: proc(button_id: Button_Id, handler: Click_Handler) ---
	// Subscribe to single click event, with a repeat interval. A single click is detected every time "repeat_interval_ms" has been reached.
	//
	// Must be called from the \ref ClickConfigProvider.
	// \ref window_single_click_subscribe() and \ref window_single_repeating_click_subscribe() conflict, and cannot both be used on the same button.
	// The back button cannot be overridden with a repeating click.
	// A value of 0ms means "no repeat timer". The minimum is 30ms, and values below will be disregarded.
	// If there is a long-click handler subscribed on this button, `repeat_interval_ms` will not be used.
	single_repeating_click_subscribe :: proc(button_id: Button_Id, repeat_interval_ms: u16, handler: Click_Handler) ---
	// Subscribe to multi click events.
	//
	// Must be called from the \ref ClickConfigProvider.
	// @param button_id The button events to subscribe to.
	// @param min_clicks Minimum number of clicks before handler is fired. Defaults to 2.
	// @param max_clicks Maximum number of clicks after which the click counter is reset. A value of 0 means use "min" also as "max".
	// @param timeout The delay after which a sequence of clicks is considered finished, and the click counter is reset. A value of 0 means to use the system default 300ms.
	// @param last_click_only Defaults to false. When true, only the handler for the last multi-click is called.
	// @param handler The \ref ClickHandler to fire on this event. Fired for multi-clicks, as "filtered" by the `last_click_only`, `min`, and `max` parameters.
	multi_click_subscribe :: proc(button_id: Button_Id, min_clicks: u8, max_clicks: u8, timeout: u16, last_click_only: bool, handler: Click_Handler) ---
	// Subscribe to long click events.
	//
	// Must be called from the \ref ClickConfigProvider.
	// The back button cannot be overridden with a long click.
	// @param button_id The button events to subscribe to.
	// @param delay_ms Milliseconds after which "handler" is fired. A value of 0 means to use the system default 500ms.
	// @param down_handler The \ref ClickHandler to fire as soon as the button has been held for `delay_ms`. This may be nil to have no down handler.
	// @param up_handler The \ref ClickHandler to fire on the release of a long click. This may be nil to have no up handler.
	long_click_subscribe :: proc(button_id: Button_Id, delay_ms: u16, down_handler: Click_Handler, up_handler: Click_Handler) ---
	// Subscribe to raw click events.
	//
	// Must be called from within the \ref ClickConfigProvider.
	// The back button cannot be overridden with a raw click.
	// @param button_id The button events to subscribe to.
	// @param down_handler The \ref ClickHandler to fire as soon as the button has been pressed. This may be nil to have no down handler.
	// @param up_handler The \ref ClickHandler to fire on the release of the button. This may be nil to have no up handler.
	// @param context If this context is not nil, it will override the general context.
	raw_click_subscribe :: proc(button_id: Button_Id, down_handler: Click_Handler, up_handler: Click_Handler, ctx: rawptr = nil) ---
	// Set the context that will be passed to handlers for the given button's events. By default the context passed to handlers
	// is equal to the \ref ClickConfigProvider context (defaults to the window).
	//
	// Must be called from within the \ref ClickConfigProvider.
	// @param button_id The button to set the context for.
	// @param context Set the context that will be passed to handlers for the given button's events.
	set_click_context :: proc(button_id: Button_Id, ctx: rawptr = nil) ---
}

@(link_prefix = "window_")
@(default_calling_convention = "c")
foreign _ {
	// Pushes the given window on the window navigation stack,
	// on top of the current topmost window of the app.
	// If `animated` is true, a sliding animation will be played.
	stack_push :: proc(window: Window, animated: bool) ---
	// Pops the topmost window on the navigation stack
	// If `animated` is true, a sliding animation will be played.
	// Returns the window that is popped, or nil if there are no windows to pop.
	@(require_results)
	stack_pop :: proc(animated: bool) -> Window ---
	// Pops all windows.
	// If `animated` is true, a sliding animation will be played.
	stack_pop_all :: proc(animated: bool) ---
	// Removes a given window from the window stack
	// that belongs to the app task.
	// If there are no windows for the app left on the stack, the app
	// will be killed by the system, shortly. To avoid this, make sure
	// to push another window shortly after or before removing the last window.
	//
	// If `window` is nil or not on the stack, nothing happens.
	// If `animated` is true, a sliding animation will be played, but only if
	// the window is visible (on the top of the stack).
	stack_remove :: proc(window: Window, animated: bool) ---
	// Gets the topmost window on the stack that belongs to the app, or nil.
	stack_get_top_window :: proc() -> Window ---
	// Checks if the window is on the window stack
	// @param window The window to look for on the window stack
	// @return true if the window is currently on the window stack.
	stack_contains_window :: proc(window: Window) -> bool ---

	@(require_results)
	layer_get_window :: proc(layer: graphics.Layer) -> Window ---
}

foreign _ {
	// Gets the click count.
	// You can use this inside a click handler implementation to get the click count for multi_click
	// and (repeated) click events.
	//
	// @param recognizer The click recognizer for which to get the click count
	//
	// @return The number of consecutive clicks, and for auto-repeating the number of repetitions.
	@(require_results)
	click_number_of_clicks_counted :: proc(recognizer: Click_Recognizer_Ref) -> u8 ---

	// Gets the button identifier.
	// You can use this inside a click handler implementation to get the button id for the click event.
	//
	// @param recognizer The click recognizer for which to get the button id that caused the click event
	//
	// @return the ButtonId of the click recognizer
	@(require_results)
	click_recognizer_get_button_id :: proc(recognizer: Click_Recognizer_Ref) -> Button_Id ---

	// Is this a repeating click.
	// You can use this inside a click handler implementation to find out whether this is a repeating click or not.
	//
	// @param recognizer The click recognizer for which to find out whether this is a repeating click.
	//
	// @return true if this is a repeating click.
	@(require_results)
	click_recognizer_is_repeating :: proc(recognizer: Click_Recognizer_Ref) -> bool ---
}
