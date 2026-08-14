if (device_mouse_x_to_gui(0) > __dx && device_mouse_x_to_gui(0) < __dx + 24) 
    if (device_mouse_y_to_gui(0) > __dy && device_mouse_y_to_gui(0) < __dy + 24) 
        type = 1;
    else
        type = 0;
else
    type = 0;

