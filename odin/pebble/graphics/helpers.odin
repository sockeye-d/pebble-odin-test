package graphics

color_equal :: #force_inline proc "c" (a: Color, b: Color) -> bool {
	return (a.a == 0 && b.a == 0) || a.rgb == b.rgb
}

// Converts a rectangle such that its width and height are both positive while still occupying the same area.
rect_standardize :: #force_inline proc "c" (rect: Rect) -> Rect {
	using rect
	return Rect {
		Point{origin.x if size.x > 0 else origin.x + size.x, size.x if size.x > 0 else -size.x},
		Size{abs(size.x), abs(size.y)},
	}
}

rect_clip :: proc "c" (rect: Rect, clipper: Rect) -> Rect {
	overflow: i16 = ---
	rect := rect
	clipper := clipper
	if (rect.origin.x < clipper.origin.x) {
		overflow = clipper.origin.x - rect.origin.x
		if (overflow > rect.size.x) {
			rect.size.x = 0
		} else {
			rect.size.x -= overflow
		}
		rect.origin.x = clipper.origin.x
	} else if (rect.origin.x > clipper.origin.x + clipper.size.x) {
		rect.origin.x = clipper.origin.x + clipper.size.x
		rect.size.x = 0
	}
	overflow = rect.origin.x + rect.size.x - (clipper.origin.x + clipper.size.x)
	if (overflow > 0) {
		rect.size.x -= overflow
	}
	if (rect.origin.y < clipper.origin.y) {
		overflow = clipper.origin.y - rect.origin.y
		if (overflow > rect.size.y) {
			rect.size.y = 0
		} else {
			rect.size.y -= overflow
		}
		rect.origin.y = clipper.origin.y
	} else if (rect.origin.y > clipper.origin.y + clipper.size.y) {
		rect.origin.y = clipper.origin.y + clipper.size.y
		rect.size.y = 0
	}
	overflow = rect.origin.y + rect.size.y - (clipper.origin.y + clipper.size.y)
	if (overflow > 0) {
		rect.size.y -= overflow
	}
	return rect
}

rect_contains_point :: #force_inline proc "c" (rect: Rect, point: Point) -> bool {
	return(
		point.x > rect.origin.x &&
		point.x < rect.origin.x + rect.size.x &&
		point.y > rect.origin.y &&
		point.y < rect.origin.y + rect.size.y \
	)
}

rect_center :: #force_inline proc "c" (rect: Rect) -> Point {
	return rect.origin + rect.size / 2
}

rect_crop_all :: #force_inline proc "c" (rect: Rect, amount: i16) -> Rect {
	return rect_crop_individual(rect, amount, amount, amount, amount)
}

rect_crop_hv :: #force_inline proc "c" (
	rect: Rect,
	horizontal: i16 = 0,
	vertical: i16 = 0,
) -> Rect {
	return rect_crop_individual(rect, horizontal, vertical, horizontal, vertical)
}

rect_crop_individual :: #force_inline proc "c" (
	rect: Rect,
	l: i16,
	t: i16,
	r: i16,
	b: i16,
) -> Rect {
	return Rect {
		Point{rect.origin.x + l, rect.origin.y + t},
		Point{rect.size.x - l - r, rect.size.y - t - b},
	}
}

rect_crop :: proc {
	rect_crop_all,
	rect_crop_hv,
	rect_crop_individual,
}
