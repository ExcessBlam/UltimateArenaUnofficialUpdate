if (y != currentPos * 74)
   y += (74/4);  

//Limit Updates Backlog to 100
if (y > 7400)
    instance_destroy();
    
var px = 314;
var py = y + 60;
var scr = 0;

with(obj_uiWindow)
{
    if(wID == "Updates")
    {
        if(zui_get_hover())
            with(obj_arenaController)
                scr = updateScroll;

        px += __x - (__width / 2);
        py += __y - (__height / 2) + 20 - scr;
    }
}

if(mouse_check_button_pressed(mb_left) && py < 1850)
{
    //Screenshot Update
    if(point_in_rectangle(mouse_x,mouse_y,px,py,px+14,py+14))
    {
        var file = get_save_filename("Screenshot|*.png", "pic.png");
        if(file != "")
        {
            var picSurf = surface_create(390,74);
            surface_set_target(picSurf);
            draw_sprite(spr_updateBox,1,0,0);
            
            texture_set_interpolation(1);
            if(fighters == 1)
            {
                draw_sprite_stretched(image1,imgFrame,5,5,64,64);
                if(dead > 0)
                    draw_sprite_stretched(spr_deadX,1,5,5,64,64);
            }
            else if(fighters == 4)
            {
                draw_sprite_stretched(image1,1,5,5,32,32);
                if (image2 != global.IMAGES[0])
                    draw_sprite_stretched(image2,1,37,37,32,32);
                if (image3 != global.IMAGES[0])
                    draw_sprite_stretched(image3,1,37,5,32,32);
                if (image4 != global.IMAGES[0])
                    draw_sprite_stretched(image4,1,5,37,32,32);
                if (dead > 0)
                    draw_sprite_stretched(spr_deadX,1,37,37,32,32);
            }
            texture_set_interpolation(0);
            
            draw_text_ext(75,5,string_hash_to_newline(text),14,305);
            draw_text(338,59,string_hash_to_newline(time));
            surface_reset_target();
            surface_save(picSurf,file);
            surface_free(picSurf);
        }
    }
}

imgFrame += imgSpeed;
for(var i = 0;i <4;i++)
    iFrm[i] += iSpd[i];

