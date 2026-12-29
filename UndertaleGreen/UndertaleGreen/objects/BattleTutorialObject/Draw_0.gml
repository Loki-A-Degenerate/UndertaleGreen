var centX = boxCentreX - boxWidth * 0.5;
draw_sprite_stretched(box, frame, centX, boxTopY, boxWidth, boxHeight);

draw_set_font(UndertaleMarsFont);
draw_sprite(HPWordSprite, 0, HPWordX, HPWordY);
draw_sprite_stretched(HPEmptySprite, 0, HPBoxX, HPBoxY, maxHP * 1.25, 21);
draw_sprite_stretched(HPFullSprite, 0, HPBoxX, HPBoxY, global.hp * 1.25, 21);
draw_text(HPBoxX + maxHP * 1.25 + 15, bottomTextY, string(global.hp) + " / " + string(maxHP));