
place[global.fighters+1] = 0;
place[10] = 0;

for(var i = 1;i < global.fighters+1;i++)
{
    if(global.DEATH_ARRAY[i] == 0)
    {
        winner = global.NAMES[i];
        global.fighter_place[1] = i;
    }
}

global.SAVE_SPEED = global.GAME_SPEED;
global.GAME_SPEED = 0;
global.scrollspeed1 = 0;
global.scrollspeed2 = 0;

Sname = part_system_create()

particle1 = part_type_create();
part_type_shape(particle1,pt_shape_square);
part_type_size(particle1,0.01,0.10,0,0.05);
part_type_scale(particle1,1,1);
part_type_color1(particle1,16711680);
part_type_alpha3(particle1,1,1,0);
part_type_speed(particle1,1.2,5.2,0,0);
part_type_direction(particle1,250,290,0,20);
part_type_orientation(particle1,0,359,4,10,1);
part_type_blend(particle1,0);
part_type_life(particle1,60,400);

particle2 = part_type_create();
part_type_shape(particle2,pt_shape_square);
part_type_size(particle2,0.01,0.10,0,0.05);
part_type_scale(particle2,1,1);
part_type_color1(particle2,make_color_rgb(255,0,0));
part_type_alpha3(particle2,1,1,0);
part_type_speed(particle2,1.2,5.2,0,0);
part_type_direction(particle2,250,290,0,20);
part_type_orientation(particle2,0,359,4,10,1);
part_type_blend(particle2,0);
part_type_life(particle2,60,400);

particle3 = part_type_create();
part_type_shape(particle3,pt_shape_square);
part_type_size(particle3,0.01,0.10,0,0.05);
part_type_scale(particle3,1,1);
part_type_color1(particle3,make_color_rgb(255,255,255));
part_type_alpha3(particle3,1,1,0);
part_type_speed(particle3,1.2,5.2,0,0);
part_type_direction(particle3,250,290,0,20);
part_type_orientation(particle3,0,359,4,10,1);
part_type_blend(particle3,0);
part_type_life(particle3,60,400);

emitter1 = part_emitter_create(Sname);
part_emitter_region(Sname,emitter1,0,window_get_width(),0,0,1,0);
part_emitter_stream(Sname,emitter1,particle1,2);

emitter2 = part_emitter_create(Sname);
part_emitter_region(Sname,emitter2,0,window_get_width(),0,0,1,0);
part_emitter_stream(Sname,emitter2,particle2,2);

part_system_automatic_draw(Sname,0);

for(var i = 0;i < 400;i++)
    part_system_update(Sname);
    
winSurf = surface_create(1280,720);

