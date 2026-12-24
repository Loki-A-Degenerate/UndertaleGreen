if place_meeting(x, y, SoulObject) {
	var _amount = round(5 - (global.df / 5));
	monster.dealDamage(_amount);
	with BattleArenaObject { // Instantly end battle upon touching
		battleStart = false;
		changing = true;
	}
	instance_destroy();
}