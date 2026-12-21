event_inherited();

if monsterSelect {
	for (var i = 0; i < array_length(global.monsterEncounter); i++) {
		if global.monsterEncounter[i] == undefined {
			break;			
		} else {
			if global.monsterEncounter[i].sparable {
				draw_set_colour(c_yellow);
			} else {
				draw_set_colour(c_white);
			}
			draw_text(textFirstMonsterSelectX, textFirstMonsterSelectY, "* " + global.monsterEncounter[i].name); 
		}
	}
} else {
	for (var i = 0; i < 4; i++;) {
		text[i] = global.monsterEncounter[selectedY].acts[i];
	}
	draw_text(textFirstX, textFirstY, text[0]);
	draw_text(textLastX, textFirstY, text[1]);
	draw_text(textFirstX, textLastY, text[2]);
	draw_text(textLastX, textLastY, text[3]);
}
draw_sprite(soul, 0, soulX, soulY);
draw_set_colour(c_white);