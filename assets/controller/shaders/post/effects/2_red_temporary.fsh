#version 330
#extension GL_ARB_separate_shader_objects : require

uniform sampler2D MainSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

#include <controller:controller.glsl>

void main() {
    
    vec4 color = texture(MainSampler, texCoord);
    float percentage = getData(2, MainSampler).x;

    vec4 red = vec4(1.0, 0.0, 0.0, 1.0);
    fragColor = mix(color, red, percentage);
}
