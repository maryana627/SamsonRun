move_speed = 4
jump_seed = 8
grav = 0.4

hsp = 0
vsp = 0

global.victory_open = false

// Jump animation is controlled by movement state, rather than by the sprite's
// playback.  This keeps the airborne pose active for the entire jump.
mask_index = spr_player_idle;

hp = 3;
can_take_damage = true;

ammo = 0
coins = 20;

// Until a flag is touched, the room start is the fallback checkpoint.
checkpoint_x = x;
checkpoint_y = y;

can_shoot = false;

global.button_1 = false;
global.button_2 = false;
global.button_3 = false;

// Keep the chosen scheme between rooms. New games start with keyboard controls.
if (!variable_global_exists("control_scheme"))
{
	global.control_scheme = "desktop";
}

// Defaults also keep desktop-only rooms safe when touch controls are absent.
global.touch_move = 0;
global.touch_jump_pressed = false;
global.touch_attack_pressed = false;


shop_open = false;

life_price = 5;
part_price = 10;

if (!variable_global_exists("part_bought"))
{
	global.part_bought = false

}

if (!variable_global_exists("parts"))
{
	global.parts = 0 

}
if (!variable_global_exists("part_installed"))
{
	global.parts_installed = 0
}
