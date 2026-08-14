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
	var track_left = __dx - __ax * __sx;
	var mouseloc = clamp(global.__zui_mx - track_left, 0, __width);

	cell.__x = mouseloc;
	value = mouseloc / __width;

	if (callback >= 0)
	{
	    script_execute(callback, id, value);
	}

}

/* */
/*  */
