#version 440
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float verticalThickness;
    float horizontalThickness;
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
    vec2 d = abs(p - center) - halfSize + vec2(r);
    return length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0) - r;
}

float sdBox(vec2 p, vec2 center, vec2 halfSize) {
    vec2 d = abs(p - center) - halfSize;
    return length(max(d, vec2(0.0))) + min(max(d.x, d.y), 0.0);
}

float coverage(float d) {
    return clamp(0.5 - d, 0.0, 1.0);
}

vec2 erf2(vec2 x) {
    vec2 s = sign(x);
    vec2 a = abs(x);
    vec2 t = 1.0 + (0.278393 + (0.230389 + 0.078108 * (a * a)) * a) * a;
    t *= t;
    return s - s / (t * t);
}

float gaussian(float x, float sigma) {
    return exp(-(x * x) / (2.0 * sigma * sigma)) / (2.5066283 * sigma);
}

float blurredBoxRow(float x, float y, float sigma, float corner, vec2 halfSize) {
    float delta = min(halfSize.y - corner - abs(y), 0.0);
    float curved = halfSize.x - corner + sqrt(max(0.0, corner * corner - delta * delta));
    vec2 integral = 0.5 + 0.5 * erf2((vec2(x - curved, x + curved)) * (0.70710678 / sigma));
    return integral.y - integral.x;
}

float blurredRoundedBox(vec2 point, vec2 halfSize, float corner, float sigma) {
    float low = point.y - halfSize.y;
    float high = point.y + halfSize.y;
    float start = clamp(-3.0 * sigma, low, high);
    float end = clamp(3.0 * sigma, low, high);
    float stepSize = (end - start) / 6.0;
    float y = start + stepSize * 0.5;
    float value = 0.0;
    for (int i = 0; i < 6; i++) {
        value += blurredBoxRow(point.x, point.y - y, sigma, corner, halfSize) * gaussian(y, sigma) * stepSize;
        y += stepSize;
    }
    return clamp(value, 0.0, 1.0);
}

float innerShadowLayer(vec2 point, vec2 halfSize, float corner, float sigma, float strength) {
    return (1.0 - blurredRoundedBox(point, halfSize, corner, max(sigma, 0.5))) * strength;
}

vec4 premultiply(vec4 c) {
    return vec4(c.rgb * c.a, c.a);
}

void main() {
    vec2 size = vec2(w, h);
    vec2 pos = qt_TexCoord0 * size;
    vec2 center = size * 0.5;

    vec2 borderThickness = vec2(verticalThickness, horizontalThickness);

    float outerCov = coverage(sdBox(pos, center, center));

    vec2 holeHalfSize = max(center - borderThickness, vec2(0.001));
    float holeCov = coverage(sdRoundedBox(pos, center, holeHalfSize, innerRadius));

    float coreRadius = max(innerRadius - innerThickness, 0.0);
    vec2 coreHalfSize = max(center - borderThickness - vec2(innerThickness), vec2(0.001));
    float coreCov = coverage(sdRoundedBox(pos, center, coreHalfSize, coreRadius));

    float borderW = outerCov * (1.0 - holeCov);
    float lineW = outerCov * holeCov * (1.0 - coreCov);
    float coreW = outerCov * holeCov * coreCov;

    float corner = min(coreRadius, min(coreHalfSize.x, coreHalfSize.y));
    vec2 point = pos - center;
    float extent = max(shadowSize, 1.0);

    float contact = innerShadowLayer(point, coreHalfSize, corner, extent * 0.10, 0.80);
    float penumbra = innerShadowLayer(point, coreHalfSize, corner, extent * 0.20, 0.60);
    float ambient = innerShadowLayer(point, coreHalfSize, corner, extent * 0.34, 0.40);

    float falloff = 1.0 - (1.0 - contact) * (1.0 - penumbra) * (1.0 - ambient);

    float noise = fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) - 0.5;
    float dither = noise / 255.0 * min(falloff * 50.0, 1.0);

    float shadowA = clamp(shadowColor.a * falloff + dither, 0.0, 1.0);
    vec4 shadow = vec4(shadowColor.rgb * shadowA, shadowA);

    vec4 col = premultiply(borderColor) * borderW
             + premultiply(innerColor) * lineW
             + shadow * coreW;

    fragColor = col * qt_Opacity;
}
