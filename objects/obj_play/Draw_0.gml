draw_self();
draw_set_color(c_black);
draw_rectangle(18, 80, 24+100, 120, false);

if obj_pet.need1 > 0{
	draw_set_color(c_white);
	draw_rectangle(22, 84, 22 + (obj_pet.need1/250)*100, 116, false);
}