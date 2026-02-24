package windows

// Button ID values
Button_Id :: enum {
	BACK,
	UP,
	SELECT,
	DOWN,
}

Window :: distinct rawptr
Click_Recognizer_Ref :: distinct rawptr

Window_Handler :: #type proc "c" (_: Window)
Click_Config_Provider :: #type proc "c" (_: rawptr)
Click_Handler :: #type proc "c" (_: Click_Recognizer_Ref, _: rawptr)

Window_Handlers :: struct {
	load:      Window_Handler,
	appear:    Window_Handler,
	disappear: Window_Handler,
	unload:    Window_Handler,
}
