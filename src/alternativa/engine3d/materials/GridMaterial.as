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
      
      public function GridMaterial(tilesColor:uint = 0, groutColor:uint = 16777215, countWidth:Number = 4, countHeight:Number = 4, groutWidth:Number = 0.1)
      {
         super();
         this.tilesColor = tilesColor;
         this.groutColor = groutColor;
         this.countWidth = countWidth;
         this.countHeight = countHeight;
         this.groutWidth = groutWidth;
      }
      
      private function getMeshProgram(camera:Camera3D, context3d:Context3D, makeShadows:Boolean) : Program3D
      {
         var _loc5_:Program3D = camera.context3dCachedPrograms["Gmesh"];
         if(_loc5_ == null)
         {
            _loc5_ = this.initMeshProgram(camera,context3d,makeShadows);
            camera.context3dCachedPrograms["Gmesh"] = _loc5_;
         }
         return _loc5_;
      }
      
      alternativa3d function evaluateProgramSetupSimple(context3d:Context3D, const0:uint, texture:uint) : void
      {
         var _loc4_:Number = this.groutWidth * this.countWidth;
         tempVector[0] = this.countWidth;
         tempVector[1] = 0.5 - _loc4_;
         tempVector[2] = 1 / (2 - 2 * _loc4_);
         context3d.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,const0,tempVector,1);
         context3d.setTextureAt(texture,this.tilesTexture);
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return false;
      }
      
      override alternativa3d function update(context3d:Context3D) : void
      {
         var _loc2_:BitmapData = null;
         if(this.tilesTexture == null)
         {
            this.tilesTexture = context3d.createTexture(4,4,Context3DTextureFormat.BGRA,false);
            _loc2_ = new BitmapData(4,4,false,this.groutColor);
            _loc2_.setPixel(1,1,this.tilesColor);
            _loc2_.setPixel(1,2,this.tilesColor);
            _loc2_.setPixel(2,1,this.tilesColor);
            _loc2_.setPixel(2,2,this.tilesColor);
            this.tilesTexture.uploadFromBitmapData(_loc2_);
         }
      }
      
      alternativa3d function evaluateFragmentShaderSimple(result:String, uv:String, const0:uint, texture:uint) : String
      {
         return this.evaluateFragmentShader(result,uv,const0,const0,const0,texture);
      }
      
      override alternativa3d function drawMesh(mesh:Mesh, camera:Camera3D) : void
      {
         var _loc3_:Context3D = camera.view._context3d;
         var _loc4_:Boolean = mesh.useShadows && camera.numDirectionalLights > 0;
         _loc3_.setProgram(this.getMeshProgram(camera,_loc3_,_loc4_));
         _loc3_.setVertexBufferAt(0,mesh.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setVertexBufferAt(1,mesh.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,mesh.projectionMatrix,true);
         this.evaluateProgramSetup(_loc3_,0,1,2,0);
         _loc3_.setCulling(Context3DTriangleFace.NONE);
         _loc3_.drawTriangles(mesh.geometry.indexBuffer,0,mesh.geometry.numTriangles);
         _loc3_.setVertexBufferAt(1,null);
      }
      
      alternativa3d function evaluateProgramSetup(context3d:Context3D, const0:uint, const1:uint, const2:uint, texture:uint) : void
      {
         var _loc6_:Number = this.groutWidth * this.countWidth;
         var _loc7_:Number = this.groutWidth * this.countHeight;
         tempVector[0] = this.countWidth;
         tempVector[1] = 0.5 - _loc6_;
         tempVector[2] = 1 / (2 - 2 * _loc6_);
         context3d.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,const0,tempVector,1);
         tempVector[0] = this.countHeight;
         tempVector[1] = 0.5 - _loc7_;
         tempVector[2] = 1 / (2 - 2 * _loc7_);
         context3d.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,const1,tempVector,1);
         tempVector[2] = 0;
         context3d.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,const2,tempVector,1);
         context3d.setTextureAt(texture,this.tilesTexture);
      }
      
      alternativa3d function evaluateFragmentShader(result:String, uv:String, const0:uint, const1:uint, const2:uint, texture:uint) : String
      {
         return "mul " + result + ".x, " + uv + ".x, fc" + const0.toString() + ".x \n" + "frc " + result + ".x, " + result + ".x \n" + "add " + result + ".x, " + result + ".x, fc" + const0.toString() + ".y \n" + "mul " + result + ".x, " + result + ".x, fc" + const0.toString() + ".z \n" + "mul " + result + ".y, " + uv + ".y, fc" + const1.toString() + ".x \n" + "frc " + result + ".y, " + result + ".y \n" + "add " + result + ".y, " + result + ".y, fc" + const1.toString() + ".y \n" + "mul " + result + ".y, " + result + ".y, fc" + const1.toString() + ".z \n" + "mov " + result + ".zw, fc" + const2.toString() + ".zw \n" + "tex " + result + ", " + result + ", fs" + texture.toString() + " <2d, clamp, nearest, mipnone> \n";
      }
      
      private function initMeshProgram(camera:Camera3D, context3d:Context3D, makeShadows:Boolean) : Program3D
      {
         var _loc5_:String = null;
         var _loc4_:String = "dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \nmov v0, va1 \n";
         _loc5_ = this.evaluateFragmentShader("ft0","v0",0,1,2,0);
         if(makeShadows)
         {
            _loc5_ += "mov oc, ft0";
         }
         else
         {
            _loc5_ += "mov oc, ft0";
         }
         var _loc6_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,_loc4_,false);
         var _loc7_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,_loc5_,false);
         var _loc8_:Program3D = context3d.createProgram();
         _loc8_.upload(_loc6_,_loc7_);
         return _loc8_;
      }
   }
}

