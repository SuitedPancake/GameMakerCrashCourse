var _curRoom = room_get_name(room);


if (_curRoom == "rGameOver") {
	draw_set_font(fTitle)
	draw_text(30,30,"Game Over! You Died!");
	draw_text(30,60,"Press any key to continue");
	if keyboard_check_pressed(vk_anykey) {
		room_goto(rMenu);	
	}
}

if (_curRoom == "rMenu") {
	draw_set_font(fTitle)
	draw_text(450,30,"The Last Resort");
}