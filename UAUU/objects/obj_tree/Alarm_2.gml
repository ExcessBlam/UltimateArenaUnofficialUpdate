
vertex_format_begin();
vertex_format_add_position_3d();
vertex_format_add_textcoord();
vertFormat = vertex_format_end();

terrainHeight = 128;
z = buffer_get_height(obj_maptest.hBuff,x,y) * terrainHeight / 255;

texture = sprite_get_texture(spr_tree,0);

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

