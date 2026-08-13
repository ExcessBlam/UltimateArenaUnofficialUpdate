if(other.owner != fighterID)
{
    if(alarm[0] == 1)
    {
        var t = floor(random(25));
        if(other.owner == -1)
        {
            if (t < 25-(SKILL+LUCK))
            {
                other.triggered = true;
                global.deathCause[fighterID] = "Death by land mine";
                update_create(update_get_text("die_mine",fighterID),fighterID,1);
                global.LANDMINE_KILLS++;
                instance_destroy();
            }
            else
            {
                update_create(update_get_text("disarm_mine",fighterID),fighterID,0);
                with(other)
                    instance_destroy();
                XP+=3;
                INV[0]++;
            }
        }
        else
        {
            if (t < 25-(SKILL+LUCK))
            {
                if(instance_exists(global.IDLIST[other.owner]))
                {
                    with(global.IDLIST[other.owner])
                        XP+=5;
                }
                other.triggered = true;
                global.deathCause[fighterID] = "Killed by "+global.NAMES[other.owner]+"'s land mine";
                update_m_create(update_get_multichar_text("die_mine_m",fighterID,other.owner,0,0),other.owner,fighterID,0,0,1);
                with(global.IDLIST[other.owner])
                    kills++;
                
                global.LANDMINE_KILLS++;
                instance_destroy();
            }
            else
            {
                update_create(update_get_text("disarm_mine",fighterID),fighterID,0);
                with(other)
                    instance_destroy();
                XP+=3;
                INV[0]++;
                
            }
        }
    }
}

