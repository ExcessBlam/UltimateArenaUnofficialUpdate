//activate on click
if(mouse_check_button_released(mb_left)){
    if(zui_get_hover()){
        active = true;
        keyboard_string = content;
    }
    else
        active = false;
}

