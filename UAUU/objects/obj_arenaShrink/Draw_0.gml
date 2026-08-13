draw_set_color(col[cur]);
draw_set_alpha(1);
draw_circle(x,y,radius,1);
draw_circle(x,y,radius-.5,1);
draw_circle(x,y,radius+.5,1);
draw_set_color(c_white);
draw_set_alpha(.5);
if(global.mapSelected == -1)
    draw_surface(surf2,0,0);
draw_set_alpha(1);

