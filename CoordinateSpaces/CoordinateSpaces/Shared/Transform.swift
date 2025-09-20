//
//  Transform.swift
//  CoordinateSpaces
//
//  Created by baturay on 20.09.2025.
//

import Foundation
import simd
struct Transform{
    var position: float3 = .zero
    var rotation: float3 = .zero
    var scale: Float = 1
}

extension Transform{
    var modelMatrix: matrix_float4x4{
        let translation = float4x4(tra¡nslation: position)
        let rotation = float4x4(rotation: rotation)
        let scale = float4x4(scaling: scale)
        let modelMatrix = translation * rotation * scale
        return modelMatrix
    }
}

protocol Transformable{
    var transform: Transform{ get set}
}

extension Transformable{
    var position: float3{
        get { transform.position }
        set { transform.position = newValue}
    }
    var rotaton: float3{
        get { transform.rotation }
        set { transform.rotation = newValue}
    }
    var scale: Float{
        get { transform.scale }
        set { transform.scale = newValue}
    }
}
