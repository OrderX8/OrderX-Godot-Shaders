// Shared

uniform sampler2D dissolve_texture : source_color;
uniform float dissolve_value : hint_range(0,1) = 1.0;
uniform vec4 dissolve_color : source_color = vec4(1.0, 0.5, 0.1, 1.0);
uniform float dissolve_size : hint_range(0.0, 1.0, 0.01) = 0.04;

void dissolve(sampler2D _texture, vec2 _uv, vec4 _color, bool is_3d, float _emission_amount, out vec4 _color_output, out vec3 _emission) {
	vec4 main_texture = texture(_texture, _uv);
    vec4 noise_texture = texture(dissolve_texture, _uv);
    
    float dissolve_size_step = dissolve_size * step(0.001, dissolve_value) * step(dissolve_value, 0.999);
    float threshold = smoothstep(noise_texture.x - dissolve_size_step, noise_texture.x, dissolve_value);
    float border = smoothstep(noise_texture.x, noise_texture.x + dissolve_size_step, dissolve_value);
	
	// Only used for the 3D shader
	if(is_3d) {
		float brd = 1.0 - border;
		_emission = vec3(brd * _emission_amount * dissolve_color.rgb);
	}
    
	_color.a *= threshold;
    _color.rgb = mix(dissolve_color.rgb, main_texture.rgb, border);
	_color_output = _color;
}