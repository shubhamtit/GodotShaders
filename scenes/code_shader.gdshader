shader_type canvas_item;

uniform float progress : hint_range(0.0,1.0);

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	
	float digonal = (UV.x + UV.y) / 2.;
	float right = UV.y;
	COLOR.a *= step(progress,digonal);
	
	//float radius = distance(UV,vec2(0.5));
	//COLOR.a *= step(radius,progress);
	
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
