surf = surface_create(128,128);

surface_set_target(surf);
draw_clear_alpha(0,0);
draw_sprite_ext(spr,0,64+sprX,64+sprY,sprS,sprS,0,c_white,1);
surface_reset_target();

if(obj_fighterEditor.newImage != spr_defaultFighterImage)
sprite_delete(obj_fighterEditor.newImage);
obj_fighterEditor.newImage = sprite_create_from_surface(surf,0,0,128,128,0,0,0,0);

with(obj_uiImage)
    if(iID == 2)
        image = obj_fighterEditor.newImage;

surface_free(surf);

