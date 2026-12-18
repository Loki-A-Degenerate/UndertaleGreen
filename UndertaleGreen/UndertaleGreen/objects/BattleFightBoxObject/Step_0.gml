event_inherited();

if global.upKeyPressed {
	selectedY--;
	if selectedY < 0 {
		selectedY = array_length(BattleContainerObject.enemies) - 1;
	}
	audio_play_sound(MenuMove, 0, false);
} else if global.downKeyPressed {
	selectedY++;
	if selectedY > array_length(BattleContainerObject.enemies) - 1 {
		selectedY = 0;
	}
	audio_play_sound(MenuMove, 0, false);
}


soulX = 72 + (selectedX * 240);
soulY = 286 + (selectedY * 32);

if global.selectButtonPressed {
	audio_play_sound(MenuSelect, 0, false);
	if selectedY == 0 {
				
	} else {

	}
}