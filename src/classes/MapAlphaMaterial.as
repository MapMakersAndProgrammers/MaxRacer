package classes
{
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.materials.AGALMiniAssembler;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.core.View;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DBlendFactor;
   import flash.display3D.Context3DCompareMode;
   import flash.display3D.Context3DProgramType;
   import flash.display3D.Context3DTriangleFace;
   import flash.display3D.Context3DVertexBufferFormat;
   import flash.display3D.Program3D;
   import flash.display3D.textures.Texture;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class MapAlphaMaterial extends Material
   {
      
      private static var transparentProgram:Program3D;
      
      private static var opaqueProgram:Program3D;
      
      private static var constant:Vector.<Number> = Vector.<Number>([0,0,-1,1]);
      
      public var opacityTexture:Texture;
      
      public var threshold:Number;
      
      public var transparent:Boolean;
      
      public var lightMapTexture:Texture;
      
      public var diffuseTexture:Texture;
      
      public function MapAlphaMaterial(param1:View, param2:Texture, param3:Texture, param4:Texture, param5:Boolean, param6:Number)
      {
         super();
         if(opaqueProgram == null)
         {
            opaqueProgram = initOpaqueProgram(param1.context3d);
         }
         if(transparentProgram == null)
         {
            transparentProgram = initTransparentProgram(param1.context3d);
         }
         this.diffuseTexture = param2;
         this.opacityTexture = param3;
         this.lightMapTexture = param4;
         this.transparent = param5;
         this.threshold = param6;
      }
      
      private static function initTransparentProgram(param1:Context3D) : Program3D
      {
         var _loc2_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \nmov v1, va2 \nmov v0, va1",false);
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft1, v0, fs1 <2d,repeat,linear,miplinear> \nsub ft0.w, ft1.x, fc1.x \nmul ft0.w, ft0.w, fc1.z \nkil ft0.w \ntex ft0, v0, fs0 <2d,repeat,linear,miplinear> \nmov ft0.w, ft1.x \ntex ft2, v1, fs2 <2d,clamp,linear,miplinear> \nadd ft2, ft2, ft2 \nmul ft0.xyz, ft0.xyz, ft2.xyz \nmov oc, ft0",false);
         var _loc4_:Program3D = param1.createProgram();
         _loc4_.upload(_loc2_,_loc3_);
         return _loc4_;
      }
      
      private static function initOpaqueProgram(param1:Context3D) : Program3D
      {
         var _loc2_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \nmov v1, va2 \nmov v0, va1",false);
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft1, v0, fs1 <2d,repeat,linear,miplinear> \nsub ft0.w, ft1.x, fc0.x \nkil ft0.w \ntex ft0, v0, fs0 <2d,repeat,linear,miplinear> \ntex ft2, v1, fs2 <2d,clamp,linear,miplinear> \nadd ft2, ft2, ft2 \nmul ft0.xyz, ft0.xyz, ft2.xyz \nmov oc, ft0",false);
         var _loc4_:Program3D = param1.createProgram();
         _loc4_.upload(_loc2_,_loc3_);
         return _loc4_;
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return this.transparent;
      }
      
      override alternativa3d function drawMesh(param1:Mesh, param2:Camera3D) : void
      {
         var _loc3_:Context3D = param2.view.context3d;
         if(this.transparent)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc3_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         else
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         }
         _loc3_.setProgram(this.transparent ? transparentProgram : opaqueProgram);
         _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setVertexBufferAt(1,param1.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         _loc3_.setVertexBufferAt(2,param1.geometry.additionalUVChannels,0,Context3DVertexBufferFormat.FLOAT_2);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
         constant[0] = this.threshold;
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,constant,1);
         _loc3_.setTextureAt(0,this.diffuseTexture);
         _loc3_.setTextureAt(1,this.opacityTexture);
         _loc3_.setTextureAt(2,this.lightMapTexture);
         _loc3_.setCulling(Context3DTriangleFace.FRONT);
         _loc3_.drawTriangles(param1.geometry.indexBuffer,0,param1.geometry.numTriangles);
         _loc3_.setVertexBufferAt(1,null);
         _loc3_.setVertexBufferAt(2,null);
         _loc3_.setTextureAt(0,null);
         _loc3_.setTextureAt(1,null);
         _loc3_.setTextureAt(2,null);
         if(this.transparent)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
            _loc3_.setDepthTest(true,Context3DCompareMode.LESS);
         }
      }
   }
}

