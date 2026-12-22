function MonsterEncounters(_id){
	switch _id {
		case 0 : // scripted froggit
			var enemy = new Froggit();
			global.monsterEncounter[0] = enemy;
			break;
	}
}