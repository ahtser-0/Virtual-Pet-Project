draw_self();
draw_set_color(c_black);
draw_rectangle(238, 80, 244+100, 120, false);

if obj_pet.need3 > 0{
	draw_set_color(c_white);
	draw_rectangle(242, 84, 242+(obj_pet.need3/250)*100, 116, false);
}