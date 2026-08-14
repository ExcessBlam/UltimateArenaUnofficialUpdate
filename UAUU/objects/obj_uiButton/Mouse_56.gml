if(pressed) 
{
    pressed = 0;
    if(zui_get_hover()) 
    {
        audio_play_sound(snd_blip,0,0);
        if(callback >= 0)
            script_execute(callback, id);
    }
}

