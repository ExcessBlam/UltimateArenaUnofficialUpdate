/*draw_set_color(color);

if(!sprite_exists(image))
    exit;
    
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
    script_execute(callback, id);*/
    
if(keyboard_check(ord("A")))
    sprX--;
if(keyboard_check(ord("D")))
    sprX++;
if(keyboard_check(ord("W")))
    sprY--;
if(keyboard_check(ord("S")))
    sprY++;
    
if(mouse_check_button(mb_left))
{
    sprX += mouse_x - mx_prev;
    sprY += mouse_y - my_prev;
}

if(mouse_wheel_up())
{
    sprS = clamp(sprS - .025,.025,25)
    sprX += sprWW;
    sprY += sprHH;
}
if(mouse_wheel_down())
{
    sprS = clamp(sprS + .025,.025,25)
    sprX -= sprWW;
    sprY -= sprHH;
}

draw_sprite_ext(spr,0,sprX,sprY,sprS,sprS,0,c_white,1);
draw_sprite(spr_crop,0,0,0);


mx_prev = mouse_x;
my_prev = mouse_y;

/* */
/*  */
