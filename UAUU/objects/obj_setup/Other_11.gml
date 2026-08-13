var scale = max(1,GUIH div 720);



if(window_get_fullscreen())
{
    var offset = ((SW - (scale * 1280)) / scale);

    room_set_width(room,SW/scale)
    room_set_height(room,SH/scale) 
    global.WSCALE = SW / scale;
    global.HSCALE = SH / scale;
    //display_set_gui_maximise(); 
    //display_set_gui_maximise(scale, scale, offset, 0);

}
else
{
    room_set_width(room,1280)
    room_set_height(room,720)
    global.WSCALE = 1280;
    global.HSCALE = 720;
    
    display_set_gui_size(global.WSCALE,global.HSCALE);
}

global.gs = scale;
alarm[1] = 2;
 
with(obj_backgroundAnimation)
{
    alarm[0] = 2;
}

with(obj_titleMenu)
    event_user(0);

