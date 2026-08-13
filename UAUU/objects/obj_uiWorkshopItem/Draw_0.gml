
if(__hover)
{
    draw_set_color(make_color_rgb(30,30,30));
    draw_rectangle(x,y,x+299,y+119,0);
}
draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_text(x+10,y+10,string_hash_to_newline(name + "#Thumbs Up: " + string(votes) + "#Tags: " + tags));
draw_text(x+10,y+70,string_hash_to_newline("Date Created: " + string(dateCreated) + "#Date Last Updated: " + string(dateUpdated)));
//draw_text_ext(x+10,y+60,description,20,480);


