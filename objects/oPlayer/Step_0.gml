/// @description 
var tag = state.tag;
switch (state.tag) {
	case PlayerState.Idle:
		break;
	case PlayerState.HoldItem:
		var item = state.item_id;
			
		

		
		
		break;
}

//Get player input
keyLeft = keyboard_check(vk_left) or keyboard_check(ord("A"));
keyRight = keyboard_check(vk_right) or keyboard_check(ord("D"));
keyUp = keyboard_check(vk_up) or keyboard_check(ord("W"));
keyDown = keyboard_check(vk_down) or keyboard_check(ord("S"));


inputDirection = point_direction(0,0,keyRight-keyLeft,keyDown-keyUp);

inputMagnitude = (keyRight - keyLeft != 0) || (keyDown - keyUp != 0);

//Movement
hSpeed = lengthdir_x(inputMagnitude * speedWalk, inputDirection);
ySpeed = lengthdir_y(inputMagnitude * speedWalk, inputDirection);

x += hSpeed;
y += ySpeed;


	
// Switch Weapon Functionality
/*if (keyboard_check_pressed(vk_up)) && (weaponIndex < array_length(inv) - 1) {
    weaponIndex += 1;
    curWeapon = inv[weaponIndex];
}

if (keyboard_check_pressed(vk_down)) && (weaponIndex > 0) {
    weaponIndex -= 1;
    curWeapon = inv[weaponIndex];
}*/

if (keyboard_check_released(ord("R"))) {
	state = PlayerState.HoldItem(oGun);
	curWeapon = "Gun";
}

if keyboard_check_released(ord("T")) {
	state = PlayerState.HoldItem(oBomb);
	curWeapon = "Bomb";	
}

if (state.tag == PlayerStateId.HoldItem && state.item_held == oBomb) {
		//Plant Bomb Functionality
		if keyboard_check_pressed(vk_space) && (createBomb != 0) && (curWeapon == "Bomb") {
			var _bomb = instance_create_layer(x,y,"Instances",oBomb);
			createBomb -= 1;
			alarm_set(2,120);
		}

		if (createBomb < 3 && alarm[2] == -1) {
			alarm_set(2,120);	
		}
}

if (state.tag == PlayerStateId.HoldItem && state.item_held == oGun) {
		//Shoot Funcationality 
		if keyboard_check_pressed(vk_space) && (createBullet != 0) && (curWeapon == "Gun") {
			var _bullet = instance_create_layer(x,y,"Instances",oBullet);	
			createBullet -= 1;
			alarm_set(1,120);
		}
			
		//Shoot Funcationality 

		

}

if (createBullet < 3 && alarm[1] == -1) { // in Step Event, code runs every frame... so need to run this alarm active check
			alarm_set(1, 120);
		}
			
			// Outside the state check, if you want bombs to keep recharging
// even when the player switches away from holding them:
if (createBomb < 3 && alarm[2] == -1) {
    alarm_set(2, 120);
}


//Dialogue 
if (keyboard_check_pressed(vk_space)) {
	if (currently_talking == false) {
		var who_is_here = instance_place(x, y, oDeity);	
		var who_is_hereNPC = instance_place(x, y, oNPC)
		//instance_place(x, y, oNPC) or
		if (who_is_here != noone) {
			current_text = who_is_here.text;
			currently_talking = true;
			current_text_index = 0; 
		} else if (who_is_hereNPC != noone) {
			current_text = who_is_hereNPC.text;
			currently_talking = true;
			current_text_index = 0; 
		}
	} else {
		currently_talking = false;	
	}
}