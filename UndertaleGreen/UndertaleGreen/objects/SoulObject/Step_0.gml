if global.hp <=0 { 
	exit; 
}

var base_speed = 4;

if (BattleArenaObject.changing || BattleArenaObject.shieldMode) base_speed = 0;
if (keyboard_check(vk_shift)) base_speed = 2;

if BattleArenaObject.shieldMode {
	if !instance_exists(FryingPanObject) {
		with instance_create_layer(x, y, "BattleInstances", FryingPanObject) {
			circleRad = other.circleRad;
		}
	}
}

var xSpeed = (global.rightKeyHeld - global.leftKeyHeld) * base_speed;
var ySpeed = (global.downKeyHeld - global.upKeyHeld) * base_speed;

//Collisions
if place_meeting(x + xSpeed, y, SolidObject) == true {
	xSpeed = 0;
}
if place_meeting(x, y + ySpeed, SolidObject) == true {
	ySpeed = 0;
}
	
//Move player
x += xSpeed;
y += ySpeed;
