with BattleTransitionObject {
	instance_destroy();
}

if !instance_exists(BattleSubMenuObject) && !instance_exists(BattleArenaObject) {
	// Big text box for the combat.
	var _text = "";
	if turns == 0 {
		_text = global.monsterEncounter[0].encounterText;
	} else {
		_text = global.monsterEncounter[0].chooseFlavourText();
	}
	if !instance_exists(BattleBoxIntroObject) {
		with instance_create_layer(0, 0, "BattleInstances", BattleBoxIntroObject) {
			TextScript(_text);
		}
	} 
	
	// Move Soul
	if global.leftKeyPressed {
		selected--;
		audio_play_sound(MenuMove, 0, false);
	} else if global.rightKeyPressed {
		selected++;
		audio_play_sound(MenuMove, 0, false);
	}
	// Select the battle buttons.
	if (global.selectButtonPressed && !global.inputConsumed) {
	    global.inputConsumed = true;
	    switch (selected) {
	        case 0: // Fight button
	            audio_play_sound(MenuSelect, 0, false);
	            with (FightButtonObject) createFightMenu();
	        break;
	        case 1: // Act button
	            audio_play_sound(MenuSelect, 0, false);
	            with (ActButtonObject) createActMenu();
	        break;
	        case 2: // Item button
	            audio_play_sound(MenuSelect, 0, false);
	            with (ItemButtonObject) createItemMenu();
	        break;
	        case 3: // Mercy button
	            audio_play_sound(MenuSelect, 0, false);
	            with (MercyButtonObject) createMercyMenu();
	        break;
	    }
	}
	global.inputConsumed = false;
} else {
	global.inputConsumed = true;
}

if instance_exists(BattleBoxIntroObject) {
	if BattleBoxIntroObject.endOfText {
		if global.selectButtonPressed {
			instance_destroy(BattleBoxIntroObject);
		}
	}
}

// Loop back around
if !instance_exists(BattleArenaObject) {
	if selected > 3 {
		selected = 0;
	}
	if selected < 0 {
		selected = 3;
	}
} else {
	selected = -1;
}

// Make the buttons yellow when selected
for (var i = 0; i < array_length(battleButtons); i++) {
	battleButtons[i].image_index = (i == selected);
}

if global.hp <= 0 {
	global.hp = 0;
	var inst = instance_create_layer(0, 0, "Heartbreak", BattleDeathObject);
		inst.soulX = SoulObject.x;
		inst.soulY = SoulObject.y;
	layer_destroy_instances("BattleInstances");
	instance_destroy(BattleBackgroundObject);
	//layer_destroy_instances("Instances");
}

instance_destroy(SoulBattleTransObject);