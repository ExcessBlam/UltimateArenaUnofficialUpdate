var WS = global.WSCALE;
var HS = global.HSCALE;


s1l = 0; s2l = 0;
s1l = string_length(global.DEATH_STRING)*12;
s2l = string_length(global.KILL_STRING)*12;

if(s1c > s1p-1 || start)
{
    var c = instance_create(WW,WH-40,obj_scrollingText);
    c.text = global.DEATH_STRING;
    c.color = make_color_rgb(40,80,255);//make_color_rgb(0,228,228);
    c.length = s1l;
    c.sp = 1;
    s1c = 0;
    s1p = s1l;
}
else
{
    s1c+=global.scrollspeed1;
}

if (s2c > s2p-1 || start)
{
    var c = instance_create(WW,WH-19,obj_scrollingText);
    c.text = global.KILL_STRING;
    c.color = c_red;
    c.length = s2l;
    c.sp = 2;
    s2c = 0;
    start = false;
    s2p = s2l;
}
else
{
    s2c+=global.scrollspeed2;
}

with(obj_scrollingText)
    event_user(1);

