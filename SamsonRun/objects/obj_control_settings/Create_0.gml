/// @description Initialise the selector before its first draw.
if (!variable_global_exists("control_scheme")) global.control_scheme = "desktop";

// Drawing and input use this same layout, including after a window resize.
update_settings_layout = function()
{
	settings_gui_w = display_get_gui_width();
	settings_gui_h = display_get_gui_height();
	settings_button_w = min(620, settings_gui_w * 0.9);
	settings_button_h = min(82, settings_gui_h * 0.107);
	settings_button_x = (settings_gui_w - settings_button_w) * 0.5;
	settings_button_y = [settings_gui_h * 0.40, settings_gui_h * 0.56, settings_gui_h * 0.76];
};
