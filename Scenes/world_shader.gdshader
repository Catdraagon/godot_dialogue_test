shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

uniform float distorted_value : hint_range(-5,5) = 0;

uniform float brightness_value : hint_range(0.0,10.0) = 3.0;

void fragment() {
	
	vec4 pixelColor = texture(TEXTURE, UV);
	
	float brightness = (pixelColor.r + pixelColor.g + pixelColor.b) / brightness_value;
	
	vec4 grayColor = vec4(brightness, brightness, brightness, pixelColor.a);
	
	if (pixelColor.r > 140.0/255.0){
		pixelColor.a = 0.0;
	}
	
	COLOR = pixelColor;
}
