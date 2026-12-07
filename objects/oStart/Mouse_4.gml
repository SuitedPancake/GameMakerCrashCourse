
    
    room_goto(rGame);
  global.inRun = true;
  if (global.inRun == false) {
      
      global.inRun = true; 
    }

if (global.inRun == true) {
    oGameManager.alarm[1] = get_seconds(global.gameTime);
}
