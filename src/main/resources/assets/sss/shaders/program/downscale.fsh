#version 330

uniform sampler2D DiffuseSampler;

in vec2 texCoord;

layout(std140) uniform SamplerInfo {
    vec2 OutSize;
    vec2 InSize;
};

out vec4 fragColor;

void main() {
    vec2 oneTexel = 1.0 / InSize;

    vec3 Texel0 = texture2D(DiffuseSampler, texCoord).rgb;
    vec3 Texel1 = texture2D(DiffuseSampler, texCoord + vec2(oneTexel.x, 0.0)).rgb;
    vec3 Texel2 = texture2D(DiffuseSampler, texCoord + vec2(0.0, oneTexel.y)).rgb;
    vec3 Texel3 = texture2D(DiffuseSampler, texCoord + oneTexel).rgb;

    fragColor = vec4((Texel0 + Texel1 + Texel2 + Texel3) * 0.25, 1.0);
}
