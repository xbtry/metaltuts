//
//  Common.h
//  CoordinateSpaces
//
//  Created by baturay on 17.09.2025.
//

#ifndef Common_h
#define Common_h

#import <simd/simd.h>

typedef struct{
    matrix_float4x4 modelMatrix;
    matrix_float4x4 viewMatrix;
    matrix_float4x4 projectionMatrix;
} Uniforms;

#endif /* Common_h */
