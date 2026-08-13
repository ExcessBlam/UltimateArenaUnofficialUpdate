if(q < global.fighters)
{
    if(global.DEATH_ARRAY[q] == 0)
    {
        per = random(100);
        if (per < death_percentage)
        {   
            var c = global.IDLIST[q];
            if(distance_to_object(c) < radius0)
            {
                with(c)
                {
                    global.deathCause[fighterID] = "Death by arena event";
                    drop_items();
                    instance_destroy();
                }
                global.event_kills++;    
                update_create(update_get_event_text(event,q),q,1)
            }
        }
    }
}
else if (alarm[1] == -1)
{
    alarm[1] = 60*15;
}


q++;
alarm[0] = global.GAME_SPEED * 3;

