#version 330
#extension GL_ARB_separate_shader_objects : require

uniform sampler2D MainSampler;
uniform sampler2D PreviousSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

#include <controller:controller.glsl>

void main() {
    
    vec4 currentColor = texture(MainSampler, texCoord);
    vec2 incomingParticle = getData(3, MainSampler);

    bool hasIncomingParticle = hasData(3, MainSampler);

    vec4 previousColor = texture(PreviousSampler, texCoord);
    vec2 storedData = getData(3, PreviousSampler);

    float percentage = storedData.x;
    if (hasIncomingCommand) percentage = incomingCommand.x;
    if (hasIncomingParticle) percentage = incomingParticle.x;

    if (isDataPixel(3, ivec2(gl_FragCoord.xy))) {
        fragColor = (hasIncomingParticle) ? vec4(incomingParticle.x, previousColor.g, 0.01, 1.0) : previousColor;
        return;
    }

    vec4 red = vec4(1.0, 0.0, 0.0, 1.0);
    fragColor = mix(currentColor, red, percentage);
}
