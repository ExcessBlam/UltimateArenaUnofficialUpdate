keyboard_string = "";

if(overlayImage != spr_blankMap)
    sprite_delete(overlayImage);
    
if(surface_exists(mapeditSurf))
    surface_free(mapeditSurf);
    
if(ds_exists(mapGrid,ds_type_grid))
    ds_grid_destroy(mapGrid);

