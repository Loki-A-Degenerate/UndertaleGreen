event_inherited();

if global.upKeyPressed {
	if monsterSelect {
		if selectedY != 0 {
			selectedY--;
		} else {
			selectedY = 0;
		}
	} else {
		selectedY--;
		if selectedY < 0 {
			selectedY = 1;
		}
	}
	audio_play_sound(MenuMove, 0, false);
} else if global.downKeyPressed {
	if monsterSelect {
		if global.monsterEncounter[selectedY + 1] != undefined {
			if selectedY != 2 {
				selectedY++;
			} else {
				selectedY = 2;
			}
		} 
	}
	selectedY++;
	if selectedY > 1 {
		selectedY = 0;
	}
	audio_play_sound(MenuMove, 0, false);
}

if global.rightKeyPressed {
	if !monsterSelect {
		selectedX++;
		if selectedX > 1 {
			selectedX = 0;
		}
	}
	audio_play_sound(MenuMove, 0, false);
} else if global.leftKeyPressed {
	if !monsterSelect {
		selectedX--;
		if selectedX < 0 {
			selectedX = 1;
		}
	}
	audio_play_sound(MenuMove, 0, false);
}


soulX = 72 + (selectedX * 240);
soulY = 286 + (selectedY * 32);

if global.selectButtonPressed {
	audio_play_sound(MenuSelect, 0, false);
	
	if monsterSelect {
		monsterSelect = false;
		currMonster = global.monsterEncounter[selectedY];
		selectedX = 0;
		selectedY = 0;
	} else {
		var _text = "";
		if selectedX == 0 {
			if selectedY == 0 {
				_text = currMonster.PerformAct(text[0]); // check
			} else {
				_text = currMonster.PerformAct(text[2]); // act one
			}
		} else {
			if selectedY == 0 {
				_text = currMonster.PerformAct(text[1]); // offer
				instance_destroy();
			} else {
				_text = currMonster.PerformAct(text[3]); // act two
			}
		}
		if selectedY != 0 && selectedX != 1 {
			with instance_create_layer(0, 0, "BattleInstances", BattleBoxIntroObject) {
				TextScript(_text);	
			}
		}
		//instance_destroy();
	}

}