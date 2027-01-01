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
   import flash.geom.Matrix3D;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class CarShadowMaterial extends Material
   {
      
      private static var program:Program3D;
      
      public static var texture:Texture;
      
      private static var simpleProgram:Program3D;
      
      private static var globalMatrix:Matrix3D = new Matrix3D();
      
      private static var positionConstant:Vector.<Number> = new Vector.<Number>(4);
      
      private static var uvOffsetConstant:Vector.<Number> = Vector.<Number>([0,0,0,1]);
      
      private static var alphaConstant:Vector.<Number> = Vector.<Number>([1,0,0,1]);
      
      private static var name_4q:Vector.<Number> = Vector.<Number>([0,0,0,1]);
      
      private static var name_CD:Vector.<Number> = Vector.<Number>([0,0,0,-1]);
      
      public static var name_00:Number = 0;
      
      public static var name_FZ:Number = 0;
      
      public var transparent:Boolean = true;
      
      public var alpha:Number = 1;
      
      public var rotation:Number = 0;
      
      public function CarShadowMaterial(param1:View)
      {
         super();
         if(program == null)
         {
            program = initProgram(param1.context3d,false);
         }
         if(simpleProgram == null)
         {
            simpleProgram = initProgram(param1.context3d,true);
         }
      }
      
      private static function initProgram(param1:Context3D, param2:Boolean) : Program3D
      {
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \n" + (!param2 ? "dp4 vt0.x, va0, vc5 \ndp4 vt0.y, va0, vc6 \ndp4 vt0.z, va0, vc7 \ndp4 vt0.w, va0, vc8 \nadd vt0.x, vt0.x, vc9.x \nadd vt0.y, vt0.y, vc9.y \nmov v2, vt0 \n" : "") + "mov vt1, va1 \n" + "add vt1.xy, vt1.xy, vc4.xy \n" + "mov v0, vt1",false);
         var _loc4_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft0, v0, fs0 <2d,clamp,linear,miplinear> \n" + (!param2 ? "mov ft5, v2 \nmul ft5.y, ft5.y, fc1.w \nsub ft5.x, ft5.x, fc1.x \nsub ft5.y, ft5.y, fc1.y \ndiv ft5.x, ft5.x, fc1.z \ndiv ft5.y, ft5.y, fc1.z \ntex ft6, ft5, fs1 <2d,repeat,linear,nomip> \nsub ft6.w, fc0.x, ft6.x \nsub ft0.w, fc0.x, ft0.x \nmul ft0.w, ft0.w, fc0.z \nsub ft0.w, ft0.w, ft6.w \nsat ft0.w, ft0.w \n" : "sub ft0.w, fc0.x, ft0.x \nmul ft0.w, ft0.w, fc0.z \n") + "mov ft0.xyz, fc0.y \n" + "mov oc, ft0",false);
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
         _loc3_.setProgram(simpleProgram);
         _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setVertexBufferAt(1,param1.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
         var _loc4_:Number = Math.PI * 2;
         var _loc5_:Number = this.rotation + Math.PI / 4;
         _loc5_ = _loc5_ % _loc4_;
         if(_loc5_ < 0)
         {
            _loc5_ += _loc4_;
         }
         var _loc6_:int = 255 - int(_loc5_ * 256 / _loc4_);
         var _loc7_:Number = _loc6_ % 16 / 16;
         var _loc8_:Number = int(_loc6_ / 16) / 16;
         uvOffsetConstant[0] = _loc7_;
         uvOffsetConstant[1] = _loc8_;
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,4,uvOffsetConstant,1);
         alphaConstant[2] = this.alpha;
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,alphaConstant,1);
         _loc3_.setTextureAt(0,texture);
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

