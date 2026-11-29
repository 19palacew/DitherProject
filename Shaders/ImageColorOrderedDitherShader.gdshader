#define FLT_MAX 3.402823466e+38f

shader_type canvas_item;
uniform sampler2D preProcessImage : source_color;
uniform float colorSpaceSpread;



//const mat2 precalThreshold = mat2(vec2(0.0f, 0.75f), vec2(0.50f, 0.25f));
const mat4 precalThreshold = 0.0625f * mat4(vec4(0.0f, 12.0f, 3.0f, 15.0f), vec4(8.0f, 4.0f, 11.0f, 7.0f), vec4(2.0f, 14.0f, 1.0f, 13.0f), vec4(10.0f, 6.0f, 9.0f, 5.0f));
const int n = 4;
const vec3[3] palette = {vec3(0.0f,0.20f,0.0f),vec3(0.95f,0.24f,0.086f),vec3(1.0f,1.0f,0.7f)};
//const vec3[5] palette = {vec3(0.122f, 0.118f, 0.149f), vec3(0.749f, 0.624f, 0.471f), vec3(0.651f, 0.573f, 0.482f), vec3(0.949f, 0.671f, 0.427f), vec3(0.651f, 0.353f, 0.286f)};
//const vec3[5] palette = {vec3(0.588f, 0.580f, 0.651f), vec3(0.427f, 0.506f, 0.949f), vec3(0.467f, 0.588f, 0.949f), vec3(0.569f, 0.698f, 0.949f), vec3(0.451f, 0.247f, 0.176f)};
//const vec3[4] palette = {vec3(0.596f, 0.890f, 0.541f), vec3(0.471f, 0.953f, 0.961f), vec3(0.890f, 0.569f, 0.871f), vec3(0.569f, 0.247f, 0.518f)};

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

void fragment() {
	int cordX = int(FRAGCOORD.x)%n;
	int cordY = int(FRAGCOORD.y)%n;
	vec4 output = vec4(0.0f, 0.0f, 0.0f, 1.0f);
	output.rgb = nearestColor(texture(preProcessImage, UV).rgb + (precalThreshold[cordX][cordY]-0.5f));
	COLOR = output;
}