shader_type canvas_item;
#include "res://shaders/custom_dissolve_effect/custom_dissolve_shared.gdshaderinc"

void fragment() {
	vec4 colr;
	vec3 emis;
	dissolve(TEXTURE, UV, COLOR, false, 0.0, colr, emis);
	
	COLOR = colr;
	
	// Archive:
    //vec4 main_texture = texture(TEXTURE, UV);
    //vec4 noise_texture = texture(dissolve_texture, UV);
    //
    //float dissolve_size_step = dissolve_size * step(0.001, dissolve_value) * step(dissolve_value, 0.999);
    //float threshold = smoothstep(noise_texture.x - dissolve_size_step, noise_texture.x, dissolve_value);
    //float border = smoothstep(noise_texture.x, noise_texture.x + dissolve_size_step, dissolve_value);
    //
    //COLOR.a *= threshold;
    //COLOR.rgb = mix(dissolve_color.rgb, main_texture.rgb, border);
}
