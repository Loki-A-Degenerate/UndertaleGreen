if global.deselectButtonPressed {
	instance_destroy();
}

// Move up/down
if global.downKeyPressed {
	audio_play_sound(MenuMove, 0, false);
	if selectedY < 7 {
		selectedY++;
	} else {
		selectedY = 7;
		 // if inventory full, I'm pretty sure there's a better way of doing this.
		if inventOffset + selectedY < array_length(global.inventory) - 1 && selectedX == 0 {
			if global.inventory[inventOffset + selectedY] != undefined {
				inventOffset++;
			}
		} 
		
		if global.dimensionalBox[boxOffset + selectedY] != undefined && selectedX == 1 {
			boxOffset++;
		}
	}
} else if global.upKeyPressed {
	audio_play_sound(MenuMove, 0, false);
	if selectedY != 0 {
		selectedY--;
	} else {
		selectedY = 0;
		if selectedX == 1 {
			if boxOffset > 0 {
				boxOffset--;
			}
		} else {
			if inventOffset > 0 {
				inventOffset--;
			}
		}
	}
}

// Move left/right
if global.rightKeyPressed {
	audio_play_sound(MenuMove, 0, false);
	if selectedX != 1 {
		selectedX++;
		selectedY = 0;
		boxOffset = 0;
	} else {
		selectedX = 1;
	}
} else if global.leftKeyPressed {
	audio_play_sound(MenuMove, 0, false);
	if selectedX != 0 {
		selectedX--;
		selectedY = 0;
		inventOffset = 0;
	} else {
		selectedX = 0;
	}
}

// Select inventory item
if global.selectButtonPressed {
	audio_play_sound(MenuSelect, 0, false);
	if selectedX == 0 { // Inventory
		var _item = global.inventory[selectedY + inventOffset];
		if _item != undefined {
			InsertItemBoxScript(_item);
		}
	} else { // Dimensional box
		var _item = global.dimensionalBox[selectedY + boxOffset];
		if _item != undefined {
			InsertItemInventoryScript(_item);
		}
	}
} 