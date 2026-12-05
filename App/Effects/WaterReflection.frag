#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float waterLine;
    float reflectionStrength;
    float waveStrength;
    float waveCount;
    float cycleProgress;
    vec2 waterSize;
    vec3 impactA;
    vec3 impactB;
    vec3 impactC;
    vec3 impactD;
} ubuf;

layout(binding = 1) uniform sampler2D source;

// xy = Verdrängung in Pixeln, z = Licht oder Schatten auf der Wasseroberfläche.
vec3 waterImpact(vec2 uv, vec3 hit)
{
    if (hit.z >= 1.0 || hit.y <= ubuf.waterLine)
        return vec3(0.0);

    // Hinten klein und flach, vorne größer und räumlicher.
    float hitDepth = clamp((hit.y - ubuf.waterLine) / (1.0 - ubuf.waterLine), 0.0, 1.0);
    float radius = mix(10.0, 120.0, hitDepth);
    float flatness = mix(0.20, 0.52, hitDepth);

    vec2 delta = (uv - hit.xy) * ubuf.waterSize / radius;
    delta.y /= flatness;
    float r = length(delta);

    if (r >= 1.0)
        return vec3(0.0);

    float age = hit.z;
    vec2 direction = delta / max(r, 0.025);

    // Die Störung breitet sich vom Trefferpunkt aus und wird dabei langsamer.
    float front = 0.05 + 0.95 * age * (2.0 - age);
    float s = (r - front) / 0.22;
    float packet = exp(-s * s);
    float slope = packet * sin(4.5 * s);

    // Kurzer Einschlag im Zentrum, anschließend klingt die laufende Welle ab.
    float core = exp(-85.0 * r * r - 10.0 * age);
    float fade = (1.0 - age) * (1.0 - smoothstep(0.78, 1.0, r));

    // Neu: Die dem Licht zugewandte Flanke wird hell, die Gegenflanke dunkel.
    float facing = dot(direction, vec2(-0.45, -0.89));
    float light = 0.78 * slope * facing + 0.65 * core;

    direction.y *= flatness;
    vec2 push = direction * radius * (0.22 * slope + 0.28 * core);

    return vec3(push, light) * fade;
}

void main()
{
    vec2 uv = qt_TexCoord0;
    float distanceBelow = uv.y - ubuf.waterLine;

    if (distanceBelow <= 0.0 || ubuf.waterLine <= 0.0) {
        fragColor = texture(source, uv) * ubuf.qt_Opacity;
        return;
    }

    vec3 impact = waterImpact(uv, ubuf.impactA) + waterImpact(uv, ubuf.impactB)
                + waterImpact(uv, ubuf.impactC) + waterImpact(uv, ubuf.impactD);

    // Vorhandene Wasserwellen und Spiegelung an der verdrängten Stelle berechnen.
    vec2 bend = impact.xy / max(ubuf.waterSize, vec2(1.0));
    vec2 waterUv = clamp(uv - bend, vec2(0.0, ubuf.waterLine), vec2(1.0));

    float depth = (waterUv.y - ubuf.waterLine) / max(1.0 - ubuf.waterLine, 0.001);
    float turn = 6.2831853;
    float phase = ubuf.cycleProgress * turn;
    float bands = log(1.0 + 3.0 * depth) / log(4.0);
    float angle = bands * ubuf.waveCount * turn;

    float waveA = sin(angle + 4.0 * waterUv.x - phase);
    float waveB = sin(1.7 * angle - 7.0 * waterUv.x + 2.0 * phase);
    float ripple = 0.65 * waveA + 0.35 * waveB;
    float amplitude = ubuf.waveStrength * smoothstep(0.0, 0.12, depth);
    vec2 offset = amplitude * vec2(0.003 * ripple, 0.009 * ripple);

    vec2 reflectedUv = vec2(waterUv.x, ubuf.waterLine - (waterUv.y - ubuf.waterLine) * 0.65);
    reflectedUv += offset - vec2(0.65, 1.80) * bend;
    reflectedUv.y = min(reflectedUv.y, ubuf.waterLine);

    vec4 background = texture(source, waterUv);
    vec4 reflection = texture(source, clamp(reflectedUv, 0.0, 1.0));

    float strength = clamp(ubuf.reflectionStrength, 0.0, 1.0);
    strength *= smoothstep(0.0, 0.012, depth) * (1.0 - 0.45 * depth);
    strength *= smoothstep(0.0, 0.025, reflectedUv.y);

    // Neu: Licht und Schatten auf das fertig gemischte Wasser anwenden.
    vec4 water = mix(background, reflection, strength);
    float light = clamp(impact.z * min(2.0 * strength, 1.0), -0.8, 0.8);
    water.rgb *= 1.0 + min(light, 0.0);
    water.rgb += (vec3(water.a) - water.rgb) * max(light, 0.0);

    fragColor = water * ubuf.qt_Opacity;
}
// #version 440

