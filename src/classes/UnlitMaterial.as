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
   
   public class UnlitMaterial extends Material
   {
      
      private static var program:Program3D;
      
      private static var transparentProgram:Program3D;
      
      public var transparent:Boolean;
      
      private var diffuse3D:Texture;
      
      private var opacityTexture:Texture;
      
      public function UnlitMaterial(param1:View, param2:Texture, param3:Texture = null)
      {
         super();
         if(param3 != null)
         {
            if(transparentProgram == null)
            {
               transparentProgram = initProgram(param1.context3d,true);
            }
            this.transparent = true;
         }
         else
         {
            if(program == null)
            {
               program = initProgram(param1.context3d,false);
            }
            this.transparent = false;
         }
         this.diffuse3D = param2;
         this.opacityTexture = param3;
      }
      
      private static function initProgram(param1:Context3D, param2:Boolean) : Program3D
      {
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \nmov v0, va1",false);
         var _loc4_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft0, v0, fs0 <2d,clamp,linear,miplinear> \n" + (param2 ? "tex ft1, v0, fs1 <2d,clamp,linear,miplinear> \nmov ft0.w, ft1.x \n" : "") + "mov oc, ft0",false);
         var _loc5_:Program3D = param1.createProgram();
         _loc5_.upload(_loc3_,_loc4_);
         return _loc5_;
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
         _loc3_.setProgram(this.transparent ? transparentProgram : program);
         _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setVertexBufferAt(1,param1.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
         _loc3_.setTextureAt(0,this.diffuse3D);
         if(this.transparent)
         {
            _loc3_.setTextureAt(1,this.opacityTexture);
         }
         _loc3_.setCulling(Context3DTriangleFace.FRONT);
         _loc3_.drawTriangles(param1.geometry.indexBuffer,0,param1.geometry.numTriangles);
         _loc3_.setVertexBufferAt(1,null);
         _loc3_.setTextureAt(0,null);
         if(this.transparent)
         {
            _loc3_.setTextureAt(1,null);
         }
         if(this.transparent)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
            _loc3_.setDepthTest(true,Context3DCompareMode.LESS);
         }
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return this.transparent;
      }
   }
}

