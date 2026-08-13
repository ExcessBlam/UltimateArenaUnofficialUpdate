var hv = 0;
with(global.mapwindow)
    hv = __hover;

if(hv)
{
    var xPos = (global.__zui_mx-global.mapwindow.__x);
    var yPos = (global.__zui_my-global.mapwindow.__y);
    
    xPos *= (512/(global.HSCALE*(512/720)));
    yPos *= (512/(global.HSCALE*(512/720)));
    
    yPos -= 24;
    
    if(!event)
    {
        if(image == spr_landmine)
        {
            instance_create(xPos,yPos,obj_landmine);
        }
        else if(image == spr_itemBag)
        {
            var e = instance_create(xPos,yPos,obj_itemBag);
            for(var i=19; i>-1; i--)
                e.INV[i] = 0;
            e.INV[2] = 2;
            e.INV[3] = 2;
            if(irandom(1))
            {
                e.INV[4] = 1;
                e.wspearid = instance_create(-100,-100,obj_woodSpear);
            }
            else
                e.wspearid = 0;
            if(irandom(1))
            {
                e.INV[5] = 1;
                e.sspearid = instance_create(-100,-100,obj_steelSpear);
            }
            else
                e.sspearid = 0;
            if(irandom(1))
            {
                e.INV[6] = 1;
                e.wbowid = instance_create(-100,-100,obj_woodBow);
            }
            else
                e.wbowid = 0;
            if(irandom(1))
            {
                e.INV[7] = 1;
                e.sbowid = instance_create(-100,-100,obj_steelBow);
            }
            else
                e.sbowid = 0;
        }
    }
    else
    {
        with(instance_create(0,0,obj_arenaEvent))
        {
            x = xPos;
            y = yPos;
            event = floor(random(global.EVENT_COUNT));
            if(other.evOverride > -1)
                event = other.evOverride;
            alarm[0] = global.GAME_SPEED;
            global.event_count++;
            
            ini_open(global.EVENT[event]);
            description = ini_read_string("event","description","ERROR");
            name = ini_read_string("event","name","ERROR");
            var d1 = ini_read_real("event","death_percentage",0);
            var d2 = max(d1,ini_read_real("event","death_percentage_u",0));
            death_percentage = round(random_range(d1,d2));
            ini_close();
        }
    }
    audio_play_sound(snd_blip,0,0);
    instance_destroy();
}


