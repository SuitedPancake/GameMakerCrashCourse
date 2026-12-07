
if (canBeHurt == true) {
    hp -= 10;
    canBeHurt = false;
}
if (canBeHurt == false) {
    alarm_set(0,60);
}