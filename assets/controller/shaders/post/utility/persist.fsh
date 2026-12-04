#version 330
#extension GL_ARB_separate_shader_objects : require

uniform sampler2D InSampler;

layout(std140) uniform PersistCoords {
    int Start_X;
    int End_X;
    int Start_Y; // Default 0 if no value
    int End_Y; // Default 0 if no value
};

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

#include <controller:controller.glsl>

void main() {

    int start_Y = (Start_Y == 0) ? DATA_ROW : Start_Y;
    int end_Y = (End_Y == 0) ? DATA_ROW : End_Y;

    ivec2 pos = ivec2(gl_FragCoord.xy);

    bool inXRange = (pos.x >= Start_X && pos.x <= End_X);
    bool inYRange = (pos.y >= start_Y && pos.y <= end_Y);

    if (inXRange && inYRange) fragColor = texture(InSampler, texCoord);
    else fragColor = vec4(0.0);
}
