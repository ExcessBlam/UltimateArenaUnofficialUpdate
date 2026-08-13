if (sp == 1)
    x-=global.scrollspeed1;
else if (sp == 2)
    x-=global.scrollspeed2
    
if(x < 0-length)
    instance_destroy();

