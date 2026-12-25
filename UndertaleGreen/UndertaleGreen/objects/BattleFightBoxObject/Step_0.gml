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


soulX = 72 + (selectedX * 240);
soulY = 286 + (selectedY * 32);

if global.selectButtonPressed {
	audio_play_sound(MenuSelect, 0, false);
	if monsterSelect {
		monsterSelect = false;
		currMonster = global.monsterEncounter[selectedY];
		selectedX = 0;
		selectedY = 0;
	} 

}
if !monsterSelect {
	var centX = room_width / 2;
	var centY = room_height / 2;
	if !instance_exists(AttackPlaceHolderObject) { // placeholder, please replace with real one later
		instance_create_layer(centX, boxTopY + 70, "BattleInstances", AttackPlaceHolderObject);
	}
}
