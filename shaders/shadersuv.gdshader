shader_type canvas_item;

instance uniform bool see_uv = false;
uniform vec4 damage_color : source_color = vec4(1.0,1.0,1.0,1.0);

uniform float zoom = 1.0;
uniform vec2 offset = vec2(0.0,0.0);
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec2 new_uv = (UV-0.5)*2.0;
	
	vec2 uv = new_uv * zoom + offset;
	uv = uv/2.+0.5;
	vec4 color = texture(TEXTURE,uv);
	//COLOR = vec4(damage_color.rbg,color.a);UV
	COLOR = color;
	
	if(see_uv){
		COLOR = vec4(uv , 0.0 , 1.0);
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
