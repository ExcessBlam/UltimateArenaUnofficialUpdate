if(other.owner != fighterID)
{
    if(alarm[0] == 1)
    {
        other.triggered = true;
        HP-=50;
        if(HP<0)
        {
            if(instance_exists(other.owner) && other.owner.object_index == obj_fighter)
            {
                with(other.owner)
                    XP+=5;
            }
            update_m_create(update_get_multichar_text("die_trap",fighterID,other.owner,0,0),other.owner,fighterID,0,0,1);
            
            with(global.IDLIST[other.owner])
                kills++;
            global.deathCause[fighterID] = "Killed by "+global.NAMES[other.owner]+"'s trap";
            instance_destroy();
        }
    }
}

