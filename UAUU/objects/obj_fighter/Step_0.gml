frames = global.extraFrames + 1;

if (alarm[0] == -1 && global.GAME_SPEED > 0)
    alarm[0] = global.GAME_SPEED;

//check if on water
if(alarm[0] == 1)
{
    var rx = clamp(round(x/2),0,255);
    var ry = clamp(round(x/2),0,255);

    if(global.grid[rx,ry] == 0)
        water = 1;
}

///3D Stuff

if(cameraFollow)
{
    var cx1 = floor(clamp(y,0,511));
    var cy1 = floor(clamp(512-x,0,511));
    var cz1 = buffer_get_height(obj_maptest.hBuff,cx1,cy1) * 128 / 255;
    
    with(obj_mapcamera)
    {
        followFighter = other.id;
        followFighterId = other.fighterID;
        
        cx = cx1;
        cy = cy1;
        cz = cz1;
    }
}

surface_set_target(fighterSurf)

draw_clear_alpha(0,0);
if(global.SPRITES[fighterID,0] != spr_fighter)
    {
        var di = round(DIR / 90)*90;
        if(di == 0 || di == 360)
        {
            if(global.SPRITES[fighterID,3] == global.SPRITES[fighterID,2])
                draw_sprite_ext(global.SPRITES[fighterID,3] ,0,16,32,-1,1,0,c_white,1);
            else
                draw_sprite_ext(global.SPRITES[fighterID,3] ,0,16,32,1,1,0,c_white,1);
        }
        else if(di == 90)
            draw_sprite_ext(global.SPRITES[fighterID,1] ,0,16,32,1,1,0,c_white,1);
        else if(di == 180)
            draw_sprite_ext(global.SPRITES[fighterID,2] ,0,16,32,1,1,0,c_white,1);
        else if(di == 270)
            draw_sprite_ext(global.SPRITES[fighterID,0] ,0,16,32,1,1,0,c_white,1);
        
        
    }
    else
        draw_sprite_ext(spr_fighter,INSANE,16,32,1,1,0,color,1);
surface_reset_target();
texture = surface_get_texture(fighterSurf);


if(bufferReady)
{
    surface_set_target(imageSurf);
    texture_set_interpolation(1);
    draw_sprite_stretched(global.IMAGES[fighterID],0,32,0,64,64);
    var cl = c_lime;
    if(HP < 15)
        cl = c_red;
    else if(HP < 40)
        cl = c_orange
    
    draw_sprite_ext(spr_pointer,0,32,64,1,1,0,cl,1);
    texture_set_interpolation(0);
    surface_reset_target();
    tex2 = surface_get_texture(imageSurf);
}

