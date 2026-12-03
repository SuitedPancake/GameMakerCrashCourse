
    
    room_goto(rGame);
  global.inRun = true;
  if (global.inRun == false) {
      oGameManager.alarm[0] = get_seconds(1);
      global.inRun = true; 
    }
