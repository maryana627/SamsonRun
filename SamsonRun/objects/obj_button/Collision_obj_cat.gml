if (button_id == 1)
{
	global.button_1 = true
}
if (button_id == 2)
{
	global.button_2 = true
}
if (button_id == 3)
{
	global.button_3 = true
}

// Start the sprite sequence once, then Other > Animation End keeps its final
// (pressed) frame visible.
if (!is_pressed)
{
	is_pressed = true;
	image_index = 0;
	image_speed = 1;
}
