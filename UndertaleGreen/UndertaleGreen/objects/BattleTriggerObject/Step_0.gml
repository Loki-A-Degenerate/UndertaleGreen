if place_meeting(x, y, PlayerObject) {
	with instance_create_layer(PlayerObject.x, PlayerObject.y - 30, "Instances", BattleEncounterObject) {
		encounter = other.encounter;
	}
	global.scriptedBattle = true;
	instance_destroy();
}