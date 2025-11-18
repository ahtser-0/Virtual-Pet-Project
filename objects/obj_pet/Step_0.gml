/* Based on the variables created 
in the Create Event, in step event 
the needs will be decreased and this 
is by 250 - 0.1, as the needs has been 
assigned 250 points on create event. */

need1 += -0.1;
need2 += -0.1;
need3 += -0.1;

/* In this if statement, if the need1 
is smaller than 200 then the sprite will 
change to Pet_sad which means that another 
sprite will show. */
if need1 < 200
{
	sprite_index = Pet_sad;
}

if need2 < 150
{
	sprite_index = Pet_need_clean;
}

if need3 < 100
{
	sprite_index = Pet_need_food;
}

/* In this if statement, when all the needs 
are equal to 0 the room will change to rm_gameOver 
to show that the game has been finished or the game
has been over. Furthermore, the audio that is played 
in the background will also stop as the room changes.*/
if need1 == 0 or need2 == 0 or need3 == 0
{
	room_goto(rm_gameOver);
	audio_sound_gain(snd_background, 0, 0);
}

 /*In this if statement, it checks the current 
 sprite that is present in the game and based on 
 that certain audio is stopped. For example while 
 playing the game if the Pet_need_food sprite is 
 present then the audio that is played stops, whether 
 it’s snd_cleaning or snd_happy. However, if the Pet_
 need_food sprite isn’t present then the else if statement 
 will run because if the first statement isn’t present then
 it changes to the second one to check whether the variable 
 is present or not. So, the else if statement will check if Pet
 _sad is present or not and if it’s present then the snd_cleaning 
 and snd_eating audio will stop running and this applies to the other 
 else if statement. It will check Pet_need_clean and based on that the 
 snd_eating and snd_happy audio will stop playing. */

if sprite_index = Pet_need_food{
	audio_stop_sound(snd_cleaning);
	audio_stop_sound(snd_happy);
}

else if sprite_index = Pet_sad{
	audio_stop_sound(snd_cleaning);
	audio_stop_sound(snd_eating);
}

else if sprite_index = Pet_need_clean{
	audio_stop_sound(snd_eating);
	audio_stop_sound(snd_happy);
}
/*This statement follows the same rule as above, 
where it will check which sprite is currently present 
and the certain audio will stop playing. 
*/
if sprite_index = Pet_eating{
	audio_stop_sound(snd_cleaning);
	audio_stop_sound(snd_happy);
}

else if sprite_index = Pet_playing{
	audio_stop_sound(snd_cleaning);
	audio_stop_sound(snd_eating);
}

else if sprite_index = Pet_cleaning{
	audio_stop_sound(snd_eating);
	audio_stop_sound(snd_happy);
}