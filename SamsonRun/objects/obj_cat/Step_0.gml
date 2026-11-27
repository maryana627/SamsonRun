if (global.victory_open)
{
	exit
}

var using_mobile_controls = variable_global_exists("control_scheme") && global.control_scheme == "mobile";
var move = using_mobile_controls ? global.touch_move : keyboard_check(ord("D")) - keyboard_check(ord("A"));

hsp=move * move_speed;

if (!place_meeting(x + hsp, y, obj_block))
{
	x += hsp
} else
{
	hsp = 0;
}


vsp += grav;

// A descending player is snapped onto an enemy top when they are within
// ten pixels of it. This happens before ordinary collision damage.
var stomp_target = noone;
if (vsp > 0)
{
	stomp_target = collision_rectangle(bbox_left + 2, bbox_bottom, bbox_right - 2, bbox_bottom + vsp + 10, obj_demon, false, true);
	if (stomp_target == noone)
	{
		stomp_target = collision_rectangle(bbox_left + 2, bbox_bottom, bbox_right - 2, bbox_bottom + vsp + 10, obj_chicken_enemy, false, true);
	}

	if (stomp_target != noone && bbox_bottom <= stomp_target.bbox_top + 10)
	{
		y += stomp_target.bbox_top - bbox_bottom;
		vsp = -jump_seed * 0.5;
		stomp_target.squashing = true;
	}
}


if ((using_mobile_controls && global.touch_jump_pressed) || (!using_mobile_controls && keyboard_check_pressed(vk_space)))
{
  if (place_meeting(x, y+1, obj_block))
  {
	vsp = - jump_seed;
  }
}

// Begin the ground pose just before contact, so idle does not visually lag
// behind the collision with the floor.
var landing_soon = vsp > 0 && place_meeting(x, y + vsp + 4, obj_block);
if (!place_meeting(x, y + vsp, obj_block))
{
	y += vsp
} else
{
	vsp = 0;
}

// Frames of `jump`: 0 = take-off, 1 = airborne.  The ground pose begins in
// the small pre-landing window above, instead of lagging after the collision.

if (vsp < 0)
{
	sprite_index = jump;
	image_speed = 0;
	image_index = 0;
}
else if (!place_meeting(x, y + 1, obj_block))
{
	if (landing_soon)
	{
		if (hsp != 0) sprite_index = run;
		else sprite_index = spr_player_idle;
	}
	else
	{
		sprite_index = jump;
		image_speed = 0;
		image_index = 1;
	}
}
else if (hsp != 0)
{
	sprite_index = run;
}
else
{
	if (can_take_damage == false)
	{
		sprite_index = spr_player_take_damage;
	}
	else
	{
		sprite_index = spr_player_idle;
	}
}

// The jump pose freezes its sprite on a specific frame.  Restore normal
// playback as soon as the running sprite takes over.
if (sprite_index == run) image_speed = 1;


if (hsp > 0) {image_xscale = +1}
if (hsp < 0) {image_xscale = -1}

// Temporary recovery hotkey: return to the latest checkpoint.
if (!using_mobile_controls && keyboard_check_pressed(ord("R"))) {
	x = checkpoint_x;
	y = checkpoint_y;
	hsp = 0;
	vsp = 0;
}

if(hp <= 0) {
	// Keep the room and its current state intact; only the player is restored.
	x = checkpoint_x;
	y = checkpoint_y;
	hsp = 0;
	vsp = 0;
	hp = 3;
	can_take_damage = true;
	alarm[0] = -1;
}

if (((using_mobile_controls && global.touch_attack_pressed) || (!using_mobile_controls && keyboard_check_pressed(ord("E")))) && can_shoot == true)
{
	var shoot = instance_create_layer(x,y, layer,Obj_shoot);
	shoot.direction_x = image_xscale;ammo -= 1


if (ammo <=0)
{
	ammo = 0
	can_shoot = false
}

}
