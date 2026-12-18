//var inBlockedRoom = (room == IntroRoom || room == StoryRoom || room == ConfigMenu || room == BattleRoom || room == InstructionsRoom || room == SaveRoom);
var menuOpen = instance_exists(MenuObject) || instance_exists(BasicTextBox) || instance_exists(SaveMenuObject) || instance_exists(BattleEncounterObject) || instance_exists(JukeBoxUIObject) || instance_exists(DimensionalBoxMenuObject);

moveable = !(array_contains(global.menuRoom, room) || menuOpen); // Can't move when in a specific room
visible  = !array_contains(global.menuRoom, room); // Visible only when not in a specific room

if moveable	{
	moveSpeed = 2;
} else {
	moveSpeed = 0;
}

xSpeed = (global.rightKeyPressed - global.leftKeyPressed) * moveSpeed;
ySpeed = (global.downKeyPressed - global.upKeyPressed) * moveSpeed;

//Set sprite
image_speed = 0.13;
mask_index = sprite[FORWARD];
if xSpeed > 0 {face = RIGHT};
if xSpeed < 0 {face = LEFT};

if ySpeed > 0 {face = FORWARD};
if ySpeed < 0 {face = BACK};
sprite_index = sprite[face];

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

//Animate
if xSpeed == 0 && ySpeed == 0 {
	image_index = 0;
}
	
//Depth
depth = 1 - bbox_bottom;

//Opening the menu
if !instance_exists(BasicTextBox) {
	if global.menuButtonPressed {
	    if instance_exists(MenuObject) {
	        with (MenuObject) {
	            instance_destroy();
	        }
			instance_destroy(MenuNameObject);
			if instance_exists(SubMenuObject) {
				instance_destroy(SubMenuObject);
			}
	    }
	    else if (moveable) {
	        instance_create_layer(0, 0, "Instances", MenuObject);
			instance_create_layer(0, 0, "Instances", MenuNameObject);
			audio_play_sound(MenuMove, 0, false);
	    }
	}
}

// Step counter to monster encounter control
neededSteps = GameControllerObject.RoomData.stepCountRequirement;
if xSpeed != 0 || ySpeed != 0 {
	stepCounter += 1/game_get_speed(gamespeed_fps);
}
if GameControllerObject.RoomData.monsterEncounters {
	if stepCounter >= neededSteps {
		neededSteps *= 2;
		GameControllerObject.RoomData.stepCountRequirement = min(neededSteps, 10);
		instance_create_layer(PlayerObject.x, PlayerObject.y - 30, "Instances", BattleEncounterObject);
	}
}
if instance_exists(TransitionInObject) {
	stepCounter = 0;
}

//with (all) {
//    show_debug_message("{0} ({1}) at ({2}, {3})", id, object_get_name(object_index), x, y);
//}