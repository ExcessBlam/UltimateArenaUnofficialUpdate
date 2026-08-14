var WS = WW;
var HS = WH;

draw_set_font(font_board);draw_set_valign(fa_top);
draw_set_halign(fa_left);
draw_rectangle_colour(0,HS-41,WS,HS-21,c_dkgray,c_dkgray,c_0,c_0,0);
draw_line_colour(0,HS-40,WS,HS-40,c_1,c_1);
draw_rectangle_colour(0,HS-20,WS,HS-1,c_dkgray,c_dkgray,c_0,c_0,0);

with(obj_scrollingText)
    event_user(0);
    
draw_set_alpha(.8);
for(i=0;i<21;i++)
{
    draw_line_colour(0,HS-2*i,WS,HS-2*i,c_0,c_0);
}
draw_set_alpha(1);

