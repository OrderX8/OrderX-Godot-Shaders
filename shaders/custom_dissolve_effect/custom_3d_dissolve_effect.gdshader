shader_type spatial;
#include "custom_dissolve_shared.gdshaderinc"

group_uniforms Material;
/** I'm a test that should work */
uniform vec4 albedo : source_color = vec4(1,1,1,1);
uniform sampler2D texture_albedo : source_color;
uniform float emission_amount : hint_range(0,1);
group_uniforms;

void fragment() {
	vec4 colr;
	vec3 emis;
	dissolve(texture_albedo, UV, COLOR, true, emission_amount, colr, emis);
	ALBEDO = colr.rgb * albedo.rgb;
	EMISSION = emis;
	ALPHA = colr.a;
}
