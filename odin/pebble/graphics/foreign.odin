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
