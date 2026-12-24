if global.hp <=0 { 
	exit; 
}

if battleStart && changing {
	boxWidth -= boxSizeChange;
	
			if shieldMode {
			instance_create_layer(320, 240, "BattleInstances", SoulObject);
		} else {
			instance_create_layer(320, 320, "BattleInstances", SoulObject);
		}
	
	if shieldMode {
		if boxWidth <= shieldBoxLength {
			boxWidth = shieldBoxLength;
			boxHeight -= boxSizeChange;
			if boxHeight <= shieldBoxLength {
				boxHeight = shieldBoxLength;
				changing = false;
			}
		} 
	} else {
		if boxWidth <= boxSmallWidth {
			boxWidth = boxSmallWidth;
			changing = false;
		}
	}
} else if !battleStart && changing {
	if instance_exists(SoulObject) {
		instance_destroy(SoulObject);
	}
	if instance_exists(FryingPanObject) {
		instance_destroy(FryingPanObject);
	}
	for (var i = 0; i < array_length(attacks); i++) {
		if !is_undefined(attacks[i]) {
			instance_destroy(attacks[i]);		
		}
	}
	boxHeight += boxSizeChange;
	if boxHeight >= boxLargeHeight {
		
		boxHeight = boxLargeHeight;
		boxWidth += boxSizeChange;
		
		if boxWidth >= boxLargeWidth {
			boxWidth = boxLargeWidth;
			changing = false;
			BattleContainerObject.turns++;
			instance_destroy();
		}
	} 
}

if !changing {
	if !attacksSelected {
		for (var i = 0; i < array_length(global.monsterEncounter); i++) {
			if global.monsterEncounter[i] != undefined {
				attacks[i] = global.monsterEncounter[i].PickAttack();
			}
		}
		attacksSelected = true;
	}
	
	if battleStart && attacking {
		StartEnemyAttacks();
		attacking = false;
	}
}