// layout(location = 0) in vec2 qt_TexCoord0;
// layout(location = 0) out vec4 fragColor;

// layout(std140, binding = 0) uniform buf {
//     mat4 qt_Matrix;
//     float qt_Opacity;
//     float waterLine;
//     float reflectionStrength;
//     float waveStrength;
//     float waveCount;
//     float cycleProgress;
// } ubuf;

// layout(binding = 1) uniform sampler2D source;

// void main()
// {
//     vec2 uv = qt_TexCoord0;
//     vec4 background = texture(source, uv);
//     float distanceBelow = uv.y - ubuf.waterLine;

//     // Oberhalb der Wasserlinie das normale Hintergrundbild ausgeben.
//     if (distanceBelow <= 0.0 || ubuf.waterLine <= 0.0) {
//         fragColor = background * ubuf.qt_Opacity;
//         return;
//     }

//     // 0 am Horizont, 1 am unteren Bildrand.
//     float depth = distanceBelow / max(1.0 - ubuf.waterLine, 0.001);
//     float turn = 6.2831853;
//     float phase = ubuf.cycleProgress * turn;

//     // Zum Horizont liegen die Wellen dichter, unten werden sie breiter.
//     float bands = log(1.0 + 3.0 * depth) / log(4.0);
//     float angle = bands * ubuf.waveCount * turn;

//     // Zwei überlagerte Bewegungen brechen die gleichmäßigen Wellenlinien auf.
//     float waveA = sin(angle + 4.0 * uv.x - phase);
//     float waveB = sin(1.7 * angle - 7.0 * uv.x + 2.0 * phase);
//     float ripple = 0.65 * waveA + 0.35 * waveB;

//     // Direkt an der Stadt bleibt die Spiegelkante ruhig.
//     float amplitude = ubuf.waveStrength * smoothstep(0.0, 0.12, depth);
//     vec2 offset = amplitude * vec2(0.003 * ripple, 0.009 * ripple);

//     // Farben von oberhalb der Wasserlinie holen. Der Faktor 0.65
//     // zieht den warmen Horizontschein etwas weiter über das Wasser.
//     vec2 reflectedUv = vec2(uv.x, ubuf.waterLine - distanceBelow * 0.65);
//     reflectedUv += offset;
//     reflectedUv.y = min(reflectedUv.y, ubuf.waterLine);

//     vec4 reflection = texture(source, clamp(reflectedUv, 0.0, 1.0));

//     // Das dunkle Original bleibt sichtbar. Zur Tiefe hin klingt der Glanz ab.
//     float strength = clamp(ubuf.reflectionStrength, 0.0, 1.0);
//     strength *= smoothstep(0.0, 0.012, depth) * (1.0 - 0.45 * depth);

//     // Weich ausblenden, falls der gespiegelte Himmel aus dem Bildausschnitt läuft.
//     strength *= smoothstep(0.0, 0.025, reflectedUv.y);

//     fragColor = mix(background, reflection, strength) * ubuf.qt_Opacity;
// }