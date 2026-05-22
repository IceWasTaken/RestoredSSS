#version 330

uniform sampler2D InSampler;

in vec2 texCoord;

layout(std140) uniform SamplerInfo {
    vec2 OutSize;
    vec2 InSize;
};

layout(std140) uniform ConvergeConfig {
    vec3 ConvergeX;
    vec3 ConvergeY;
};

layout(std140) uniform RadialConvergeConfig {
    vec3 RadialConvergeX;
    vec3 RadialConvergeY;
};

out vec4 fragColor;

void main() {
    vec2 oneTexel = 1.0 / InSize;

    vec3 CoordX = texCoord.x * RadialConvergeX;
    vec3 CoordY = texCoord.y * RadialConvergeY;

    CoordX += ConvergeX * oneTexel.x - (RadialConvergeX - 1.0) * 0.5;
    CoordY += ConvergeY * oneTexel.y - (RadialConvergeY - 1.0) * 0.5;

    float RedValue   = texture2D(InSampler, vec2(CoordX.x, CoordY.x)).r;
    float GreenValue = texture2D(InSampler, vec2(CoordX.y, CoordY.y)).g;
    float BlueValue  = texture2D(InSampler, vec2(CoordX.z, CoordY.z)).b;
    float AlphaValue  = texture2D(InSampler, texCoord).a;

    fragColor = vec4(RedValue, GreenValue, BlueValue, 1.0);
}
