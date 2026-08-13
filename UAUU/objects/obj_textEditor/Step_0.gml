if(global.IDselected == 0){
    with(obj_uiButton){
        if(bID == 1 || bID == 4 || bID == 5)
            zui_set_visible(0);
    }
    with(obj_uiField){
        if(fID == 0)
            zui_set_visible(0);
    }
}
else{
    with(obj_uiButton){
        if(bID == 1 || bID == 4 || bID == 5)
            zui_set_visible(1);
    }
    with(obj_uiField){
        if(fID == 0)
            zui_set_visible(1);
    }
}

