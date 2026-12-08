#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float thickness;
    float innerRadius;
    float w;
    float h;
    vec4 borderColor;
    float innerThickness;
    vec4 innerColor;
    float shadowSize;
    vec4 shadowColor;
};

float sdRoundedBox(vec2 p, vec2 center, vec2 halfSize, float r) {
    halfSize = max(halfSize, vec2(0.0));
    r = clamp(r, 0.0, min(halfSize.x, halfSize.y));
    vec2 d = abs(p - center) - halfSize + vec2(r);
    return length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0) - r;
}

float smax(float a, float b, float k) {
    float h = max(k - abs(a - b), 0.0) / k;
    return max(a, b) + h * h * k * 0.25;
}

float sdRoundedBoxSoft(vec2 p, vec2 center, vec2 halfSize, float r, float k) {
    halfSize = max(halfSize, vec2(0.0));
    r = clamp(r, 0.0, min(halfSize.x, halfSize.y));
    vec2 d = abs(p - center) - halfSize + vec2(r);
    return length(max(d, vec2(0.0))) + min(smax(d.x, d.y, k), 0.0) - r;
}

float coverage(float d) {
    float aa = max(length(vec2(dFdx(d), dFdy(d))), 1e-5);
    return clamp(0.5 - d / aa, 0.0, 1.0);
}

float shadowFalloff(float d, float size) {
    float t = clamp(d / max(size, 0.001), 0.0, 1.0);
    float e = exp(-4.0);
    return (exp(-4.0 * t * t) - e) / (1.0 - e);
}

float hash(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

vec4 premultiply(vec4 c) {
    return vec4(c.rgb * c.a, c.a);
}

void main() {
    vec2 size = vec2(w, h);
    vec2 pos = qt_TexCoord0 * size;
    vec2 center = size * 0.5;

    vec2 outerHalf = center;
    vec2 holeHalf = center - vec2(thickness);
    vec2 coreHalf = holeHalf - vec2(innerThickness);

    float coreRadius = max(innerRadius - innerThickness, 0.0);
    float softness = max(shadowSize * 0.5, 0.001);

    float outerDist = sdRoundedBox(pos, center, outerHalf, 0.0);
    float holeDist = sdRoundedBox(pos, center, holeHalf, innerRadius);
    float coreDist = sdRoundedBox(pos, center, coreHalf, coreRadius);
    float shadowDist = sdRoundedBoxSoft(pos, center, coreHalf, coreRadius, softness);

    float outerCov = coverage(outerDist);
    float holeCov = coverage(holeDist);
    float coreCov = coverage(coreDist);

    float wBorder = 1.0 - holeCov;
    float wBand = holeCov * (1.0 - coreCov);
    float wCore = holeCov * coreCov;

    float falloff = shadowFalloff(-shadowDist, shadowSize);
    float noise = (hash(gl_FragCoord.xy) - 0.5) / 255.0;
    falloff = clamp(falloff + noise * step(0.001, falloff), 0.0, 1.0);

    vec4 borderPm = premultiply(borderColor);
    vec4 bandPm = premultiply(innerColor);
    vec4 shadowPm = premultiply(shadowColor) * falloff;

    vec4 col = borderPm * wBorder + bandPm * wBand + shadowPm * wCore;
    fragColor = col * outerCov * qt_Opacity;
}
