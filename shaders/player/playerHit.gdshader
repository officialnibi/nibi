shader_type canvas_item;

uniform vec4 flashColor: source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float flashSPD = 15.0;
instance uniform bool isFlashing = false;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec4 tex_color = texture(TEXTURE, UV);
	if (isFlashing) {
		float flashAmount = (sin(TIME * flashSPD) + 1.0) * 0.5;
		tex_color.rgb = mix(tex_color.rgb, flashColor.rgb, flashAmount);
	}
	COLOR = tex_color;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
