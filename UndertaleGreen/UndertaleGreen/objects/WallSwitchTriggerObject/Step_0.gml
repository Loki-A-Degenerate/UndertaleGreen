if place_meeting(x, y, PlayerObject) {
	if solution {
		var switchType2 = instance_place(x, y, WallSwitchSolutionObject);
	    if (switchType2 != noone) {
	        switchType2.switchTouched = true;
	    }
	} else {
		var switchType1 = instance_place(x, y, WallSwitchObject);
	    if (switchType1 != noone) {
	        switchType1.switchTouched = true;
	    }	
	}
}