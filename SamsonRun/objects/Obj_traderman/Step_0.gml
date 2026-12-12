var player = instance_nearest(x, y, obj_cat);

// The trader sprite has its origin in the top-left corner.  A larger radius
// lets the cat interact when it is visually standing next to the trader.
var interaction_radius = 160;
var player_nearby = instance_exists(player)
	&& point_distance(x, y, player.x, player.y) < interaction_radius;

// The shop is opened only while the cat is standing next to this trader.
// `shop_open` is the same variable read by the Draw GUI event.
if (player_nearby && keyboard_check_pressed(ord("F")))
{
	shop_open = true;
}

if (keyboard_check_pressed(vk_escape))
{
	shop_open = false;
}

if (shop_open)
{
	sprite_index = Spr_call_man;
}
else
{
	sprite_index = Spr_man_idle;
}

if (shop_open == true && instance_exists(player))
{
	var mx = device_mouse_x_to_gui(0);
	var my = device_mouse_y_to_gui(0);
	
	if (device_mouse_check_button_pressed(0,mb_left))
	{
		if (mx > 349 && mx < 732 && my > 349 && my < 452)
		{
			if (player.coins >= life_price)
			{
				player.coins -= life_price
				player.hp += 1
			}
		}
		
		if (mx > 343 && mx < 733 && my > 190 && my < 294)
		{
			if (player.coins >= part_price && !global.part_bought)
			{
				player.coins -= part_price;
				global.parts += 1;
				global.part_bought = true
		    }
  
		}
		
		
		
		if (mx > 344 && mx < 732 && my > 510 && my < 622)
		{
		if (player.coins >= ammo_price)
		{
			player.coins -= ammo_price
			player.ammo += 3
			
		   }
		}
	}
}

	
	

