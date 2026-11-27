/// @description Fallback settings screen drawn directly in the room.
// This is intentionally a normal Draw event so it remains visible even when
// GUI drawing is disabled or unavailable in a target build.
var room_w = room_width;
var room_h = room_height;
var button_w = 520;
var button_h = 82;
var button_x = (room_w - button_w) * 0.5;
var desktop_y = 310;
var mobile_y = 450;
var menu_y = 610;

draw_set_alpha(1);
draw_set_colour(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(room_w * 0.5, 120, "УПРАВЛЕНИЕ");
draw_text(room_w * 0.5, 190, "Выберите способ управления");

draw_rectangle(button_x, desktop_y, button_x + button_w, desktop_y + button_h, false);
draw_text(room_w * 0.5, desktop_y + button_h * 0.5, "КОМПЬЮТЕР");

draw_rectangle(button_x, mobile_y, button_x + button_w, mobile_y + button_h, false);
draw_text(room_w * 0.5, mobile_y + button_h * 0.5, "МОБИЛЬНОЕ");

draw_rectangle(button_x, menu_y, button_x + button_w, menu_y + button_h, false);
draw_text(room_w * 0.5, menu_y + button_h * 0.5, "В МЕНЮ");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
