if(global.GAME_SPEED < 1)
    exit;
if(grabbed || falling)
{
    if(instance_exists(global.mapwindow) && grabbed)
    {
        if(global.mapwindow.__hover == 1)
        {
            var xPos = (global.__zui_mx-global.mapwindow.__x);
            var yPos = (global.__zui_my-global.mapwindow.__y);
            
            xPos *= (720/(global.HSCALE*(1)));
            yPos *= (440/(global.HSCALE*(440/720)));
            yPos -= 20
            x = xPos;
            y = yPos;
        }
    }
    else if(falling)
    {
        y += yspeed;
        x += xspeed;
        
        if(y > ySave)
        {
            if(yspeed > 6)
            {
                touched = true;
                instance_destroy();
            }
            else    
            {
                update_create(update_get_text("dya_live",fighterID),fighterID,0);
                xspeed = random_range(.5,1);
                falling = false;
                grabbed = false;
            }
        }
        
        yspeed += (9.8 / 60);
    }
    else
    {
        grabbed = false;
        y = ySave
    }
}
else
{
    yspeed = 0;
    x += xspeed;
    if(x > 770 - (440 - ySave) * 2)
    {
        with(obj_dya)
            arenaHealth -= 10;
        touched = false
        update_create(update_get_text("dya_attack",fighterID),fighterID,1);
        instance_destroy();
    }
}

if(irandom(10000) == 1)
    update_create(update_get_text("think",fID),fID,0);

