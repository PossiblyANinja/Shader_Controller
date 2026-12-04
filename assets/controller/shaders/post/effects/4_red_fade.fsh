#version 330
#extension GL_ARB_separate_shader_objects : require

uniform sampler2D MainSampler;
uniform sampler2D PreviousSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

#include <controller:controller.glsl>
#include <minecraft:globals.glsl> // GameTime

const float DAY_SECONDS = 1200.0; // GameTime wraps every 24000 ticks
const float FADE_SCALE  = 10.0;   // particle .g * 10 = seconds (0.15 -> 1.5 s)
const float TIME_WINDOW = 20.0;   // start time stored modulo this; must divide 1200 and exceed the longest fade

float fadeProgress(float durationG, float startClock, float clock) {
    float duration = durationG * FADE_SCALE;
    if (duration <= 0.0) return 1.0;
    float e = fract(clock - startClock);
    if (e > 0.75) e = 0.0; // stored start can round slightly ahead of now
    return clamp(e * TIME_WINDOW / duration, 0.0, 1.0);
}

void main() {

    float clock = GameTime * (DAY_SECONDS / TIME_WINDOW); // 0 to 60 loop

    // Incoming command from the particle: r = target percentage, g = fade time
    bool hasCmd = hasData(4, MainSampler);
    vec2 cmd = getData(4, MainSampler);

    // Stored state
    vec2 command = getData(4, PreviousSampler); // r = target percentage, g = fade time (last accepted command)
    vec2 fade = getData(5, PreviousSampler); // r = start value, g = start clock

    float startValue = fade.x;
    float startClock = fade.y;

    // What was on screen last frame
    float current = mix(startValue, command.x, fadeProgress(command.y, startClock, clock));

    // New command: restart the fade from whatever is on screen right now
    if (hasCmd && cmd != command) {z
        startValue = current;
        startClock = fract(clock);
        command = cmd;
    }

    float progress = fadeProgress(command.y, startClock, clock);
    float percentShown = mix(startValue, command.x, progress);

    if (progress >= 1.0) startValue = command.x;

    ivec2 pos = ivec2(gl_FragCoord.xy);

    if (isDataPixel(4, pos)) {
        fragColor = vec4(command, 0.01, 1.0);
        return;
    }
    if (isDataPixel(5, pos)) {
        fragColor = vec4(startValue, startClock, 0.01, 1.0);
        return;
    }

    vec4 red = vec4(1.0, 0.0, 0.0, 1.0);
    fragColor = mix(texture(MainSampler, texCoord), red, percentShown);
}
