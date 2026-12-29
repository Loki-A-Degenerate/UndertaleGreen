if !finished {
	with SoulObject {
		if point_distance(x, y, other.soulX, other.soulY) > other.moveSpeed && !other.finished {
			move_towards_point(other.soulX, other.soulY, other.moveSpeed);
		} else {
			speed = 0;
			other.finished = true;
			x = other.soulX;
			y = other.soulY;
		}
	}
} else {
	SoulObject.speed = 0;
	//show_debug_message("hello?");
}

//show_debug_message(finished);

if battleStart && changing {
	boxWidth -= boxSizeChange;
	
	if boxWidth <= boxSmallWidth {
		boxWidth = boxSmallWidth;
		changing = false;
	}
	
} 

//show_debug_message(y);