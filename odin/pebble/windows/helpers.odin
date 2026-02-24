package windows

handlers :: proc "c" (
	load: Window_Handler = nil,
	appear: Window_Handler = nil,
	disappear: Window_Handler = nil,
	unload: Window_Handler = nil,
) -> Window_Handlers {
	return {load, appear, disappear, unload}
}
