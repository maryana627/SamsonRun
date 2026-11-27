/// @description Initialise the on-screen touch controls.
global.touch_move = 0;
global.touch_jump_pressed = false;
global.touch_attack_pressed = false;

jump_was_down = false;
attack_was_down = false;
stick_x = 0;
stick_y = 0;

// Animated visual state for the on-screen action buttons.
jump_button_scale = 1;
attack_button_scale = 1;
