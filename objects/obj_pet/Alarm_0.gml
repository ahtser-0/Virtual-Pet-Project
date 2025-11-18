if sprite_index = Pet_cleaning{
	audio_play_sound(snd_cleaning, 10, false);
} else {
	audio_stop_sound(snd_cleaning);
}

if sprite_index = Pet_eating{
	audio_play_sound(snd_eating, 10, false);
} else {
	audio_stop_sound(snd_eating);
}