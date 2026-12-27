shader_type canvas_item;

uniform vec2 resolution = vec2(1920,1080);
uniform float speed: hint_range(0.0,1.0,0.1) = 0.2;

uniform sampler2D noise_tex: repeat_enable;

uniform float shift: hint_range(0.0, 1.0, 0.1) = 0.3;

uniform float size:hint_range(0.0, 10.0, 0.01) = 0.3;

instance uniform vec4 color: source_color = vec4(0.352,0.162,0.019,1.0);

uniform float mask: hint_range(0.0, 1.0, 0.1) = 0.5;

uniform float age:hint_range(0.0, 10.0, 0.01) = 1.0;

void fragment() {
	
	vec2 uv = UV - 0.5;
	uv.x *= resolution.x / resolution.y;
	float time = TIME * speed * 0.1;
	float angle = atan(uv.x,uv.y);
	
	vec2 polar = vec2(angle * PI / 2. ,shift) + time;
	
	float dist = length(uv / size);
	
	float m = 1.0 - smoothstep(mask, mask+0.4,length(uv));
	
	COLOR = m * color * texture(noise_tex,polar) / pow(dist,age);
	
	
	
	
	
}
