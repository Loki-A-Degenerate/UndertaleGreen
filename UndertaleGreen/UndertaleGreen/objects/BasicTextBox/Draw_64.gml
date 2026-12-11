draw_sprite_stretched(box, frame, boxLeftX, boxTopY, boxWidth, boxHeight);

draw_set_colour(c_white);
draw_set_font(font);
var visibleText = string_copy(text[page], 1, floor(textIndex));
draw_text(boxLeftX + textMargin - asterickSpace, boxTopY + textSpaceY, "*");
draw_text_ext(boxLeftX + textMargin, boxTopY + textSpaceY, visibleText, textSpacing, textWidth);

// This is the most revolting code I have ever written.
// It writes an * per new line.
var lines = string_count("\n", text[page]);
if lines > 0 {
	var newLine1 = string_pos("\n", text[page]);
	var newLine2 = string_pos_ext("\n", text[page], newLine1 + 1);
	for (var i = 0; i < lines; i++) {
		var asterPos = ((newLine1 * font_get_size(font)) div textWidth);
		if newLine1 <= textIndex {
			draw_text(boxLeftX + textMargin - asterickSpace, boxTopY + textSpaceY + (textSpacing * (asterPos + 1)), "*");		
		}
		if lines > 1 {
			if newLine2 <= textIndex {
				draw_text(boxLeftX + textMargin - asterickSpace, boxTopY + textSpaceY + (textSpacing * (asterPos + 2)), "*");
			}
		}
	}
}