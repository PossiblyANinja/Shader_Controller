#define DATA_ROW 0

#define MAX_DATA_COLUMNS 99
#define PARTICLE_ALPHA 1

int toInteger(float value) {
    return int((value + 0.005) * 100);
}

bool isDataPixel(int id, ivec2 pos) {
    return (pos.x == id && pos.y == DATA_ROW);
}

bool isData(vec4 data) {
    return (data.b < 0.02 && data.b > 0.0);
}

bool hasData(int id, sampler2D tex) {
    vec4 data = texelFetch(tex, ivec2(id, DATA_ROW), 0);
    return isData(data);
}

vec2 getData(int id, sampler2D tex) {
    vec4 data = texelFetch(tex, ivec2(id, DATA_ROW), 0);
    if (isData(data)) { return data.rg; }
    return vec2(0.0, 0.0);
}