if(window_get_fullscreen())
{
    texture_set_interpolation(1);
    var sc = window_get_height() div 720;
    var offset = (window_get_width() - (1280 * sc)) / 2;
    
    
    draw_surface_stretched(winSurf,offset,0,1280*sc,720*sc);
    texture_set_interpolation(0);
}
else
{
    draw_surface(winSurf,0,0);
}

