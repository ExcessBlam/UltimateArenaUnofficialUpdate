if(click_mode == 0)
{

if(pressed){

    if(zui_get_hover()){
        if(length > 0){
            var mouseloc = global.__zui_my - __dy;
            for(i=0;i<length;i++){
                if (ypos[i] <= mouseloc && mouseloc < ypos[i] + 16)
                {
                    sID = i;
                    break;
                }
            }
            if (callback >= 0 && mouseloc < ypos[length-1]+16){
                if(type == 1){
                    if(global.__zui_mx - __dx <= 15){
                        if(sID != -1)
                            selected[sID] = !selected[sID];
                    }
                }
                script_execute(callback, id);
            }
        }
    }
}
}

if (pressed) 
 pressed = 0;

