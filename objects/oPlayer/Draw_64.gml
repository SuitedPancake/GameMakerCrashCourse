/// @description Insert description here
// You can write your code in this editor
if (currently_talking == true) {
	var x1 = 100; 
	var y1 = 100;
	var x2 = 300;
	var y2 = 200;
	
	/*var y1 = window_get_height() + 20;
	var x2 = window_get_width();
	var y2 = window_get_height();*/
	
	draw_set_font(fText);
	
	draw_set_colour(c_blue);
	//draw_rectangle(x1, y2, x2, y2, false);
	draw_rectangle(100, 100, 600, 200, false);
	
	var text_x = x1 + 32;
	var text_y = y1 + 32;
	
	draw_set_colour(c_white);
	draw_text(text_x,text_y, string_copy(current_text,1,current_text_index));
	current_text_index++;
}
