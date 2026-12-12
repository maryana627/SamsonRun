/// @description Select controls using the same GUI bounds as the visible buttons.
update_settings_layout();

if (device_mouse_check_button_pressed(0, mb_left))
{
	var mx = device_mouse_x_to_gui(0);
	var my = device_mouse_y_to_gui(0);
	for (var button = 0; button < 3; button++)
	{
		var button_y = settings_button_y[button];
		if (!point_in_rectangle(mx, my, settings_button_x, button_y,
			settings_button_x + settings_button_w, button_y + settings_button_h)) continue;

		if (button == 0) global.control_scheme = "desktop";
		else if (button == 1) global.control_scheme = "mobile";
		else room_goto(rm_menu);
		break;
	}
}

if (keyboard_check_pressed(vk_escape)) room_goto(rm_menu);
