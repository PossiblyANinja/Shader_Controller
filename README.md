# Luke Blevins - Shader Controller

## Debug Lines:

Bar - `if (texCoord.x < 0.005) { fragColor = vec4(1.0, 0.0, 0.0, 1.0); return; }`

ScreenSize - `data = vec2(ScreenSize.x > 100.0 ? 1.0 : 0.0, ScreenSize.y > 100.0 ? 1.0 : 0.0);`

Large Data - `gl_Position = vec4(-1 + (vec2(id, 1) + corners[gl_VertexIndex % 4] * 1000.0) * (2.0 / ScreenSize), 1.0, 1.0);`

Data Finder - 

```glsl
    for (int x = 0; x < 25; x++) {
        for (int y = 0; y < 25; y++) {
            vec4 a = texelFetch(MainSampler, ivec2(x, y), 0);
            if (a.b > 0.0 && a.b < 0.02) {
                fragColor = vec4(1.0, y / 25.0, x / 25.0, 1.0);
                return;
            }
        }
    }
```

​
