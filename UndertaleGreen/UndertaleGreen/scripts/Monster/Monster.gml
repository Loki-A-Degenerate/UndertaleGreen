function Monster(_name, _sprite, _hp, _at, _df, _exp, _gold) constructor {
	name = _name;
	sprite = _sprite;
	
	hp = _hp;
	at = _at;
	df = _df;
	
	ex = _exp;
	gold = _gold;
	
	sparable = false;
	check = "";
	acts = ["Check", "Feed"];
	flavourText = [];
	
	static takeDamage = function(_amount) {
		hp -= _amount;
		return hp <= 0; // will return true if enemy is killed
	}
}