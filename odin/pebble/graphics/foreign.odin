package graphics

@(link_prefix = "graphics_context")
@(default_calling_convention = "c")
foreign _ {
	set_stroke_color :: proc(ctx: Context, color: Color) ---
}

@(link_prefix = "graphics_")
@(default_calling_convention = "c")
foreign _ {
	draw_pixel :: proc(ctx: Context, point: Point) ---
	draw_line :: proc(ctx: Context, p0: Point, p1: Point) ---
	draw_rect :: proc(ctx: Context, rect: Rect) ---
	fill_rect :: proc(ctx: Context, rect: Rect, corner_radius: u16 = 0, corner_mask: Corner_Mask = {}) ---
	draw_circle :: proc(ctx: Context, point: Point, radius: u16) ---
	fill_circle :: proc(ctx: Context, point: Point, radius: u16) ---
	draw_round_rect :: proc(ctx: Context, rect: Rect, radius: u16) ---
}

@(link_prefix = "g")
@(default_calling_convention = "c")
foreign _ {
	@(require_results)
	color_legible_over :: proc(background_color: Color) -> Color ---
}

@(default_calling_convention = "c")
foreign _ {
	layer_add_child :: proc(parent: Layer, child: Layer) ---
	layer_remove_child_layers :: proc(parent: Layer) ---
	layer_insert_below_sibling :: proc(layer_to_insert: Layer, below_sibling_layer: Layer) ---
	layer_insert_above_sibling :: proc(layer_to_insert: Layer, above_sibling_layer: Layer) ---

	layer_set_hidden :: proc(layer: Layer, hidden: bool = true) ---
	@(require_results)
	layer_get_hidden :: proc(layer: Layer) -> bool ---

	layer_set_clips :: proc(layer: Layer, clips: bool = true) ---
	@(require_results)
	layer_get_clips :: proc(layer: Layer) -> bool ---

	@(require_results)
	layer_get_data :: proc(layer: Layer) -> rawptr ---
}
