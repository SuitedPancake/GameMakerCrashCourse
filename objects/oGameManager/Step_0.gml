var _deityCount = instance_number(oDeity);
var _allTrue = true; // Assume true until proven false

if (_deityCount > 0) {
    with (oDeity) {
        // Use 'paidOff' directly (not 'oDeity.paidOff') to check THIS specific instance
        if (!paidOff) {
            _allTrue = false;
            break; // Stop checking immediately once one unpaid deity is found
        }
    }
} else {
    _allTrue = false;
}

if (_allTrue) {
    room_goto(rGameWon);
}

//Player dead
if (instance_exists(oPlayer)) {
	if (oPlayer.hp <= 0) {
		room_goto(rGameOver);	
	}
}