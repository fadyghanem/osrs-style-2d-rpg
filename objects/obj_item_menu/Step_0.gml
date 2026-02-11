/// @description Insert description here
// You can write your code in this editor

//visible = !visible

if (mouse_check_button_pressed(mb_left)) 
	{
		show_debug_message(x)
		show_debug_message(device_mouse_x_to_gui(0))
		if(x <= device_mouse_x_to_gui(0) && x + 61 >= device_mouse_x_to_gui(0))
		{
			show_debug_message("ggggggggggggg")
		}
		
		//y = device_mouse_y_to_gui(0);
}

//show_debug_message(x)
//show_debug_message(y)