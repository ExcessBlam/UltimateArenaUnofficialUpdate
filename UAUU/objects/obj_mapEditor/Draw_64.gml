
if(overlayOn)
{
    draw_sprite_ext(overlayImage,0,round(window_get_width()*.5-256),round(window_get_height()*.5-232),1,1,0,c_white,1);
}

if(treeArray != 0)
{
    for(var i=0; i<array_height_2d(treeArray); i++)
    {
        var l = 0;
        var t = 0;
        var w = 7;
        if(treeArray[i,0] <= 2)
        {
            l = 3-treeArray[i,0];
            w = 7-l;
        }
        if(treeArray[i,0] >= 509)
            w = 7-(treeArray[i,0]-508);
        if(treeArray[i,1] <= 10)
            t = 12-treeArray[i,1];
        draw_sprite_part_ext(spr_tree,0,l,t,w,14-t,round(window_get_width()*.5-259)+treeArray[i,0]+l,round(window_get_height()*.5-244)+treeArray[i,1]+t,1,1,c_white,1);
    }
}

