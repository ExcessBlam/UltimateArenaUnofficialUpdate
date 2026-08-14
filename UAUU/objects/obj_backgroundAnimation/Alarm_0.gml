/// @description emitter reset
part_emitter_region(Sname,emitter1,0,window_get_width(),0,0,1,0);

var amt = min(window_get_width() div 1280, 1) * 5;

part_emitter_stream(Sname,emitter1,particle1,amt);


var i = 0;
var maxi = 600;

while(true)
{
    part_system_update(Sname);
    i++
    
    if(i == maxi)
        break;
}

