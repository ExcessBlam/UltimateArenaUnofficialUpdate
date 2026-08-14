exit;

if(alarm[0] == -1 && global.GAME_SPEED > 0)
    alarm[0] = global.GAME_SPEED;
    
if(!surface_exists(surf)) 
    surf = surface_create(512, 512);

    

if(!surface_exists(surf2))
    surf2 = surface_create(512,512);
    
surface_set_target(surf);
draw_clear_alpha(c_black,.5);

draw_set_color(c_white);
draw_circle(256, 256, radius, false);
draw_set_color(c_black);
surface_reset_target();    

surface_set_target(surf2);
draw_clear_alpha(c_black, 0);
draw_set_alpha(1);
draw_sprite(spr_caution,0,0,0);
// cut out the mask-surface from it:
draw_set_blend_mode(bm_subtract);
draw_surface(surf, 0, 0);
draw_set_blend_mode(bm_normal);
// finish and draw the clip-surface itself:
surface_reset_target();



