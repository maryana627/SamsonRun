player_near = false

var player = instance_nearest(x, y, obj_cat)

if (instance_exists(player))
{
	player_near = point_distance(x, y,player.x, player.y) < 120 
}

if (global.parts_installed >= parts_needed)
{
	image_index = 1
}
else
{
	image_index = 0
}

if (!player_near || global.victory_open)
{
	exit
}






if (keyboard_check_pressed(ord("F")))
{
	if (global.parts_installed < parts_needed)
	{
		
		if (global.parts > 0)
		{
			
				global.parts -= 1
				global.parts_installed += 1
	
			if (global.parts_installed >= parts_needed)
					{
						image_index = 1
					}
	       }
	
	  }
	
	
	else 
	{	

	global.victory_open = true		
	
	}
}




