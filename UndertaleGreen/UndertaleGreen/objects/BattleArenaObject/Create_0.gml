box = MenuSprite;
frame = -1;

boxLeftX = 32;
boxTopY = 249;
boxHeight = 142;
boxCentreX = 320;

boxWidth = 578;

boxLargeWidth = boxWidth;
boxLargeHeight = boxHeight;

boxSmallWidth = 190;
battleStart = true;
boxSizeChange = 13;
changing = true;

shieldMode = BattleContainerObject.shieldMode;
shieldBoxLength = 100;

soulX = 320;
soulY = 320;

alarm[0] = 300;

attacks = [];
attacksSelected = false;
attacking = true;

function StartEnemyAttacks() {
    for (var i = 0; i < array_length(attacks); i++) {
		if !IsIndexLargerThanArray(attacks, i) {
	        if !is_undefined(attacks[i]) {
	            instance_create_layer(0, 0, "BattleInstances", attacks[i]);
				attacks[i].monster = BattleInitialiserObject.enemy[i].monsterData;
	        }
		} else {
			break;
		}
    }
}