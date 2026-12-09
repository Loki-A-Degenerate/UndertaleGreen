prevTextIndex = textIndex;

pageNumber = array_length(text);
for (var p = 0; p < pageNumber; p++) {
	textLength[p] = string_length(text[p]);
}

if global.deselectButtonPressed {
	if textIndex < textLength[page] {
		textIndex = textLength[page]; // Skip text
	}
}

// Text typing
if textIndex < textLength[page] {
	textIndex += textSpeed;
	textIndex = clamp(textIndex, 0, textLength[page]);
}

// If text reaches the end
if textIndex >= textLength[page] {
	audio_stop_sound(textSound);
	// Next page
	if global.selectButtonPressed {
		if page <= pageNumber - 1 {
			page++;
			textIndex = 0;
		}
	}
	if page == pageNumber {
		endOfText = true;
		page = pageNumber - 1;
	}
}

show_debug_message(page <= pageNumber - 1);
show_debug_message(textIndex);

var currentChar = max(1, floor(textIndex));
var prevChar = max(1, floor(prevTextIndex));
var char = string_char_at(text[page], currentChar);

if currentChar > prevChar && char != " " {
	audio_stop_sound(textSound);
	audio_play_sound(textSound, 0, false);
}