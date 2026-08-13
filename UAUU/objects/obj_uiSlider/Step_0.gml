/*if (pvalue != value) {
 var scroll_value = ui_lerp_filter(value, minimum, maximum);
 var scroll_x = scroll_value * (__width - 16) + 8;

 cell.__x = scroll_x;
 pvalue = value;
 
 if (callback >= 0)
  script_execute(callback, id, value);
}
*/

if(pressed)
{
    var mouseloc = clamp(mouse_x-(__x+__parent.__x-__parent.__width/2),0,__width); 
    //show_debug_message(string(mouseloc) + "," + string(__x+__parent.__x-__parent.__width/2) + "," + string(mouse_x));
    cell.__x = mouseloc;
    
    value = 1 / __width * mouseloc;
    if (callback >= 0)
        script_execute(callback, id, value);
}

/* */
/*  */
