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

vertex VertexOut vertex_main(VertexIn in [[stage_in]], constant float &timer [[buffer(11)]], constant float &timerCos [[buffer(12)]], uint vertexID [[vertex_id]]){
    VertexOut out {
        .position = in.position,
        .color = in.color,
        .point_size = 30
    };
    return out;
}

fragment float4 fragment_main(VertexOut in [[stage_in]]){
    return in.color;
}
