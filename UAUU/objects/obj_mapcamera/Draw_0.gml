xp+=.00001*delta_time;

if(mouse_wheel_down())
    zoom = min(zoom + 32, 768);
if(mouse_wheel_up())
    zoom = max(zoom - 32, 64);
    
tx = smooth_approach(tx,cx,.1);
ty = smooth_approach(ty,cy,.1);
tz = smooth_approach(tz,cz,.1);

d3d_start();
d3d_set_fog(true, make_color_rgb(80,243,75), 400, 7000);
surface_set_target(Surf3D);
draw_clear_alpha(c_teal,1);
texture_set_interpolation(1);
d3d_set_zwriteenable(0);
draw_sprite_tiled(spr_backgrid,0,xp,xp);
texture_set_interpolation(0);
d3d_set_zwriteenable(1);
d3d_set_projection(x,y,z,xto,yto,zto,0,0,1);

with(obj_maptest)
    vertex_submit(vertexBuffer, pr_trianglelist, texture);
draw_set_alpha_test(1);
draw_set_alpha_test_ref_value(128);
with(obj_fighter)
    if(bufferReady)
    {
        var dx = floor(clamp(y,0,511));
        var dy = floor(clamp(512-x,0,511));
        var zp = (buffer_get_height(obj_maptest.hBuff,dx,dy) * terrainHeight / 255);
        ang = point_direction(dx,dy,other.x,other.y) - 90;
        dis = point_distance(dx,dy,other.xto,other.yto);
        dis += abs(other.z - zp);
        //show_debug_message(string(dis));
        
        
        d3d_transform_set_identity();
        d3d_transform_set_rotation_z(ang);
        d3d_transform_add_translation(dx,dy,zp);
        vertex_submit(vertexBuffer, pr_trianglelist, texture);
        if(dis < 300)
        {
            d3d_transform_add_translation(0,0,10);
            
            //vertex_submit(vertexBuffer, pr_trianglelist, tex2);
        }
        d3d_transform_set_identity();
        
    }
with(obj_tree)
    if(bufferReady)
    {
        var dx = floor(clamp(y,0,511));
        var dy = floor(clamp(512-x,0,511));
        
        ang = point_direction(dx,dy,other.x,other.y) - 90;
        //show_debug_message(string(ang));
        
        d3d_transform_set_identity();
        d3d_transform_set_rotation_z(ang);
        d3d_transform_add_translation(dx,dy,(buffer_get_height(obj_maptest.hBuff,dx,dy) * terrainHeight / 255));
        vertex_submit(vertexBuffer, pr_trianglelist, texture);
        d3d_transform_set_identity();
        
    } 
    
draw_set_alpha_test(0);
theta+=.0000001*delta_time;
x = zoom * sin(theta) + tx;
y = zoom * cos(theta) + ty;
z = zoom-32;
xto = tx;
yto = ty;
zto = tz;
d3d_end();
d3d_set_projection_ortho(0, 0, 512, 512, 0)
d3d_set_zwriteenable(0);
d3d_set_fog(false, c_black, 0, 0);

surface_reset_target();

if(followRandom)
{
    if(followCPU)
    {
        with(obj_fighter)
        {
            if(fighterID == global.cpuchoice)
            {
                cameraFollow = true;
                other.followFighter = id;
                other.followFighterId = fighterID;
            }
            else
            {
                cameraFollow = false;
            }
        }
    }
    else
    {
        if(!instance_exists(followFighter))
        {
            with(instance_find(obj_fighter,instance_number(irandom(obj_fighter)-1)))
            {
                cameraFollow = true;
                other.followFighter = id;
                other.followFighterId = fighterID;
            }
        }
    }
}

