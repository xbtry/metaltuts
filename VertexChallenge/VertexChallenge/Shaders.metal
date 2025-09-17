//
//  Shaders.metal
//  Pipeline
//
//  Created by baturay on 16.09.2025.
//

#include <metal_stdlib>
using namespace metal;

struct VertexIn{
    float4 position [[attribute(0)]];
    float4 color [[attribute(1)]];
};

struct VertexOut{
    float4 position [[position]];
    float4 color;
    float point_size [[point_size]];
};

vertex VertexOut vertex_main(constant uint &count [[buffer(0)]], constant float &timer [[buffer(11)]], constant float &timerCos [[buffer(12)]], uint vertexID [[vertex_id]]){
    float radius = 0.5;
    float pi = 3.14159;
    float current = float(vertexID) / float(count);
    float2 position;
    position.x = radius * cos(2*pi*current);
    position.x += timer;
    position.y = radius * sin(2*pi*current);
    position.y += timerCos;
    VertexOut out{
      .position = float4(position,0,1),
      .color = float4(abs(sin(position.x)),abs(cos(position.y)),0,1),
      .point_size = 20
    };
    return out;
}

fragment float4 fragment_main(VertexOut in [[stage_in]]){
    return in.color;
}
