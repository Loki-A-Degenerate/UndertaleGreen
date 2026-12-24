if shieldMode {
	soulY = 240;
} else {
	soulY = 320;
}

if !instance_exists(SoulObject) {
	instance_create_layer(soulX, soulY, "BattleInstances", SoulObject);
}