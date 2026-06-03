shader_type canvas_item;

uniform float offset  = 0.01;


void vertex() {
	// Called for every vertex the material is visible on.
	
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec2 uv = UV;
	vec4 color1 = texture(TEXTURE,uv+offset);
	vec4 color2 = texture(TEXTURE,uv-offset);
	vec4 color = texture(TEXTURE , uv);
	
	COLOR = vec4(color.r , color1.g , color2.b , 1.0);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
