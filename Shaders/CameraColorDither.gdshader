#define FLT_MAX 3.402823466e+38f

shader_type canvas_item;
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float colorSpaceSpread;

const mat2 precalThreshold = mat2(vec2(0.0f, 0.75f), vec2(0.50f, 0.25f));
const int n = 2;
//const vec3[3] palette = {vec3(0.0f,0.20f,0.0f),vec3(0.95f,0.24f,0.086f),vec3(1.0f,1.0f,0.7f)};
const vec3[3] palette = {vec3(0.0f,0.20f,0.0f),vec3(0.95f,0.24f,0.086f),vec3(1.0f,1.0f,0.7f)};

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
	output.rgb = nearestColor(texture(screen_texture, UV).rgb);
	COLOR = output;
}