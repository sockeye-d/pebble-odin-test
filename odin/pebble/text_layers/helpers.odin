package layers

import "../colors"
import "../graphics"

// Create a new layer.
@(require_results)
create :: #force_inline proc "c" (
	frame: graphics.Rect,
	text: cstring = nil,
	background_color: graphics.Color = colors.White,
	text_color: graphics.Color = colors.Black,
	overflow_mode: graphics.TextOverflowMode = nil,
	text_alignment: graphics.TextAlignment = nil,
	font: graphics.Font = nil,
) -> TextLayer {
	layer := create_basic(frame)
	if background_color != colors.White {
		set_background_color(layer, background_color)
	}
	if text_color != colors.Black {
		set_text_color(layer, text_color)
	}
	if overflow_mode != nil {
		set_overflow_mode(layer, overflow_mode)
	}
	if text_alignment != nil {
		set_text_alignment(layer, text_alignment)
	}
	if font != nil {
		set_font(layer, font)
	}
	return layer
}
