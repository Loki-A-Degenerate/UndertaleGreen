delay--;
if delay <= 0 {
	if attackCount < 4 {
		attackBars[attackCount] = instance_create_layer(boxLeftX + boxWidth - 14, boxTopY + 6, "BattleInstances", PlaceHolderAttObj);
		attackCount++;
		delay = 30;
	}
	//show_debug_message("delay out?");
}

if attackCount >= 3 {
	if global.selectButtonPressed {
		var attackBar = array_first(attackBars);
		array_shift(attackBars);
		instance_destroy(attackBar);
	}
	
	if array_all(attackBars, function(_val) {
		return is_undefined(_val);
	}) {
		image_alpha -= 0.05;
	}
	
}

show_debug_message(attackBars);

