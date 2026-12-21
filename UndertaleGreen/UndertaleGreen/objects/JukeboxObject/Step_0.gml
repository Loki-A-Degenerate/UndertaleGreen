if distance_to_object(PlayerObject) < 4 {
	if global.selectButtonPressed && !instance_exists(MenuObject) {
		var _cam = view_camera[0];
		var center_x = camera_get_view_x(_cam) + (camera_get_view_width(_cam) / 2);
		var center_y = camera_get_view_y(_cam) + (camera_get_view_height(_cam) / 2);
		var jukeboxui = instance_create_depth(center_x, center_y, bbox_bottom - 5, JukeBoxUIObject);
	}
}