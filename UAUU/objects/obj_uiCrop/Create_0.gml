color = $ffffff;
image = 0;
alpha = 1;
type = 0;
scale = 1;
width = 0;
height = 0;
left = 0;
top = 0;
callback = -1;
iID = -1;
imgFrame = 0;
imgSpeed = 0;
spr = sprite_add(global.sprFile,0,0,0,0,0);

mx_prev = mouse_x;
my_prev = mouse_y;

if(global.sprFile == "")
{
    instance_destroy()
}
else
{
    sprW = sprite_get_width(spr);
    sprH = sprite_get_height(spr);
    sprWW = round((sprW * .025)/2);
    sprHH = round((sprH * .025)/2);
    
    sprX = -floor(sprW / 2);
    sprY = -floor(sprH / 2);
    sprS = 1;
}

