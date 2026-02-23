package graphics

Corners :: enum {
	Top_Left,
	Top_Right,
	Bottom_Left,
	Bottom_Right,
}
TextOverflowMode :: enum {
	Wrap,
	TrailingEllipsis,
	Fill,
}
TextAlignment :: enum {
	Left,
	Center,
	Right,
}

Color :: distinct [4]u8
Point :: distinct [2]i16
Size :: Point
Rect :: struct {
	origin: Point,
	size:   Size,
}
Corner_Mask :: bit_set[Corners]

Font :: distinct rawptr
Layer :: distinct rawptr
Context :: distinct rawptr

PointZero :: Point{0, 0}
SizeZero :: Size{0, 0}
Corner_Mask_All :: Corner_Mask{.Top_Left, .Top_Right, .Bottom_Left, .Bottom_Right}
