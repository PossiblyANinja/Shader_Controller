#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:sample_lightmap.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec2 UV0;
layout(location = 2) in vec4 Color;
layout(location = 3) in ivec2 UV2;

uniform sampler2D Sampler2;

layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
layout(location = 2) out vec2 texCoord0;
layout(location = 3) out vec4 vertexColor;


// Controller

#include <minecraft:globals.glsl>
#include <controller:controller.glsl>

layout(location = 4) flat out int isMarker;
layout(location = 5) out vec2 data;

vec2[] corners = vec2[](
    vec2(0.0, 1.0),
    vec2(0.0, 0.0),
    vec2(1.0, 0.0),
    vec2(1.0, 1.0)
);


void main() {
    
//  Controller

    int id = toInteger(Color.b);
    int alpha = toInteger(Color.a);

    isMarker = (alpha == PARTICLE_ALPHA && id <= MAX_DATA_COLUMNS) ? 1 : 0;

    if (isMarker == 1)
    { 
        sphericalVertexDistance = 0.0;
        cylindricalVertexDistance = 0.0;
        texCoord0 = vec2(0.0);
        vertexColor = vec4(0.0); 

        data = vec2(Color.r, Color.g);

        gl_Position = vec4(-1 + (vec2(id, DATA_ROW) + corners[gl_VertexIndex % 4]) * (2.0 / ScreenSize), 1.0, 1.0);

        return;
    }

//  Vanilla

    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    texCoord0 = UV0;
    vertexColor = Color * sample_lightmap(Sampler2, UV2);
}
