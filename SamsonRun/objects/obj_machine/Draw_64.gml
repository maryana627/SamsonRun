draw_set_font(fnt_basik)
draw_set_colour(c_white)

draw_text (20,100, "в рюкзаке: " + string(global.parts) )

draw_text ( 20,140, "установлено:" + string (global.parts_installed) + " /4")

if (player_near && !global.victory_open)
{
	if (global.parts_installed>= parts_needed)
	{
		draw_text(20,180,"F - запустить механизм")
	
	}
	else if (global.parts > 0)
	{
		draw_text(20, 180, "F - установить деталь")
	}
	else
	{draw_text(20, 180, "нужна запчасть")
		}
	}


if (global.victory_open)
{
		var cx = display_get_gui_width() / 2
		var cy = display_get_gui_height() / 2
		
		draw_set_alpha(0.75)
	    draw_set_colour(c_black)
		
		draw_rectangle(
		0,0,
		display_get_gui_width(),
		display_get_gui_height(),
		false
		)
		
		draw_set_alpha(1)
		
		draw_set_colour(c_white)
		draw_rectangle(
		cx - 250, cy - 100,
		cx + 250, cy + 100,
		false
		)
		
		draw_set_colour(c_black)
		draw_set_halign(fa_center)
		draw_set_valign(fa_middle)
		
		draw_text_transformed(
		cx, cy - 25,
		"ПОБЕДА" ,
		2, 2, 0
		)
}