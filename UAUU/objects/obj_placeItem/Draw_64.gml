if(event)
{
    radius += 3;
    if(radius > global.eventRadius)
        radius = 0;
    draw_set_color(c_red);
    draw_set_alpha(1);
    draw_circle(global.__zui_mx,global.__zui_my,global.eventRadius,1);
    draw_set_alpha(.1);
    draw_circle(global.__zui_mx,global.__zui_my,global.eventRadius,0);
    draw_set_alpha(.5);
    draw_circle(global.__zui_mx,global.__zui_my,radius,1);
    draw_set_alpha(1);
}
else
{
    draw_sprite(image,0,global.__zui_mx,global.__zui_my);
}

