if global.rightKeyPressed {
	selected = 1;
} else if global.leftKeyPressed {
	selected = 0;
} else if global.downKeyPressed {
	selected = 2;
}
if selected == 2 {
	if global.upKeyPressed {
		selected = 0;
	}
}	

if global.selectButtonReleased {
	state = 1;
}
if state {
	if global.selectButtonPressed {
		if selected == 0 {
			
			var inst = instance_create_depth(1, 1, -9999, TransitionInObject);
			inst.targetRoom = localRoom;
			inst.targetX = playerX;
			inst.targetY = playerY;
			inst.targetFace = FORWARD;
			
		} else if selected == 1 {
			if file_exists("UndertaleGreenSave.ini") {
				
				var inst = instance_create_depth(1, 1, -9999, WhiteTransitionObject);
				inst.duration = audio_sound_length(PreIntroCymbal);
				//var inst = instance_create_depth(1, 1, -9999, TransitionInObject);
				inst.targetX = 136;
				inst.targetY = 123.5;
				inst.targetFace = FORWARD;
				inst.targetRoom = FlowerBed;	
				
				var inst2 = instance_create_depth(1, 1, -9999, MenuShake);
				inst2.shakeDuration = audio_sound_length(PreIntroCymbal);
				if !audio_is_playing(PreIntroCymbal) {
					audio_play_sound(PreIntroCymbal, 0, false);
				}
				
				file_delete("UndertaleGreenSave.ini");
				
				CreatePlayerStats();
			}
			
		} else if selected == 2 {
			room_goto(ConfigMenu);
		}
	}
}