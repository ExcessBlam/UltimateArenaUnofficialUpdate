draw_set_color(color);

if (type == 0 || type == 4)
{
    if (!sprite_exists(image))
        exit;
}
else if (type == 1)
{
    if (!background_exists(image))
        exit;
}
else if (type == 2)
{
    if (!surface_exists(image))
        exit;
}
    
if (type == 0)
{
    draw_sprite_ext(image,imgFrame,0,0,scale,scale,0,color,alpha);
}
else if (type == 1)
{
    draw_background_ext(image,0,0,scale,scale,0,color,alpha);
}
else if (type == 2 && width == 0)
{
    if(surface_exists(image))
        draw_surface_ext(image,0,0,scale,scale,0,color,alpha);
}
else if (type == 2)
{
    if(surface_exists(image))
        draw_surface_part(image,left,top,width,height,0,0);
}
else if (type == 3)
{
    draw_rectangle_colour(0,0,width,height,color,color,color,color,0);
}
else if(type == 4)
{
    texture_set_interpolation(1);
    draw_sprite_ext(image,imgFrame,0,0,scale,scale,0,color,alpha);
    texture_set_interpolation(0);
}

imgFrame += imgSpeed;

if(callback >= 0)
    script_execute(callback, id);

