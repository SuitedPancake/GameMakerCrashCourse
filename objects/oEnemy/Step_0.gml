move_towards_point(oPlayer.x, oPlayer.y, walkSpd);
isWalking = true;

//Animation
if (isWalking == true) {
	sprite_index = spr_snowman;	
}

//collision with bomb
if (place_meeting(x,y,oBomb)) and (oBomb.denotating == true) {
	if (damageBuffer == false) {
		hp -= 20;
		damageBuffer = true;
		alarm_set(0,120);
	}
}

//collision with bomb
if (place_meeting(x,y,oBullet)) {
	if (damageBuffer == false) {
		hp -= 10;
		damageBuffer = true;
		alarm_set(0,120);
	}
}


//enemy dead
if (hp <= 0) {
	isDead = true;
}

if (isDead == true) {
	sprite_index = spr_snowmanBombDeath;
	instance_destroy();	
}

if (alarm[1] == -1) {
	alarm_set(1,190);	
}