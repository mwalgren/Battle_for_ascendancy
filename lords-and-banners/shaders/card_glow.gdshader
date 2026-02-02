shader_type canvas_item;

uniform sampler2D n;

uniform float intensity = 1.2;   // overall strength
uniform float speed = 1.0;       // how fast it moves
uniform float softness = 2.0;    // higher = softer edges
uniform float flicker = 0.35;    // 0..1 sporadic amount

void fragment() {
    vec4 tx = texture(TEXTURE, UV);          // glow sprite
    float mask = texture(TEXTURE, UV).r;                       // shape from alpha

    // Two moving noise samples for more "alive" behavior
    vec2 uv1 = UV + vec2(TIME * 0.12 * speed, 0.0);
    vec2 uv2 = UV + vec2(-TIME * 0.07 * speed, TIME * 0.09 * speed);

    float n1 = texture(n, uv1).r;
    float n2 = texture(n, uv2).r;

    // Combine noise and add a little sporadic flicker
    float combined = n1 * 0.7 + n2 * 0.3;

    // flicker: slow random-ish pulsing using noise over time
    float f = texture(n, vec2(TIME * 0.35, 0.0)).r;   // 0..1
    float flick = mix(1.0, 0.55 + 0.75 * f, flicker); // sporadic multiplier

    // Base glow amount (masked)
    float g = mask * combined * intensity * flick;


	float soft_mask = smoothstep(0.0, 1.0, mask);
	g *= soft_mask;

    // Optional: shape the glow so bright spots pop but low values fade out
    g = pow(clamp(g, 0.0, 1.0), 1.6);

    // Green glow output
COLOR.rgb = vec3(0.2, 1.0, 0.3) * g;
COLOR.a   = g;
}