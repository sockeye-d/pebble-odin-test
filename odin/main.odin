package main

import "base:runtime"
import "core:reflect"
import "pebble"
import "pebble/colors"
import "pebble/graphics"
import "pebble/text_layers"
import "pebble/windows"

@(private)
main_window: windows.Window = nil
@(private)
text_layer: text_layers.TextLayer = nil

foreign _ {
	app_log_int :: proc "c" (num: u32) ---
	rand :: proc "c" () -> int ---
}

@(require_results)
type_info_base :: proc "contextless" (info: ^runtime.Type_Info) -> ^runtime.Type_Info {
	app_log_int(100)
	base := info
	app_log_int(101)
	loop: for {
		app_log_int(102)
		_ = base.variant
		app_log_int(110)
		#partial switch i in base.variant {
		case runtime.Type_Info_Named:
			app_log_int(103)
			base = i.base
		case:
			app_log_int(104)
			break loop
		}
	}
	app_log_int(105)
	return base
}

enum_name_from_value :: proc(value: $Enum_Type) -> (name: string, ok: bool) {
	app_log_int(10)
	ti := type_info_of(Enum_Type)
	app_log_int(11)
	e2 := ti.variant.(runtime.Type_Info_Bit_Set)
	app_log_int(31)
	e := ti.variant.(runtime.Type_Info_Enum) or_return
	app_log_int(12)
	if len(e.values) == 0 {
		app_log_int(13)
		return
	}
	app_log_int(14)
	ev := reflect.Type_Info_Enum_Value(value)
	app_log_int(15)
	for val, idx in e.values {
		app_log_int(16)
		if val == ev {
			app_log_int(17)
			return e.names[idx], true
		}
	}
	app_log_int(18)
	return
}

@(private)
Button_Names :: [windows.Button_Id]string {
	.BACK   = "back",
	.UP     = "up",
	.SELECT = "select",
	.DOWN   = "down",
}

@(private)
button_names := Button_Names

@(private)
text_buf: [256]byte

@(private)
click_handler :: proc "c" (recognizer: windows.Click_Recognizer_Ref, _: rawptr) {
	context = runtime.default_context()
	button := windows.click_recognizer_get_button_id(recognizer)
	// app_log_int(cast(u32)button)
	// button_str := enum_name_from_value(button) or_else "no name"
	button_str := button_names[button]
	// pebble.app_log(button_str if ok else "not okay")
	copy(text_buf[:], button_str)
	text_buf[len(button_str)] = 0
	text_layers.set_text(text_layer, cstring(raw_data(text_buf[:])))
}

@(private)
click_config_provider :: proc "c" (_: rawptr) {
	windows.single_click_subscribe(.DOWN, click_handler)
	windows.single_click_subscribe(.SELECT, click_handler)
	windows.single_click_subscribe(.UP, click_handler)
	windows.single_click_subscribe(.BACK, click_handler)
}

@(private)
window_load :: proc "c" (window: windows.Window) {
	window_layer := windows.get_root_layer(window)
	text_layer = text_layers.create(
		frame = {{0, 72}, {144, 20}},
		text = "Press a button",
		text_alignment = .Center,
	)
	graphics.layer_add_child(window_layer, text_layers.get_layer(text_layer))
}

@(private)
window_unload :: proc "c" (window: windows.Window) {
}

some_union :: union {
	int,
	string,
}

@(export)
app_main :: proc "c" () {
	union_value: some_union
	if rand() % 2 == 0 {
		union_value = 5
	} else {
		union_value = "aaaaaa"
	}

	#partial switch i in union_value {
	case int:
		pebble.app_log("Was int")
	case string:
		pebble.app_log("Was string")
	}

	main_window = windows.create()
	windows.set_click_config_provider(main_window, click_config_provider)
	windows.set_window_handlers(
		main_window,
		windows.handlers(load = window_load, unload = window_unload),
	)
	app_log_int(cast(u32)windows.Button_Id.SELECT)
	windows.stack_push(main_window, animated = true)

	pebble.app_event_loop()
	windows.destroy(main_window)
}
