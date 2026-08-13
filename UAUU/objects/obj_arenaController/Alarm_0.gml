event_timer--;

if(event_timer == 0 && !instance_exists(obj_arenaEvent))
{
    var event = floor(random(global.EVENT_COUNT));
    s = instance_create(0,0,obj_arenaEvent);
    s.event = event;
    s.alarm[0] = global.GAME_SPEED;
    global.event_count++;
    
    ini_open(global.EVENT[event]);
    s.description = ini_read_string("event","description","ERROR");
    s.name = ini_read_string("event","name","ERROR");
    
    var d1 = ini_read_real("event","death_percentage",0);
    var d2 = max(d1,ini_read_real("event","death_percentage_u",0));
    s.death_percentage = round(random_range(d1,d2));
    
    ini_close();
}

alarm[0] = global.GAME_SPEED;

