if global.deselectButtonPressed {
	instance_destroy();
}

// Move up/down
if global.downKeyPressed {
	if selectedY < 7 {
		selectedY++;
	} else {
		selectedY = 7;
		if global.inventory[boxOffset + selectedY] != undefined {
			boxOffset++;
		} 
	}
} else if global.upKeyPressed {
	if selectedY != 0 {
		selectedY--;
	} else {
		selectedY = 0;
	}
}

// Move left/right
if global.rightKeyPressed {
	if selectedX != 1 {
		selectedX++;
	} else {
		selectedX = 1;
	}
} else if global.leftKeyPressed {
	if selectedX != 0 {
		selectedX--;
	} else {
		selectedX = 0;
	}
}

// Select inventory item
