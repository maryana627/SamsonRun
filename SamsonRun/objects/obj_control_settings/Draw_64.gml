/// @description Draw the control scheme selector in GUI coordinates.
var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();
var button_w = min(430, gui_w * 0.7);
var button_h = 82;
var button_x = (gui_w - button_w) * 0.5;
var desktop_y = gui_h * 0.40;
var mobile_y = gui_h * 0.56;
var back_y = gui_h * 0.76;

// This room has a black background, so reset every draw setting explicitly.
draw_set_alpha(1);
draw_set_font(fnt_basik);
draw_set_colour(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(gui_w * 0.5, gui_h * 0.20, "УПРАВЛЕНИЕ");
draw_text(gui_w * 0.5, gui_h * 0.29, "Выберите способ управления");

var desktop_selected = global.control_scheme == "desktop";
var mobile_selected = global.control_scheme == "mobile";
draw_set_colour(desktop_selected ? c_dkgray : c_black);
draw_rectangle(button_x, desktop_y, button_x + button_w, desktop_y + button_h, true);
draw_set_colour(c_white);
draw_rectangle(button_x, desktop_y, button_x + button_w, desktop_y + button_h, false);
draw_text(gui_w * 0.5, desktop_y + button_h * 0.5, "КОМПЬЮТЕР  (A/D, SPACE, E)");

draw_set_colour(mobile_selected ? c_dkgray : c_black);
draw_rectangle(button_x, mobile_y, button_x + button_w, mobile_y + button_h, true);
draw_set_colour(c_white);
draw_rectangle(button_x, mobile_y, button_x + button_w, mobile_y + button_h, false);
draw_text(gui_w * 0.5, mobile_y + button_h * 0.5, "МОБИЛЬНОЕ  (сенсорные кнопки)");

draw_set_colour(c_white);
draw_rectangle(button_x, back_y, button_x + button_w, back_y + button_h, true);
draw_text(gui_w * 0.5, back_y + button_h * 0.5, "В МЕНЮ");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
