function Monster(_name, _sprite, _hp, _at, _df, _exp, _gold) constructor {
	name = _name;
	sprite = _sprite;
	
	hp = _hp;
	maxHp = _hp;
	at = _at;
	df = _df;
	
	ex = _exp;
	gold = _gold;
	
	sparable = false;
	spareFood = [];
	check = "";
	acts = ["Check", "Offer"];
	encounterText = "";
	flavourText = [];
	positionX = 0;
	positionY = 0;
	
	static takeDamage = function(_amount) {
		audio_play_sound(AttackDamageSound, 0, false);
		hp -= _amount;
		return hp <= 0; // will return true if enemy is killed
	}
	
	static healHealth = function(_amount) {
		hp += _amount;
		return hp > maxHp; // return true if monster healed past full
	}
	
	dealDamage = function(_amount) {
		audio_play_sound(Hurt, 0, false);
		global.hp -= _amount;
		return global.hp <= 0;
	}
	
	chooseFlavourText = function() {
		var randomIndex = irandom(array_length(flavourText) - 1);
		return flavourText[randomIndex];
	}
}