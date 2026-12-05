#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 1) in vec4 tileEdges;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float progress;
    vec2 gridSize;
    vec2 tileSize;
    float seed;
    float margin;
    float borderWidth;
    vec4 borderColor;
};

layout(binding = 1) uniform sampler2D source;

void main()
{
    vec4 pixel = texture(source, qt_TexCoord0);
    float edgeDistance = min(min(tileEdges.x, tileEdges.y),
                             min(tileEdges.z, tileEdges.w));

    // Die Innenkante des Rahmens weich zeichnen.
    //float smoothing = max(0.0001, fwidth(edgeDistance) * 0.5);
    const float smoothing = 0.5;
    float coverage = step(0.0001, borderWidth)
                   * (1.0 - smoothstep(borderWidth - smoothing,
                                       borderWidth + smoothing,
                                       edgeDistance));

    vec4 border = borderColor * coverage;
    fragColor = (border + pixel * (1.0 - border.a)) * qt_Opacity;
}