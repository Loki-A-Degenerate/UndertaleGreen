if scripted {
	room_goto(ScriptedBattleOneRoom);
} else {
	instance_create_layer(0, 0, "Heartbreak", GameOverObject);
}