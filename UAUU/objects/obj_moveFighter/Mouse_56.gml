if(instance_exists(global.mapwindow))
{
    if(global.mapwindow.__hover)
    {
        var xPos = (global.__zui_mx-global.mapwindow.__x);
        var yPos = (global.__zui_my-global.mapwindow.__y);
        
        xPos *= (512/(global.HSCALE*(512/720)));
        yPos *= (512/(global.HSCALE*(512/720)));
        
        yPos -= 24;
        
        with(fighter)
        {
            x = xPos;
            y = yPos;
        }
        audio_play_sound(snd_blip,0,0);
        instance_destroy();
    }
}


