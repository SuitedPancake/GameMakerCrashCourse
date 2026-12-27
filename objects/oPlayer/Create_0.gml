hSpeed = 0;
ySpeed = 0;
speedWalk = 3.0;

hp = 100;
canBeHurt = true;

createBullet = 3;
createBomb = 2;

//inventory
inv = ["Gun", "Bomb"];
curWeapon = inv[0];
weaponIndex = 0;

//state machine
enum PlayerStateId {
	Idle,
	HoldItem,
	Jump,
	Roll,
	Dash
}

state = PlayerState.Idle; // this will be compiled as state = 0
//var tag = state.tag;
//Attack(weaponToHold)


current_text = "teset";
current_text_index = 0;
currently_talking = false;