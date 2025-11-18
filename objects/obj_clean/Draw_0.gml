draw_self();
draw_set_color(c_black);
draw_rectangle(128, 80, 134+100, 120, false);

if obj_pet.need2 > 0{
	draw_set_color(c_white);
	draw_rectangle(132, 84, 132+(obj_pet.need2/250)*100, 116, false);
}