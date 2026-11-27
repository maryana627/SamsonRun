/// @description Select the control scheme in the settings room.
if (!variable_global_exists("control_scheme")) global.control_scheme = "desktop";

var gui_w = room_width;
var gui_h = room_height;
var button_w = 520;
var button_h = 82;
var button_x = (gui_w - button_w) * 0.5;
var desktop_y = 310;
var mobile_y = 450;
var back_y = 610;

if (device_mouse_check_button_pressed(0, mb_left))
{
	var mx = device_mouse_x(0);
	var my = device_mouse_y(0);
	if (mx >= button_x && mx <= button_x + button_w && my >= desktop_y && my <= desktop_y + button_h) global.control_scheme = "desktop";
	else if (mx >= button_x && mx <= button_x + button_w && my >= mobile_y && my <= mobile_y + button_h) global.control_scheme = "mobile";
	else if (mx >= button_x && mx <= button_x + button_w && my >= back_y && my <= back_y + button_h) room_goto(rm_menu);
}

if (keyboard_check_pressed(vk_escape)) room_goto(rm_menu);
