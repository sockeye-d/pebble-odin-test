package main

import "pebble"
import "pebble/colors"
import "pebble/graphics"
import "pebble/windows"

@(private)
main_window: windows.Window = nil
@(private)
text_layer: graphics.TextLayer = nil

window_load :: proc "c" (window: windows.Window) {
	window_layer := windows.get_root_layer(window)
	text_layer := graphics.text_layer_create({{0, 72}, {144, 20}})
	graphics.text_layer_set_text(text_layer, "Press a button")
	graphics.text_layer_set_text_alignment(text_layer, .Center)
}

@(export)
app_main :: proc "c" () {
	main_window = windows.create()
	windows.stack_push(main_window, animated = true)
	windows.set_background_color(main_window, colors.ArmyGreen)
	pebble.app_event_loop()
	rect := graphics.Rect{5, 10}
	rect = graphics.rect_crop(rect, horizontal = 5)
	windows.destroy(main_window)
}
