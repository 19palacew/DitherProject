#define FLT_MAX 3.402823466e+38f

shader_type canvas_item;
uniform sampler2D preProcessImage : source_color;
uniform float colorSpaceSpread;

const int n = 2; 
const int d = 4;
const vec3[3] palette = {vec3(0.0f,0.20f,0.0f),vec3(0.95f,0.24f,0.086f),vec3(1.0f,1.0f,0.7f)};
const mat4 precalThreshold = 0.0625f * mat4(vec4(0.0f, 12.0f, 3.0f, 15.0f), vec4(8.0f, 4.0f, 11.0f, 7.0f), vec4(2.0f, 14.0f, 1.0f, 13.0f), vec4(10.0f, 6.0f, 9.0f, 5.0f));

vec3 nearestColor(vec3 source){
	float lastLength = FLT_MAX;
	vec3 color;
	for(int i=0;i<palette.length();i++){
		float dist = distance(source,palette[i]);
		if(dist<lastLength){
			color = palette[i];
			lastLength = dist;
		}
	}
	return color;
}

vec3 accessArray(vec3[n*n] array, int x, int y){
	return array[(y*n)+x];
}

vec3[n*n] assignArray(vec2 uv, vec2 pixSize){
	vec3[n*n] array;
	for(int x=0;x<n;x++){
		for(int y=0;y<n;y++){
			vec2 targetUV = uv + (vec2(float(x),float(y)) * pixSize);
			array[(y*n)+x] = texture(preProcessImage, targetUV).rgb;
		}
	}
	return array;
}

void fragment() {
	vec3[n*n] startColors = assignArray(UV, SCREEN_PIXEL_SIZE);
	int cordX = int(FRAGCOORD.x)%d;
	int cordY = int(FRAGCOORD.y)%d;
	vec4 output = vec4(0.0f, 0.0f, 0.0f, 1.0f);
	//output.rgb = nearestColor(accessArray(startColors, cordX, cordY));
	//output.rgb = accessArray(startColors, cordX, cordY);
	output.rgb = nearestColor(accessArray(startColors, cordX, cordY) + (precalThreshold[cordX][cordY]-0.5f));
	//output.rgb = nearestColor(texture(preProcessImage, UV).rgb + (precalThreshold[cordX][cordY]-0.5f));
	COLOR = output;
}