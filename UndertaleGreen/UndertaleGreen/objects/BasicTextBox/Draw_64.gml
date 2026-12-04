draw_sprite_stretched(box, frame, boxLeftX, boxTopY, boxWidth, boxHeight);

draw_set_colour(c_white);
draw_set_font(font);
var visibleText = string_copy(text[page], 1, floor(textIndex));
draw_text(boxLeftX + textMargin - asterickSpace, boxTopY + textSpaceY, "*");
draw_text_ext(boxLeftX + textMargin, boxTopY + textSpaceY, visibleText, textSpacing, textWidth);

// This is the most revolting code I have ever written.
// It writes an * per new line.
var lines = string_count("\n", text[page]);
var newLine = string_pos("\n", visibleText);
var newLine45 = string_pos("\n", text[page]);
show_debug_message(newLine45);
for (var i = 0; i < lines; i++) {
	if newLine > 0 {
		var asterPos = ((newLine * font_get_size(font)) div textWidth) + 0;
		draw_text(boxLeftX + textMargin - asterickSpace, boxTopY + textSpaceY + (textSpacing * asterPos), "*");
	}	
}