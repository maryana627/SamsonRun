/// @description Draw the control scheme selector once, in GUI coordinates.
update_settings_layout();

draw_set_alpha(1);
draw_set_font(fnt_basik);
draw_set_colour(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
var text_scale = min(1, settings_gui_w * 0.9 / string_width("Выберите способ управления"));
draw_text_transformed(settings_gui_w * 0.5, settings_gui_h * 0.20, "УПРАВЛЕНИЕ", text_scale, text_scale, 0);
draw_text_transformed(settings_gui_w * 0.5, settings_gui_h * 0.29, "Выберите способ управления", text_scale, text_scale, 0);

var labels = ["КОМПЬЮТЕР  (A/D, SPACE, E)", "МОБИЛЬНОЕ  (сенсорные кнопки)", "В МЕНЮ"];
for (var button = 0; button < 3; button++)
{
	var button_y = settings_button_y[button];
	var selected = (button == 0 && global.control_scheme == "desktop")
		|| (button == 1 && global.control_scheme == "mobile");
	draw_set_colour(selected ? c_dkgray : c_black);
	draw_rectangle(settings_button_x, button_y, settings_button_x + settings_button_w, button_y + settings_button_h, false);
	draw_set_colour(c_white);
	draw_rectangle(settings_button_x, button_y, settings_button_x + settings_button_w, button_y + settings_button_h, true);
	var label = labels[button];
	text_scale = min(1, min((settings_button_w - 24) / string_width(label), settings_button_h * 0.7 / string_height(label)));
	draw_text_transformed(settings_gui_w * 0.5, button_y + settings_button_h * 0.5, label, text_scale, text_scale, 0);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
