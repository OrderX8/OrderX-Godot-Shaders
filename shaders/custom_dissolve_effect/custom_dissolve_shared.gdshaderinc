// Shared

uniform sampler2D dissolve_texture : source_color;
uniform float dissolve_value : hint_range(0,1) = 1.0;
uniform vec4 dissolve_color : source_color = vec4(1.0, 0.5, 0.1, 1.0);
uniform float dissolve_size : hint_range(0.0, 1.0, 0.01) = 0.04;
