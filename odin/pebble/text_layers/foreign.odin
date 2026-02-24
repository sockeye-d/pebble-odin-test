package layers

import "../graphics"

@(link_prefix = "text_layer_")
@(default_calling_convention = "c")
foreign _ {
	@(private)
	@(require_results, link_name = "text_layer_create")
	create_basic :: proc(frame: graphics.Rect) -> TextLayer ---
	@(link_name = "text_layer_destroy")
	destroy :: proc(text_layer: TextLayer) ---
	set_text :: proc(text_layer: TextLayer, text: cstring) ---
	@(require_results)
	get_text :: proc(text_layer: TextLayer) -> cstring ---
	set_background_color :: proc(text_layer: TextLayer, color: graphics.Color) ---
	set_text_color :: proc(text_layer: TextLayer, color: graphics.Color) ---
	set_overflow_mode :: proc(text_layer: TextLayer, mode: graphics.TextOverflowMode) ---
	set_font :: proc(text_layer: TextLayer, font: graphics.Font) ---
	set_text_alignment :: proc(text_layer: TextLayer, alignment: graphics.TextAlignment) ---
	enable_screen_text_flow_and_paging :: proc(text_layer: TextLayer, inset: u8) ---
	restore_default_text_flow_and_paging :: proc(text_layer: TextLayer) ---
	get_content_size :: proc(text_layer: TextLayer) -> graphics.Size ---
	set_size :: proc(text_layer: TextLayer, max_size: graphics.Size) ---
	@(require_results)
	get_layer :: proc(text_layer: TextLayer) -> graphics.Layer ---
}
