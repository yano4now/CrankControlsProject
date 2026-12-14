shader_type canvas_item;

uniform sampler2D noise_tex : repeat_enable;
uniform float strength : hint_range(0.0, 0.1) = 0.001;
uniform float fps : hint_range(1.0, 30.0) = 8.0;
uniform float scale : hint_range(0.1, 10.0) = 3;

void fragment() {
	float stepped_time = floor(TIME * fps) / fps;
	vec2 noise_uv = UV * scale + vec2(stepped_time * 1.37, stepped_time * 2.13);
	vec2 offset = texture(noise_tex, noise_uv).rg - 0.5;
	
	COLOR = texture(TEXTURE, UV + offset * strength);
}
