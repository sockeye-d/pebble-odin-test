package pebble

@(default_calling_convention = "c")
foreign _ {
	@(private)
	app_log_odin :: proc "c" (log_level: u8, src_filename: cstring, src_line_number: i32, str: cstring) ---
	app_event_loop :: proc() ---
}

// 256 chars oughta be enough for anyone
@(private)
_str_buf: [256]u8

app_log :: proc "c" (text: string) {
	for i in 0 ..< len(text) - 1 {
		_str_buf[i] = text[i]
	}
	_str_buf[len(text)] = 0

	app_log_odin(0, "ODIN", 32, cstring(raw_data(_str_buf[:])))
}
