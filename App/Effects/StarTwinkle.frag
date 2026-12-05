#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform Parameters {
    mat4 qt_Matrix;
    float qt_Opacity;
    float cycleProgress;
    float strength;
};

layout(binding = 1) uniform sampler2D source;

float cellRandom(vec2 cell)
{
    vec3 value = fract(cell.xyx * 0.1031);
    value += dot(value, value.yzx + 33.33);
    return fract((value.x + value.y) * value.z);
}

float starPulse(vec2 cell)
{
    float start = cellRandom(cell);
    float repeats = 2.0 + floor(cellRandom(cell + vec2(19.0, 37.0)) * 4.0);
    float phase = fract(cycleProgress * repeats + start);

    return smoothstep(0.0, 0.10, phase)
         * (1.0 - smoothstep(0.10, 0.29, phase));
}

void main()
{
    vec2 uv = qt_TexCoord0;
    float mask = texture(source, uv).r;

    if (mask <= 0.0) {
        fragColor = vec4(0.0);
        return;
    }

    vec2 grid = uv * vec2(32.0, 14.0);
    vec2 cell = floor(grid);
    vec2 weight = smoothstep(vec2(0.25), vec2(0.75), fract(grid));

    float top = mix(starPulse(cell),
                    starPulse(cell + vec2(1.0, 0.0)), weight.x);
    float bottom = mix(starPulse(cell + vec2(0.0, 1.0)),
                       starPulse(cell + vec2(1.0, 1.0)), weight.x);
    float pulse = mix(top, bottom, weight.y);

    // float alpha = mask * pulse * clamp(strength, 0.0, 1.0) * qt_Opacity;
    // Erst verstärken, dann den fertigen Alphawert begrenzen.
    float alpha = clamp(mask * pulse * strength, 0.0, 1.0) * qt_Opacity;
    fragColor = vec4(vec3(alpha), alpha);
}
