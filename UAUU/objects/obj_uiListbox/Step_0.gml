if(click_mode == 1)
{

if (pressed) {
 
 if (zui_get_hover()) {
 
    var mouseloc = mouse_y - __dy;
    for(i=0;i<length;i++)
    {
        if (ypos[i] < mouseloc && mouseloc < ypos[i] + 16)
        {
            sID = i;
            break;
        }
    }
    
  if (callback >= 0 && mouseloc < ypos[length-1]+16)
   script_execute(callback, id);
 }
}
}



