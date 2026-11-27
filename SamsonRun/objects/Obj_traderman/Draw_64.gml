// This is a Draw GUI event, so its coordinates are screen coordinates.
if (shop_open)
{
	draw_set_colour(c_olive)
	draw_rectangle(80, 60, 420, 300, false)
	
	draw_set_colour(c_white)
	draw_text(110, 80, "магазин котости")
	
	draw_set_colour(c_gray)
	draw_rectangle(100, 140, 400, 190,false)
	
	draw_set_colour(c_white)
	draw_text (115, 155, "еда - 5 котонетов")
	
	// 2 товар
	if (!global.part_bought){
		draw_set_colour(c_white)
		draw_rectangle(100, 210, 400, 260,false)
		draw_set_colour(c_white)
		draw_text(115, 225, "запчасть - 10 котонетов")
		}
		
		
			
		
		// 3 товар
		draw_set_colour(c_grey)
		draw_rectangle(100, 280, 400, 330, false)
		
		draw_set_colour(c_white)
	draw_text (115, 295, " 3 патрона - " +  string(ammo_price) + "монет"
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




