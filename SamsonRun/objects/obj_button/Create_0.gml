image_speed = 0;

var saved_state = false;
if (button_id == 1) saved_state = global.button_1;
if (button_id == 2) saved_state = global.button_2;
if (button_id == 3) saved_state = global.button_3;

is_pressed = saved_state;
image_index = saved_state ? image_number - 1 : 0;
