move_towards_point(boxLeftX, y, moveSpeed);

if point_distance(x, y, boxLeftX, y) < moveSpeed {
	instance_destroy();
	
}

if global.selectButtonPressed {
	if !instance_exists(AttackFadeObj) {
		instance_create_layer(x, y + 64, "BattleInstances", AttackFadeObj);	
	}
	//instance_destroy();
}