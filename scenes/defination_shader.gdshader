shader_type canvas_item;



void fragment() {
	COLOR.a *= step(distance(UV,vec2(0.5)),0.3);
}
