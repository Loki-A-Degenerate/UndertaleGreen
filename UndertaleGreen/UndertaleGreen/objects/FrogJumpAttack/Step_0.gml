if place_meeting(x, y, SoulObject) {
	var _amount = round(monster.at - (global.df / 5));
	monster.dealDamage(_amount);
	instance_destroy();
}