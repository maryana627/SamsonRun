/// @description Draw the joystick and action buttons above the game view.
if (!variable_global_exists("control_scheme") || global.control_scheme != "mobile") exit;

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();
var margin = max(48, gui_w * 0.035);
var stick_radius = clamp(gui_h * 0.11, 54, 92);
var button_radius = clamp(gui_h * 0.085, 46, 76);

var stick_cx = margin + stick_radius;
var stick_cy = gui_h - margin - stick_radius;
var jump_cx = gui_w - margin - button_radius;
var jump_cy = gui_h - margin - button_radius;
var attack_cx = jump_cx - button_radius * 2.35;
var attack_cy = jump_cy;
var player = instance_find(obj_cat, 0);
var attack_unlocked = player != noone && player.can_shoot;
var jump_draw_radius = button_radius * jump_button_scale;
var attack_draw_radius = button_radius * attack_button_scale;

draw_set_alpha(0.7);
draw_set_colour(c_black);
draw_circle(stick_cx, stick_cy, stick_radius, false);
draw_set_alpha(1);
if (attack_unlocked) draw_circle(attack_cx, attack_cy, attack_draw_radius, false);
draw_circle(jump_cx, jump_cy, jump_draw_radius, false);

draw_set_alpha(0.58);
draw_set_colour(c_white);
draw_circle(stick_cx + stick_x * 0.55, stick_cy + stick_y * 0.55, stick_radius * 0.42, true);

draw_set_alpha(0.8);
draw_circle(stick_cx, stick_cy, stick_radius, true);
draw_set_colour(c_white);
if (attack_unlocked) draw_circle(attack_cx, attack_cy, attack_draw_radius, true);
draw_circle(jump_cx, jump_cy, jump_draw_radius, true);

draw_set_alpha(0.9);
draw_set_colour(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
if (attack_unlocked) draw_text(attack_cx, attack_cy, "ATK");
draw_text(jump_cx, jump_cy, "JUMP");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
