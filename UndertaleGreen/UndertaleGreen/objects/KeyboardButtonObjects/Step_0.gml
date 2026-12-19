//select
global.selectButtonPressed = keyboard_check_pressed(global.selectKey) || keyboard_check_pressed(global.selectKey2) || keyboard_check_pressed(vk_enter);
global.selectButtonReleased = keyboard_check_released(global.selectKey) || keyboard_check_released(global.selectKey2) || keyboard_check_released(vk_enter);

//deselect
global.deselectButtonPressed = keyboard_check_pressed(global.deselectKey) || keyboard_check_pressed(vk_shift);

//open menu
global.menuButtonPressed = keyboard_check_pressed(global.menuKey) || keyboard_check_pressed(vk_control);

global.rightKeyHeld = keyboard_check(vk_right);
global.leftKeyHeld = keyboard_check(vk_left);
global.downKeyHeld = keyboard_check(vk_down);
global.upKeyHeld = keyboard_check(vk_up);

global.rightKeyPressed= keyboard_check_pressed(vk_right);
global.leftKeyPressed = keyboard_check_pressed(vk_left);
global.downKeyPressed = keyboard_check_pressed(vk_down);
global.upKeyPressed = keyboard_check_pressed(vk_up);

if keyboard_check_pressed(vk_f4) 
{
	window_set_fullscreen(!window_get_fullscreen());
}

//Exit the game
if keyboard_check(vk_escape) {
	if !instance_exists(QuittingObject) {
		instance_create_layer(0, 0, "Instances", QuittingObject);
	}
} else {
	with (QuittingObject) {
		instance_destroy();
	}
}

// Check for a key press (e.g., the "S" key)
if (keyboard_check_pressed(ord("E"))) {
    // Saves a full-screen screenshot to the local sandbox directory
    screen_save(working_directory + "Screens\Screen_" + string(num++) + ".png")
}