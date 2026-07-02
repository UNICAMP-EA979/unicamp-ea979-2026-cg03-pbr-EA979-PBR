#version 330 core

#include "light.glsl"

#define MAX_LIGHT 10
#define PI 3.14159265359

//Realiza o sombreamento considerando dados da luz
//Considere f_brdf = 1

in vec3 worldPosition;
in vec3 worldNormal;

out vec4 FragColor;

uniform Light lights[MAX_LIGHT];

void main()
{
    // Calcule a normal do fragmento de forma normalizada devido à interpolação
    vec3 worldNormalNormalized = normalize(worldNormal);

    vec3 color = vec3(0.0);
    for(int i = 0; i < MAX_LIGHT; i++)
    {
        Light light = lights[i];
        if(light.type == LIGHT_UNSET)
        {
            break;
        }

        // Calcule dados da luz (atenuação, cor base, direção)
        float attenuation = computeLightAttenuation(light, worldPosition);
        vec3 lightColor = light.color * light.intensity;
        vec3 lightDirection = computeLightDirection(light, worldPosition);

        // Calcule a contribuição da luz (f_brdf = 1 significa apenas o produto escalar da lei de Lambert)
        float NdotL = max(dot(worldNormalNormalized, lightDirection), 0.0);
        vec3 lightContribution = lightColor * attenuation * NdotL;

        // Acumule na variável de cor
        color += lightContribution;
    }

    // Atribua a color para a cor final do fragmento
    FragColor = vec4(color, 1.0);
}
