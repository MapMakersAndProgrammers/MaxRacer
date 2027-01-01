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
   
   public class RoadMaterial extends Material
   {
      
      private static var program:Program3D;
      
      private static var constant:Vector.<Number> = Vector.<Number>([1,500,0,1]);
      
      public var transparent:Boolean;
      
      private var texture:Texture;
      
      public function RoadMaterial(param1:View, param2:Texture, param3:Boolean)
      {
         super();
         if(program == null)
         {
            program = initProgram(param1.context3d);
         }
         this.texture = param2;
         this.transparent = param3;
      }
      
      private static function initProgram(param1:Context3D) : Program3D
      {
         var _loc2_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"dp4 vt1.x, va0, vc0 \ndp4 vt1.y, va0, vc1 \ndp4 vt1.z, va0, vc2 \ndp4 vt1.w, va0, vc3 \nmov op, vt1 \nmov v1, vt1 \nmov v0, va1",false);
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft0, v0, fs0 <2d,repeat,linear,miplinear> \ndiv ft1.x, v1.z, fc0.y \nsat ft1.x, ft1.x \nsub ft1.x, fc0.x, ft1.x \nmul ft2.x, ft1.x, ft1.x \nmul ft2.x, ft2.x, ft1.x \nmul ft0.w, ft0.w, ft2.x \nmov oc, ft0",false);
         var _loc4_:Program3D = param1.createProgram();
         _loc4_.upload(_loc2_,_loc3_);
         return _loc4_;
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
         _loc3_.setProgram(program);
         _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setVertexBufferAt(1,param1.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,constant,1);
         _loc3_.setTextureAt(0,this.texture);
         _loc3_.setCulling(Context3DTriangleFace.FRONT);
         _loc3_.drawTriangles(param1.geometry.indexBuffer,0,param1.geometry.numTriangles);
         _loc3_.setVertexBufferAt(1,null);
         _loc3_.setTextureAt(0,null);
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

