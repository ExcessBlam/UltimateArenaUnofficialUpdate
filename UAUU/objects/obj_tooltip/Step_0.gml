var off = (global.gs-1) * 150;

if(!setup)
{
    sx = mouse_x * global.gs + off;
    sy = mouse_y * global.gs;

    x = sx;
    y = sy;
    setup = true;
    visible = true;
}

if(abs(sx-(mouse_x* global.gs + off)) + abs(sy-mouse_y* global.gs) > 5)
    instance_destroy();

