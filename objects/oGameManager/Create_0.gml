// initialise vars
global.gamePaused = false;
global.inRun = false;
global.playerLevel = 0;
global.coins = 0; 
global.gameTime = 2000;


surface_resize(application_surface, RESOLUTION_W, RESOLUTION_H);

room_goto(ROOM_START);


