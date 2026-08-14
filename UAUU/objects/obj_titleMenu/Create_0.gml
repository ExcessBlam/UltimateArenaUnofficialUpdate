draw_set_font(font0);
draw_set_color(c_white);

hue = 0;

if(audio_is_playing(snd_outdoor_ambient))
{
    audio_stop_sound(snd_outdoor_ambient);
    audio_stop_sound(snd_outdoor_ambient2);
}

event_user(0);

lmx = 0;
lmy = 0;
logo_timer = 0;
logo_x = irandom(GUIW-700);
logo_y = irandom(GUIH-352);
logo_xv = choose(true,false);
logo_yv = choose(true,false);
logo_col = make_color_hsv(random(255),255,255);


