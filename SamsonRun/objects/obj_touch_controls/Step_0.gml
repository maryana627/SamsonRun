/// @description Read all active touches in GUI coordinates.
// Using device indices lets a player hold the stick and press an action button
// with another finger. Index 0 also works as the mouse while testing on desktop.
if (!variable_global_exists("control_scheme") || global.control_scheme != "mobile")
{
	global.touch_move = 0;
	global.touch_jump_pressed = false;
	global.touch_attack_pressed = false;
	jump_was_down = false;
	attack_was_down = false;
	exit;
}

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

var touch_move = 0;
var jump_down = false;
var attack_down = false;
stick_x = 0;
stick_y = 0;

for (var touch = 0; touch < 12; touch++)
{
	if (!device_mouse_check_button(touch, mb_left)) continue;

	var tx = device_mouse_x_to_gui(touch);
	var ty = device_mouse_y_to_gui(touch);

	if (point_distance(tx, ty, stick_cx, stick_cy) <= stick_radius * 1.35)
	{
		stick_x = clamp(tx - stick_cx, -stick_radius, stick_radius);
		stick_y = clamp(ty - stick_cy, -stick_radius, stick_radius);
		if (abs(stick_x) > stick_radius * 0.22)
		{
			touch_move = sign(stick_x);
		}
	}

	if (point_distance(tx, ty, jump_cx, jump_cy) <= button_radius) jump_down = true;
	if (attack_unlocked && point_distance(tx, ty, attack_cx, attack_cy) <= button_radius) attack_down = true;
}

global.touch_move = touch_move;
global.touch_jump_pressed = jump_down && !jump_was_down;
global.touch_attack_pressed = attack_down && !attack_was_down;

// Ease toward the pressed size so a touch gives immediate, visible feedback.
jump_button_scale = lerp(jump_button_scale, jump_down ? 0.88 : 1, 0.35);
attack_button_scale = lerp(attack_button_scale, attack_down ? 0.88 : 1, 0.35);

jump_was_down = jump_down;
attack_was_down = attack_down;
