imageSurf = surface_create(128,128);
surface_set_target(imageSurf);
texture_set_interpolation(1);
draw_sprite_stretched(global.IMAGES[fighterID],0,32,0,64,64);
var cl = c_lime;
if(HP < 15)
    cl = c_red;
else if(HP < 40)
    cl = c_orange

draw_sprite_ext(spr_pointer,0,32,64,1,1,0,cl,1);
texture_set_interpolation(0);
surface_reset_target();
tex2 = surface_get_texture(imageSurf);

vertex_format_begin();
vertex_format_add_position_3d();
vertex_format_add_textcoord();
vertFormat = vertex_format_end();

terrainHeight = 128;
z = buffer_get_height(obj_maptest.hBuff,x,y) * terrainHeight / 255;

texture = sprite_get_texture(spr_fighter3d,0);

vertexBuffer = vertex_create_buffer();
vertex_begin(vertexBuffer,vertFormat);
    
//tri 1
vertex_position_3d(vertexBuffer,-8,0,0+16);
vertex_texcoord(vertexBuffer,0,0);
vertex_position_3d(vertexBuffer,-8,0,0);
vertex_texcoord(vertexBuffer,0,1);
vertex_position_3d(vertexBuffer,8,0,0+16);
vertex_texcoord(vertexBuffer,1,0);

//tri 2
vertex_position_3d(vertexBuffer,8,0,0+16);
vertex_texcoord(vertexBuffer,1,0);
vertex_position_3d(vertexBuffer,-8,0,0);
vertex_texcoord(vertexBuffer,0,1);
vertex_position_3d(vertexBuffer,8,0,0);
vertex_texcoord(vertexBuffer,1,1);

vertex_end(vertexBuffer);
vertex_freeze(vertexBuffer);

bufferReady = true;

