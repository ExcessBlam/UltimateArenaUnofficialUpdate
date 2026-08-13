
surface_set_target(colSurf);
draw_clear_alpha(c_black,1);

var g = 1;
with(obj_arenaController)
{
    if(mapColor != noone)
    {
        draw_sprite_ext(mapColor,0,0,512,1,1,90,c_white,1);
        g = 0;
    }
}

if(g)
    draw_surface_ext(global.mapsurf,0,512,1,1,90,c_white,1);
        
        
        
draw_set_colour_write_enable(1,1,1,0);

with(obj_deadLocation)
{
    var cx = floor(clamp(y,0,511));
    var cy = floor(clamp(512-x,0,511));
    draw_sprite(sprite_index,0,cx,cy);
}
    
    
with(obj_landmine)
{
    var cx = floor(clamp(y,0,511));
    var cy = floor(clamp(512-x,0,511));
    draw_sprite(sprite_index,0,cx,cy);
}
    

with(obj_arenaShrink)
    event_perform(ev_draw,0);
    
with(obj_arenaEvent)
{
    draw_set_color(c_red);
    draw_set_alpha(1);
    draw_circle(x,y,radius0,1);
    draw_set_alpha(.1);
    draw_circle(x,y,radius0,0);
    draw_set_alpha(.5);
    draw_circle(x,y,radius1,1);
    draw_set_alpha(1);
}
    
draw_set_alpha(dif(global.TIME_HOURS,12)*.02);
draw_rectangle_colour(1,1,511,511,c_navy,c_navy,c_navy,c_navy,false);
draw_set_colour_write_enable(1,1,1,1);
draw_set_alpha(1);
surface_reset_target();
texture = surface_get_texture(colSurf);

