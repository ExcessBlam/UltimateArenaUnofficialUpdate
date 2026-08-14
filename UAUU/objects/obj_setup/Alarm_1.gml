/// @description scaling fix

var scale = max(1,window_get_height() div 720);

global.gs = scale;
show_debug_message("Set scale to " + string(scale));

if(window_get_fullscreen())
{
    var offset = ((SW - (scale * 1280)) / scale);

    room_set_width(room,SW/scale)
    room_set_height(room,SH/scale) 
    global.WSCALE = SW / scale;
    global.HSCALE = SH / scale;
    display_set_gui_maximise();

    with(obj_uiMain)
        zui_set_size(WW,WH);
}

