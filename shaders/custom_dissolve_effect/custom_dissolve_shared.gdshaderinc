// Shared

group_uniforms Dissolve;
uniform sampler2D dissolve_texture : source_color;
uniform float dissolve_value : hint_range(0,1) = 1.0;
uniform vec4 dissolve_color : source_color = vec4(1.0, 0.5, 0.1, 1.0);
uniform float dissolve_size : hint_range(0.0, 1.0, 0.01) = 0.04;
group_uniforms;

group_uniforms Dissolve.UseGradient;
uniform bool use_gradient = false;
uniform sampler2D dissolve_color_gradient : source_color;
uniform float gradient_offset: hint_range(-1.0, 1) = 0.018;
group_uniforms;

void dissolve(sampler2D _texture, vec2 _uv, vec4 _color, bool is_3d, float _emission_amount, out vec4 _color_output, out vec3 _emission) {
	vec4 main_texture = texture(_texture, _uv);
	vec4 noise_texture = texture(dissolve_texture, _uv);
	
	float dissolve_size_step = dissolve_size * step(0.001, dissolve_value) * step(dissolve_value, 0.999);
	// Alpha
	float threshold = smoothstep(noise_texture.x - dissolve_size_step, noise_texture.x, dissolve_value);
	float border = smoothstep(noise_texture.x, noise_texture.x + dissolve_size_step, dissolve_value);
	
	vec4 dissolve_clr;
	
	if(use_gradient) {
		dissolve_clr = texture(dissolve_color_gradient, vec2(border + gradient_offset));
	} else {
		dissolve_clr = vec4(dissolve_color);
	}
	
	// Only used for the 3D shader
	if(is_3d) {
		float brd = 1.0 - border;
		_emission = vec3(border * _emission_amount * dissolve_clr.rgb);
	}
	
	_color.a *= threshold;
	_color.rgb = mix(dissolve_clr.rgb, main_texture.rgb, border); //vec3(border);
	_color_output = _color;
}
