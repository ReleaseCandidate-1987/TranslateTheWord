#version 440

layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec2 qt_TexCoord0;
layout(location = 1) out vec4 tileEdges;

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

void main()
{
    float count = gridSize.x * gridSize.y;
    float column = floor(qt_MultiTexCoord0.x * (4.0 * count - 1.0) + 0.5);
    float index = floor(column / 4.0);
    float edge = mod(column, 4.0);
    vec2 tile = vec2(mod(index, gridSize.x), floor(index / gridSize.x));

    // Die äußeren Punkte fallen paarweise zusammen. So bleiben die Kacheln getrennt.
    float x = step(1.5, edge);
    float y = (edge == 1.0 || edge == 2.0) ? qt_MultiTexCoord0.y : 0.5;
    vec2 corner = vec2(x, y);
    qt_TexCoord0 = (tile + corner) / gridSize;

    // Jede Kachel behält während der Explosion ihren eigenen Geschwindigkeitsfaktor.
    float randomValue = fract(sin(index * 12.9898 + seed) * 43758.5453);
    float speedFactor = 0.7 + randomValue * 1.3;
    vec2 offset = (tile - (gridSize - 1.0) * 0.5) * 16.0;
    float scale = 1.0 - max(0.1, progress * speedFactor);
    // Abstand zu allen vier Kanten in der aktuellen Kachelgröße.
    vec2 currentTileSize = tileSize * abs(scale);
    tileEdges = vec4(corner * currentTileSize,
                     (1.0 - corner) * currentTileSize);

    vec2 center = (tile + 0.5) * tileSize;
    vec2 pos = center + (corner - 0.5) * tileSize * scale;
    pos += offset * progress * speedFactor * speedFactor;
    gl_Position = qt_Matrix * vec4(pos + vec2(margin), qt_Vertex.zw);
}
