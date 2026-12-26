draw_set_colour(c_red);
draw_set_font(fText);

draw_text(30,30,"Coins: " + string(global.coins));
draw_text(30,60,"Time Left: " + string(oGameManager.alarm[1]));
draw_text(30,120,"Health: " + string(oPlayer.hp));
draw_text(30,160,"Create Bullet: " + string(oPlayer.createBullet));
draw_text(30,180,"Current Weapon: " + string(oPlayer.curWeapon));

draw_text(30,210,"Current Player State: " + string(oPlayer.state));