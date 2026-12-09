// Shared

uniform sampler2D dissolve_texture : source_color;
uniform float dissolve_value : hint_range(0,1) = 1.0;
uniform vec4 dissolve_color : source_color = vec4(1.0, 0.5, 0.1, 1.0);
uniform float dissolve_size : hint_range(0.0, 1.0, 0.01) = 0.04;

vec4 dissolve(sampler2D _texture, vec2 _uv, vec4 _color) {
	vec4 main_texture = texture(_texture, _uv);
    vec4 noise_texture = texture(dissolve_texture, _uv);
    
    float dissolve_size_step = dissolve_size * step(0.001, dissolve_value) * step(dissolve_value, 0.999);
    float threshold = smoothstep(noise_texture.x - dissolve_size_step, noise_texture.x, dissolve_value);
    float border = smoothstep(noise_texture.x, noise_texture.x + dissolve_size_step, dissolve_value);
    
	_color.a *= threshold;
    _color.rgb = mix(dissolve_color.rgb, main_texture.rgb, border);
	return _color;
}