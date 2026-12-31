package alternativa.engine3d.materials
{
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.alternativa3d;
   import flash.display.BitmapData;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DProgramType;
   import flash.display3D.Context3DTextureFormat;
   import flash.display3D.Context3DTriangleFace;
   import flash.display3D.Context3DVertexBufferFormat;
   import flash.display3D.Program3D;
   import flash.display3D.textures.Texture;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class GridMaterial extends Material
   {
      
      private static var tempVector:Vector.<Number> = Vector.<Number>([0,0,0,1]);
      
      private var groutColor:uint;
      
      public var groutWidth:Number;
      
      public var countHeight:Number;
      
      public var countWidth:Number;
      
      private var tilesTexture:Texture;
      
      private var tilesColor:uint;
      
      public function GridMaterial(param1:uint = 0, param2:uint = 16777215, param3:Number = 4, param4:Number = 4, param5:Number = 0.1)
      {
         super();
         this.tilesColor = param1;
         this.groutColor = param2;
         this.countWidth = param3;
         this.countHeight = param4;
         this.groutWidth = param5;
      }
      
      private function getMeshProgram(param1:Camera3D, param2:Context3D, param3:Boolean) : Program3D
      {
         var _loc5_:Program3D = param1.context3dCachedPrograms["Gmesh"];
         if(_loc5_ == null)
         {
            _loc5_ = this.initMeshProgram(param1,param2,param3);
            param1.context3dCachedPrograms["Gmesh"] = _loc5_;
         }
         return _loc5_;
      }
      
      alternativa3d function evaluateProgramSetupSimple(param1:Context3D, param2:uint, param3:uint) : void
      {
         var _loc4_:Number = this.groutWidth * this.countWidth;
         tempVector[0] = this.countWidth;
         tempVector[1] = 0.5 - _loc4_;
         tempVector[2] = 1 / (2 - 2 * _loc4_);
         param1.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,param2,tempVector,1);
         param1.setTextureAt(param3,this.tilesTexture);
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return false;
      }
      
      override alternativa3d function update(param1:Context3D) : void
      {
         var _loc2_:BitmapData = null;
         if(this.tilesTexture == null)
         {
            this.tilesTexture = param1.createTexture(4,4,Context3DTextureFormat.BGRA,false);
            _loc2_ = new BitmapData(4,4,false,this.groutColor);
            _loc2_.setPixel(1,1,this.tilesColor);
            _loc2_.setPixel(1,2,this.tilesColor);
            _loc2_.setPixel(2,1,this.tilesColor);
            _loc2_.setPixel(2,2,this.tilesColor);
            this.tilesTexture.uploadFromBitmapData(_loc2_);
         }
      }
      
      alternativa3d function evaluateFragmentShaderSimple(param1:String, param2:String, param3:uint, param4:uint) : String
      {
         return this.evaluateFragmentShader(param1,param2,param3,param3,param3,param4);
      }
      
      override alternativa3d function drawMesh(param1:Mesh, param2:Camera3D) : void
      {
         var _loc3_:Context3D = param2.view._context3d;
         var _loc4_:Boolean = param1.useShadows && param2.numDirectionalLights > 0;
         _loc3_.setProgram(this.getMeshProgram(param2,_loc3_,_loc4_));
         _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setVertexBufferAt(1,param1.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
         this.evaluateProgramSetup(_loc3_,0,1,2,0);
         _loc3_.setCulling(Context3DTriangleFace.NONE);
         _loc3_.drawTriangles(param1.geometry.indexBuffer,0,param1.geometry.numTriangles);
         _loc3_.setVertexBufferAt(1,null);
      }
      
      alternativa3d function evaluateProgramSetup(param1:Context3D, param2:uint, param3:uint, param4:uint, param5:uint) : void
      {
         var _loc6_:Number = this.groutWidth * this.countWidth;
         var _loc7_:Number = this.groutWidth * this.countHeight;
         tempVector[0] = this.countWidth;
         tempVector[1] = 0.5 - _loc6_;
         tempVector[2] = 1 / (2 - 2 * _loc6_);
         param1.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,param2,tempVector,1);
         tempVector[0] = this.countHeight;
         tempVector[1] = 0.5 - _loc7_;
         tempVector[2] = 1 / (2 - 2 * _loc7_);
         param1.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,param3,tempVector,1);
         tempVector[2] = 0;
         param1.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,param4,tempVector,1);
         param1.setTextureAt(param5,this.tilesTexture);
      }
      
      alternativa3d function evaluateFragmentShader(param1:String, param2:String, param3:uint, param4:uint, param5:uint, param6:uint) : String
      {
         return "mul " + param1 + ".x, " + param2 + ".x, fc" + param3.toString() + ".x \n" + "frc " + param1 + ".x, " + param1 + ".x \n" + "add " + param1 + ".x, " + param1 + ".x, fc" + param3.toString() + ".y \n" + "mul " + param1 + ".x, " + param1 + ".x, fc" + param3.toString() + ".z \n" + "mul " + param1 + ".y, " + param2 + ".y, fc" + param4.toString() + ".x \n" + "frc " + param1 + ".y, " + param1 + ".y \n" + "add " + param1 + ".y, " + param1 + ".y, fc" + param4.toString() + ".y \n" + "mul " + param1 + ".y, " + param1 + ".y, fc" + param4.toString() + ".z \n" + "mov " + param1 + ".zw, fc" + param5.toString() + ".zw \n" + "tex " + param1 + ", " + param1 + ", fs" + param6.toString() + " <2d, clamp, nearest, mipnone> \n";
      }
      
      private function initMeshProgram(param1:Camera3D, param2:Context3D, param3:Boolean) : Program3D
      {
         var _loc5_:String = null;
         var _loc4_:String = "dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \nmov v0, va1 \n";
         _loc5_ = this.evaluateFragmentShader("ft0","v0",0,1,2,0);
         if(param3)
         {
            _loc5_ += "mov oc, ft0";
         }
         else
         {
            _loc5_ += "mov oc, ft0";
         }
         var _loc6_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,_loc4_,false);
         var _loc7_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,_loc5_,false);
         var _loc8_:Program3D = param2.createProgram();
         _loc8_.upload(_loc6_,_loc7_);
         return _loc8_;
      }
   }
}

