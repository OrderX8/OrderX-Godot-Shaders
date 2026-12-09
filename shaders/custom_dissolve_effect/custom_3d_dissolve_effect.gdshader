shader_type spatial;
#include "custom_dissolve_shared.gdshaderinc"

uniform vec4 albedo : source_color = vec4(1,1,1,1);
uniform sampler2D texture_albedo : source_color;
uniform float emission_amount : hint_range(0,1);

void fragment() {
	
	vec4 output = dissolve(texture_albedo, UV, COLOR);
	ALBEDO = output.rgb * albedo.rgb;
	ALPHA = output.a;
	
	//vec4 albedo_tex = texture(texture_albedo, UV);
	//ALBEDO = albedo.rgb * albedo_tex.rgb;
	//
	//float sample = texture(dissolve_texture, UV).r;
	//float emission_value = 1.0 - smoothstep(dissolve_value, dissolve_value + dissolve_size, sample);
	//EMISSION = vec3(emission_value * emission_amount * dissolve_color.rgb);
	//ALPHA = smoothstep(dissolve_value - dissolve_size, dissolve_value, sample);
}
