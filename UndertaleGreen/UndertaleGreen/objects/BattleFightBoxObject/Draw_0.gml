event_inherited();

if monsterSelect {
	for (var i = 0; i < array_length(global.monsterEncounter); i++) {
		var monster = global.monsterEncounter[i];
		if monster == undefined {
			break;			
		} else {
			if monster.sparable {
				draw_set_colour(c_yellow);
			} else {
				draw_set_colour(c_white);
			}
			draw_text(textFirstMonsterSelectX, textFirstMonsterSelectY, "* " + monster.name);
			
			// Monster health bar
			var width = string_length(monster.name) * 16;
			var lineHeight = 32;
			draw_sprite(HpEmptyMonsterSprite, 0, width + 190, 280 + (i * lineHeight));
			draw_sprite_stretched(HPFullMonsterSprite, 0, width + 190, 280 + (i * lineHeight), 101 * (monster.hp / monster.maxHp), 17);
		}
	}
	draw_sprite(soul, 0, soulX, soulY);
}




//draw_text(textFirstX, textFirstY, text[0]);
//draw_text(textLastX, textFirstY, text[1]);
//draw_text(textFirstX, textLastY, text[2]);
//draw_text(textLastX, textLastY, text[3]);
