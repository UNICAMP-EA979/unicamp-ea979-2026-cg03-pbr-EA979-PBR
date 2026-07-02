#ifndef LIBRARY_LIGHT

const int LIGHT_UNSET = 0;
const int LIGHT_DIRECTIONAL = 1;
const int LIGHT_POINT = 2;
const float R_MIN = 0.05;

struct Light
{
    int type;
    vec3 color;
    float intensity;
    vec3 direction; // Only directional
    vec3 position; // Only point
    float reference_distance; // Only point
};

// Calcula a atenuação da luz
float computeLightAttenuation(Light light, vec3 position)
{
    if(light.type == LIGHT_DIRECTIONAL)
    {
        return 1.0;
    }
    else if(light.type == LIGHT_POINT)
    {
        // Calcula a distância real do fragmento até a luz
        float d = distance(light.position, position);
        
        // Evita divisão por valores muito baixos
        d = max(d, R_MIN); 
        
        // Lei do inverso do quadrado baseada na reference_distance
        return pow(light.reference_distance / d, 2.0);
    }
    
    return 0.0;
}

// Calcula a direção da luz
vec3 computeLightDirection(Light light, vec3 position)
{
    if(light.type == LIGHT_DIRECTIONAL)
    {
        // Para uma luz direcional, o vetor que aponta para a fonte
        // é o inverso da direção em que ela "olha".
        return normalize(-light.direction);
    }
    else if(light.type == LIGHT_POINT)
    {
        // Vetor que aponta do fragmento para a luz pontual
        return normalize(light.position - position);
    }
    
    return vec3(0.0);
}

#define LIBRARY_LIGHT
#endif