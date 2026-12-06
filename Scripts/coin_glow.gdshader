shader_type canvas_item;

uniform vec4 glow_color : source_color = vec4(1.0, 0.82, 0.18, 1.0);
uniform bool draw_halo = false;

void fragment() {
	float pulse = 0.5 + 0.5 * sin(TIME * 4.0);
	if (draw_halo) {
		float radius = length((UV - vec2(0.5)) * 2.0);
		float glow = 1.0 - smoothstep(0.19, 0.93, radius);
		float ring = 1.0 - smoothstep(0.025, 0.15, abs(radius - (0.52 + 0.10 * pulse)));
		COLOR = vec4(glow_color.rgb, glow * (0.28 + 0.40 * pulse) + ring * 0.23);
	} else {
		COLOR.rgb = mix(COLOR.rgb, vec3(1.0, 0.98, 0.72), (0.15 + 0.60 * pulse) * COLOR.a);
	}
}
