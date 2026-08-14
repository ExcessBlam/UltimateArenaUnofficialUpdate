if (pressed)
{
    sliderPos =  global.__zui_my  - __dy;
    if(sliderPos < 0)
    {
        sliderPos = 0;
        //pressed = false;
    }
    else if (sliderPos > __height/2 - 23)
    {
        sliderPos = __height/2 - 23;
        //pressed = false;
    }
}
with(zui_get_parent())
{
    
    if((__hover || other.__hover) && mouse_wheel_down())
    {
        other.sliderPos += 25;
    }
    else if((__hover || other.__hover) && mouse_wheel_up())
    {
        other.sliderPos -= 25;
    }
    
    if(other.sliderPos < 0)
    {
        other.sliderPos = 0;
        //pressed = false;
    }
    else if (other.sliderPos > other.__height/2 - 23)
    {
        other.sliderPos = other.__height/2 - 23;
        //pressed = false;
    }
    
    sliderPos = other.sliderPos;
}

