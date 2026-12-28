attribute vec3 position;
attribute vec3 normal;
attribute vec4 pigment;
uniform mat4 model;
uniform vec2 scale;
uniform float outline;
varying mediump vec3 colour;
void main(){
    vec3 p=(model*vec4(position,1.)).xyz;
    vec3 n=normalize(mat3(model)*normal);
    p.xy+=n.xy*outline*pigment.a*.011;
    p.z-=outline*.019;
    gl_Position=vec4(p.xy*scale,-p.z*.15,1.);
    float d=dot(n,vec3(-.48,.64,.59));
    float tone=.96+.025*smoothstep(-.16,.0,d)+.015*smoothstep(.65,.74,d);
    colour=mix(pigment.rgb*vec3(tone+.012,tone,tone*.99),vec3(.21,.165,.15),outline);
}
