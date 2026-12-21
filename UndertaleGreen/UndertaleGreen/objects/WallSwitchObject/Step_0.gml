if switchFlipped {
	image_index = 1;
} else {
	image_index = 0;
}
	
if puzzleSolution {
	if switchTouched {
		if global.selectButtonPressed && !instance_exists(MenuObject) {
			self.switchFlipped = true;
			global.puzzleSolved[puzzleID] = true;
		}
	}
} 

	
if switchFlipped && !prevSwitched {
	audio_play_sound(customSound, 0, false);
}

prevSwitched = switchFlipped;

if global.puzzleSolved[puzzleID] {
	image_index = 1;
}