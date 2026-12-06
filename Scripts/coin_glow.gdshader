shader_type canvas_item;

uniform vec4 glow_color : source_color = vec4(1.0, 0.91, 0.38, 1.0);

void fragment() {
	float pulse = 0.5 + 0.5 * sin(TIME * 5.0);
	COLOR.rgb = mix(COLOR.rgb, glow_color.rgb, (0.12 + 0.28 * pulse) * COLOR.a);
}
