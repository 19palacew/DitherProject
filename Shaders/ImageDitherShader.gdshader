shader_type canvas_item;
uniform sampler2D preProcessImage : source_color;
uniform float colorSpaceSpread;

//const mat2 precalThreshold = mat2(vec2(0.0f, 0.75f), vec2(0.50f, 0.25f));
const mat4 precalThreshold = 0.0625f * mat4(vec4(0.0f, 12.0f, 3.0f, 15.0f), vec4(8.0f, 4.0f, 11.0f, 7.0f), vec4(2.0f, 14.0f, 1.0f, 13.0f), vec4(10.0f, 6.0f, 9.0f, 5.0f));
const int n = 4;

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

void fragment() {
	float greyScaleImage = rgbToGreyScale(texture(preProcessImage, UV).rgb);
	int cordX = int(FRAGCOORD.x)%n;
	int cordY = int(FRAGCOORD.y)%n;
	vec4 output = vec4(0.0f, 0.0f, 0.0f, 1.0f);
	output.rgb = greyScaleImage>precalThreshold[cordX][cordY] ? vec3(1) : vec3(0);
	
	vec4 right = vec4(0.0f, 0.0f, 0.0f, 1.0f);
	right.rgb = greyScaleImage>0.5f ? vec3(1) : vec3(0);
	
	output.rgb = FRAGCOORD.x>(TIME*10.0f) ? right.rgb : output.rgb;
	COLOR = output;
}
