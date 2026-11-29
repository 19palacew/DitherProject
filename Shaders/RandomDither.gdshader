shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform sampler2D noiseTexture : source_color;

float rgbToGreyScale(vec3 color){
	// Convert to Greyscale
	// https://en.wikipedia.org/wiki/Grayscale#Converting_color_to_grayscale
	float yLin = 0.2126f*color.r + 0.7152f*color.g + 0.0722f*color.b;
	float ySRGB;
	if(yLin <= 0.0031308f){
		ySRGB = 12.92f * yLin;
	} else {
		ySRGB = 1.055f * pow(yLin, 1.0f/2.4f) - 0.055f;
	}
	return ySRGB;
}

float rands(vec2 co){
    return fract(sin(dot(co, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec4 textureColor = texture(screen_texture, UV);
	float pixelColor =  rgbToGreyScale(textureColor.rgb);
	pixelColor = pixelColor>rands(FRAGCOORD.xy * 10.0f) ? 1.0f : 0.0f;
	
	textureColor.rgb = vec3(pixelColor, pixelColor, pixelColor);
	COLOR = textureColor;
}