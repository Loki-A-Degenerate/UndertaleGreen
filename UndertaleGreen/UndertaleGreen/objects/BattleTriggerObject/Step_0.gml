if place_meeting(x, y, PlayerObject) {
	instance_create_layer(PlayerObject.x, PlayerObject.y - 30, "Instances", BattleEncounterObject);
	instance_destroy();
}