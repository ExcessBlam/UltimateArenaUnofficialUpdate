global.IDselected = -1;
global.creator = -1;
overlayImage = spr_blankMap;
overlayOn = false;
cursorType = 0;
cursorSize = 0;
treeArray = 0;
mapGrid = ds_grid_create(512,512);
ds_grid_clear(mapGrid,2);

green  = make_color_rgb( 96, 110, 55);
blue   = make_color_rgb( 52, 76,139);
yellow = make_color_rgb(222, 196,104);
brown1 = make_color_rgb(113, 107, 97);
brown2 = make_color_rgb(84, 68, 48);
brown3 = make_color_rgb( 74,  90, 48);
hColor = c_black;

mapeditSurf = surface_create(512,512);
surface_set_target(mapeditSurf);
draw_clear_alpha(c_black,1);
surface_reset_target();

colorSurf = surface_create(512,512);
surface_set_target(colorSurf);
draw_clear_alpha(green,1);
surface_reset_target();

with(zui_main())
{
    with(zui_create(0, 0, obj_uiWindow))
    {
        zui_set_anchor(0, 0);
        zui_set_size(260, window_get_height());
        zui_set_position(0, 0);
        wID = "Map List";
        with(zui_create(0, 0, obj_uiWindowCaption))
            caption = "Maps (Click to edit)";
            
        with(zui_create(0, 24, obj_uiListbox))
        {
            zui_set_anchor(0, 0);
            zui_set_size(window_get_width()/5, window_get_height()-64);
            callback = mapedit_ui;
            initialize_listbox(global.MAPS,0,global.MAP_COUNT-1);
            with(zui_create(0, 0, obj_uiListboxScroll)){}
        }
        with (zui_create(5, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0,0);
            zui_set_size(120, 30);
            caption = "Delete Map";
            callback = mapedit_ui;
            bID = 1;
            type = 2;
        }
        
        with (zui_create(__width - 129, __height - 35, obj_uiButton)) 
        {
            zui_set_anchor(0,0);
            zui_set_size(124, 30);
            caption = "Go Back";
            callback = mapedit_ui;
            bID = 0;
        }
        
    }
    create_window_mapedit();
}





