draw_self();

draw_set_colour(c_black);
draw_set_font(font);
var visibleText = string_copy(text[page], 1, floor(textIndex));
draw_text_ext(x + leftTextStart, y + topTextStart, visibleText, textSpacing, textWidth);

draw_set_colour(c_white);