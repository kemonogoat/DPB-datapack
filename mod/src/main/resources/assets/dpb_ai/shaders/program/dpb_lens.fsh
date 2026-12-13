#version 150
// DPB mod 1.0.29: lente gravitatoria del agujero negro de la muerte del dragon (sin pack de shaders): desvia la imagen alrededor
// del horizonte (anillo de Einstein), la retuerce cerca, oscurece el horizonte con anillo de fotones y refracta la onda de la
// explosion. Centro y radios en coordenadas de pantalla (0..1, radio en alto de pantalla). Ejecutor: vfx.client.Lens.

uniform sampler2D DiffuseSampler;
uniform float CenterX;
uniform float CenterY;
uniform float Radius;
uniform float Strength;
uniform float Swirl;
uniform float WaveR;
uniform float WaveA;
uniform float Aspect;

in vec2 texCoord;
out vec4 fragColor;

void main() {
    vec2 c = vec2(CenterX, CenterY);
    vec2 d = texCoord - c;
    d.x *= Aspect;
    float r = length(d);
    vec2 dir = r > 1e-5 ? d / r : vec2(0.0, 1.0);
    float rs = max(Radius, 1e-4);
    // desvio de la luz: cuanto mas cerca del horizonte, mas se tuerce (rr < r: se ve lo que hay detras, estirado alrededor)
    float rr = r - Strength * rs * rs * 1.0 / max(r, rs * 0.5);
    // remolino: gira la imagen cerca del agujero
    float ang = Swirl * Strength * rs / max(r, rs) * 2.0;
    float cs = cos(ang), sn = sin(ang);
    vec2 dr = vec2(dir.x * cs - dir.y * sn, dir.x * sn + dir.y * cs);
    // onda de la explosion: un anillo que refracta
    float wv = WaveA * exp(-pow((r - WaveR) / max(WaveR * 0.08, 0.004), 2.0));
    rr += wv * 0.06;
    vec2 sd = dr * abs(rr);
    sd.x /= Aspect;
    // separacion de color en el borde del anillo
    float ca = Strength * 0.004 * (1.0 - smoothstep(rs * 1.2, rs * 6.0, r)) + abs(wv) * 0.006;
    vec2 uv = c + sd;
    vec3 col = vec3(texture(DiffuseSampler, uv + dir * ca).r, texture(DiffuseSampler, uv).g, texture(DiffuseSampler, uv - dir * ca).b);
    // horizonte negro y anillo de fotones
    float hz = (1.0 - smoothstep(rs * 0.92, rs * 1.08, r)) * Strength;
    col = mix(col, vec3(0.0), hz);
    float ring = exp(-pow((r - rs * 1.25) / (rs * 0.08), 2.0)) * Strength;
    col += vec3(1.0, 0.78, 1.0) * ring * 0.85;
    col += vec3(0.55, 0.2, 0.9) * exp(-pow((r - rs * 1.6) / (rs * 0.35), 2.0)) * Strength * 0.25;
    fragColor = vec4(col, 1.0);
}
