for (var i = 0; i < array_length(global.monsterEncounter); i++) {
	if global.monsterEncounter[i] == undefined {
		break;
	} else {
		enemy[i] = instance_create_layer(global.monsterEncounter[i].positionX, global.monsterEncounter[i].positionY, "BattleInstances", EnemyObject);
		enemy[i].sprite_index = global.monsterEncounter[i].sprite;
		
		enemy[i].monsterData = global.monsterEncounter[i];
	}
}