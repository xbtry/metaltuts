//
//  Renderer.swift
//  Pipeline
//
//  Created by baturay on 15.09.2025.
//

import MetalKit

class Renderer : NSObject{
    static var device: MTLDevice!
    static var commandQueue: MTLCommandQueue!
    static var library: MTLLibrary!
    var mesh: MTKMesh!
    var vertexBuffers: MTLBuffer!
    var pipelineState: MTLRenderPipelineState!
    
    init(metalView: MTKView){
        guard
            let device = MTLCreateSystemDefaultDevice(),
            let commandQueue = device.makeCommandQueue() else {
                fatalError("GPU not available.")
            }
        Renderer.device = device
        Renderer.commandQueue = commandQueue
        metalView.device = device
        let allocator = MTKMeshBufferAllocator(device: device)
        guard let assetURL = Bundle.main.url(
            forResource: "cube",
            withExtension: "usdz"
        ) else {
            fatalError("Asset not found.")
        }
        let vertexDescriptor = MTLVertexDescriptor()
        vertexDescriptor.attributes[0].format = .float3
        vertexDescriptor.attributes[0].offset = 0
        vertexDescriptor.attributes[0].bufferIndex = 0
        vertexDescriptor.layouts[0].stride = MemoryLayout<SIMD3<Float>>.stride
        let meshDescriptor = MTKModelIOVertexDescriptorFromMetal(vertexDescriptor)
        (meshDescriptor.attributes[0] as! MDLVertexAttribute).name = MDLVertexAttributePosition
        let asset = MDLAsset(url: assetURL, vertexDescriptor: meshDescriptor, bufferAllocator: allocator)
        
        let size: Float = 0.8
        /*let mdlMesh = MDLMesh(
            boxWithExtent: [size, size, size],
            segments: [1,1,1],
            inwardNormals: false,
            geometryType: .triangles,
            allocator: allocator
        )*/
        let mdlMesh = asset.childObjects(of: MDLMesh.self).first as! MDLMesh
        do{
            mesh = try MTKMesh(mesh: mdlMesh, device: device)
        } catch let error {
            print("Error: \(error.localizedDescription)")
        }
        vertexBuffers = mesh.vertexBuffers[0].buffer
        let library = device.makeDefaultLibrary()!
        Renderer.library = library
        let vertexFunction = library.makeFunction(name: "vertex_main")!
        let fragmentFunction = library.makeFunction(name: "fragment_main")!
        let pipelineDescriptor = MTLRenderPipelineDescriptor()
        pipelineDescriptor.vertexFunction = vertexFunction
        pipelineDescriptor.fragmentFunction = fragmentFunction
        pipelineDescriptor.colorAttachments[0].pixelFormat = metalView.colorPixelFormat
        pipelineDescriptor.vertexDescriptor = MTKMetalVertexDescriptorFromModelIO(mdlMesh.vertexDescriptor)!
        
        do {
            pipelineState = try device.makeRenderPipelineState(descriptor: pipelineDescriptor)
        } catch let error {
            fatalError(error.localizedDescription)
        }
        super.init()
        metalView.clearColor = MTLClearColor(red: 1, green: 1, blue: 0.8, alpha: 1)
        metalView.delegate = self
    }
}

extension Renderer : MTKViewDelegate{
    func mtkView(_ view: MTKView, drawableSizeWillChange size: CGSize) {
        
    }
    func draw(in view: MTKView) {
        guard
            let commandBuffer = Renderer.commandQueue.makeCommandBuffer(),
            let descriptor = view.currentRenderPassDescriptor,
            let renderEncoder = commandBuffer.makeRenderCommandEncoder(descriptor: descriptor) else {
            return
        }
        renderEncoder.setTriangleFillMode(.lines)
        renderEncoder.setRenderPipelineState(pipelineState)
            renderEncoder.setVertexBuffer(vertexBuffers, offset: 0, index: 0)
            for submesh in mesh.submeshes {
              renderEncoder.drawIndexedPrimitives(
                type: .triangle,
                indexCount: submesh.indexCount,
                indexType: submesh.indexType,
                indexBuffer: submesh.indexBuffer.buffer,
                indexBufferOffset: submesh.indexBuffer.offset)
            }
        //renderEncoder.setTriangleFillMode(.lines)
        renderEncoder.endEncoding()
        guard let drawable = view.currentDrawable else { return }
        commandBuffer.present(drawable)
        commandBuffer.commit()
    }
    
}
