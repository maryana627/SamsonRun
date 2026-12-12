// This is a Draw GUI event, so its coordinates are screen coordinates.
if (shop_open)
{
	draw_sprite(Spr_shop_bg ,0, 320, 0)
	
// 1 товар
	
	draw_sprite(Spr_hp_shop, 0, 320, 0)

	
	draw_set_colour(c_black)
	draw_text (390, 380, "еда - 5 котонетов")
	
	// 2 товар
	if (!global.part_bought){
		draw_sprite(Spr_part_shop, 0, 320, 0)
		draw_set_colour(c_black)
		draw_text(390, 230, "запчасть - 10 котонетов")
		}
		
		
			
		
		// 3 товар
		draw_sprite(Spr_ammo_shop, 0, 320, 0)
		
		draw_set_colour(c_black)
	draw_text (390, 550, " 3 патрона - " +  string(ammo_price) + " котонетов"
	)

	draw_set_colour(c_white)
		draw_text(110, 275, "ESC - выход")
		
}	
		else if (instance_exists(obj_cat))
{
	var player = instance_nearest(x, y, obj_cat);
	if (point_distance(x, y, player.x, player.y) < 160)
	{
		draw_set_colour(c_white);
		draw_text(100, 120, "F - открыть магазин");}
}




