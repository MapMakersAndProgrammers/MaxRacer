package alternativa.engine3d.materials
{
   import alternativa.engine3d.lights.DirectionalLight;
   import alternativa.engine3d.objects.Skin;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.objects.Joint;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DBlendFactor;
   import flash.display3D.Context3DCompareMode;
   import flash.display3D.Context3DProgramType;
   import flash.display3D.Context3DTriangleFace;
   import flash.display3D.IndexBuffer3D;
   import flash.display3D.Program3D;
   import flash.display3D.VertexBuffer3D;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class FillMaterial extends Material
   {
      
      private var _color:int;
      
      private var _colorVector:Vector.<Number> = new Vector.<Number>(4);
      
      public function FillMaterial(color:int = 8355711, alpha:Number = 1, lineThickness:Number = -1, lineColor:int = 16777215)
      {
         super();
         this._color = color;
         this._colorVector[0] = (color >> 16 & 0xFF) / 255;
         this._colorVector[1] = (color >> 8 & 0xFF) / 255;
         this._colorVector[2] = (color & 0xFF) / 255;
         this._colorVector[3] = alpha;
      }
      
      override alternativa3d function drawSkin(skin:Skin, camera:Camera3D, joints:Vector.<Joint>, numJoints:int, maxJoints:int, vertexBuffer:VertexBuffer3D, indexBuffer:IndexBuffer3D, numTriangles:int) : void
      {
         if(numJoints < 1)
         {
            return;
         }
         var _loc9_:Context3D = camera.view._context3d;
         _loc9_.setProgram(this.getSkinProgram(camera,_loc9_,numJoints));
         if(this._colorVector[3] < 1)
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc9_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         else
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         }
         skinProjectionShaderSetup(_loc9_,joints,numJoints,vertexBuffer);
         _loc9_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,this._colorVector,1);
         _loc9_.setCulling(Context3DTriangleFace.FRONT);
         _loc9_.drawTriangles(indexBuffer,0,numTriangles);
         skinProjectionShaderClean(_loc9_,numJoints);
         if(this._colorVector[3] < 1)
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
            _loc9_.setDepthTest(true,Context3DCompareMode.LESS);
         }
      }
      
      public function get color() : int
      {
         return this._color;
      }
      
      public function set color(value:int) : void
      {
         this._color = value;
         this._colorVector[0] = (this.color >> 16 & 0xFF) / 255;
         this._colorVector[1] = (this.color >> 8 & 0xFF) / 255;
         this._colorVector[2] = (this.color & 0xFF) / 255;
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return this._colorVector[3] < 1;
      }
      
      private function getMeshProgram(camera:Camera3D, context3d:Context3D, makeShadows:Boolean) : Program3D
      {
         var _loc4_:String = null;
         if(makeShadows)
         {
            _loc4_ = "Fmesh" + camera.shadowCaster.getKey();
         }
         else
         {
            _loc4_ = "Fmesh";
         }
         var _loc5_:Program3D = camera.context3dCachedPrograms[_loc4_];
         if(_loc5_ == null)
         {
            _loc5_ = this.initMeshProgram(camera,context3d,makeShadows);
            camera.context3dCachedPrograms[_loc4_] = _loc5_;
         }
         return _loc5_;
      }
      
      private function getSkinProgram(camera:Camera3D, context3d:Context3D, numJoints:uint) : Program3D
      {
         var _loc4_:String = "Fskin" + numJoints.toString() + ":" + camera.numDirectionalLights.toString();
         var _loc5_:Program3D = camera.context3dCachedPrograms[_loc4_];
         if(_loc5_ == null)
         {
            _loc5_ = this.initSkinProgram(camera,context3d,numJoints);
            camera.context3dCachedPrograms[_loc4_] = _loc5_;
         }
         return _loc5_;
      }
      
      private function initMeshProgram(camera:Camera3D, context3d:Context3D, makeShadows:Boolean) : Program3D
      {
         var _loc5_:String = null;
         var _loc9_:DirectionalLight = null;
         var _loc4_:String = meshProjectionShader("op");
         if(makeShadows)
         {
            _loc9_ = camera.shadowCaster;
            _loc4_ += _loc9_.attenuateVertexShader("v0",4);
            _loc5_ = _loc9_.attenuateFragmentShader("ft0","v0",0,1);
            _loc5_ = _loc5_ + "mul ft0, ft0, fc0 \nmov oc, ft0";
         }
         else
         {
            _loc5_ = "mov oc, fc0";
         }
         var _loc6_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,_loc4_,false);
         var _loc7_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,_loc5_,false);
         var _loc8_:Program3D = context3d.createProgram();
         _loc8_.upload(_loc6_,_loc7_);
         return _loc8_;
      }
      
      private function initSkinProgram(camera:Camera3D, context3d:Context3D, numJoints:uint) : Program3D
      {
         var _loc5_:String = null;
         var _loc4_:String = skinProjectionShader(numJoints,"op","vt0","vt1");
         _loc5_ = "mov oc, fc0";
         var _loc6_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,_loc4_,false);
         var _loc7_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,_loc5_,false);
         var _loc8_:Program3D = context3d.createProgram();
         _loc8_.upload(_loc6_,_loc7_);
         return _loc8_;
      }
      
      override alternativa3d function drawMesh(mesh:Mesh, camera:Camera3D) : void
      {
         var _loc5_:DirectionalLight = null;
         var _loc3_:Context3D = camera.view._context3d;
         var _loc4_:Boolean = mesh.useShadows && camera.shadowCaster != null && camera.shadowCaster.currentSplitHaveShadow;
         _loc3_.setProgram(this.getMeshProgram(camera,_loc3_,_loc4_));
         if(this._colorVector[3] < 1)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc3_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         else
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         }
         meshProjectionShaderSetup(_loc3_,mesh);
         if(_loc4_)
         {
            _loc5_ = camera.shadowCaster;
            _loc5_.attenuateProgramSetup(_loc3_,mesh,4,0,1);
         }
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,this._colorVector,1);
         _loc3_.setCulling(Context3DTriangleFace.FRONT);
         _loc3_.drawTriangles(mesh.geometry.indexBuffer,0,mesh.geometry.numTriangles);
         if(_loc4_)
         {
            _loc5_.attenuateProgramClean(_loc3_,0);
         }
         if(this._colorVector[3] < 1)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
            _loc3_.setDepthTest(true,Context3DCompareMode.LESS);
         }
      }
      
      public function set alpha(value:Number) : void
      {
         this._colorVector[3] = value;
      }
      
      public function get alpha() : Number
      {
         return this._colorVector[3];
      }
   }
}

Joint;

