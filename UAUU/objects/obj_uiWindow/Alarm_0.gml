//Hack to fix bad gamemaker code;
with(obj_uiWindowCaption)
{
    if(zui_get_parent() == other)
        caption = other.wID;
}

