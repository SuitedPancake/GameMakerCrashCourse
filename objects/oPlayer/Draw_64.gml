/// @description Insert description here
// You can write your code in this editor
if (currentl_talking == true) {
	var = 0; 
	var y1 = window_get_height();
	var x2 = window_get_width();
	var y2 = window_get_height();
	
	draw_set_colour(c_white);
	draw_rectangle(x1, y2, x2, y2, false);
	
	var text_x = x1 + 32;
	var text_y = x2 + 32;
	
	draw_set_colour(c_black);
	draw_text(text_x,text_y,currentl_text);
}