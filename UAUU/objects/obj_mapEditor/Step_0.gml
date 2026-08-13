/// @description Map Editing

if(mouse_check_button(mb_left)){
if(mouse_x > round(window_get_width()*.5-257) && mouse_x < round(window_get_width()*.5+256)){
if(mouse_y > round(window_get_height()*.5-233) && mouse_y < round(window_get_height()*.5+280)){
    var xx = round((mouse_x-round(window_get_width()*.5-255)));
    var yy = round((mouse_y-round(window_get_height()*.5-231)));
    var tx = mouse_x-(round(window_get_width()*.5-256));
    var ty = mouse_y-(round(window_get_height()*.5-232));
    show_debug_message(string(xx)+","+string(yy)+","+string(tx)+","+string(ty));
    
    switch(cursorType){
        case 0:
        case 1:
        case 2:
        case 3:
        case 4:
        case 5:
            draw_circle_center(xx,yy,cursorSize,hColor);
            break;
        case 6:
            if(mouse_check_button_pressed(mb_left)){
                if(array_height_2d(treeArray) < 30){
                    treeArray[array_height_2d(treeArray),0] = tx;
                    treeArray[array_height_2d(treeArray)-1,1] = ty;
                }
                with(obj_uiLabel){
                    if(lID == 1)
                        caption = string(array_height_2d(obj_mapEditor.treeArray))+"/30 Trees";
                }
            }
            break;
    }

    
}
}
}

