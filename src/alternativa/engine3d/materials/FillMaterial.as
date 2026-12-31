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
      
      public function FillMaterial(param1:int = 8355711, param2:Number = 1, param3:Number = -1, param4:int = 16777215)
      {
         super();
         this._color = param1;
         this._colorVector[0] = (param1 >> 16 & 0xFF) / 255;
         this._colorVector[1] = (param1 >> 8 & 0xFF) / 255;
         this._colorVector[2] = (param1 & 0xFF) / 255;
         this._colorVector[3] = param2;
      }
      
      override alternativa3d function drawSkin(param1:Skin, param2:Camera3D, param3:Vector.<Joint>, param4:int, param5:int, param6:VertexBuffer3D, param7:IndexBuffer3D, param8:int) : void
      {
         if(param4 < 1)
         {
            return;
         }
         var _loc9_:Context3D = param2.view._context3d;
         _loc9_.setProgram(this.getSkinProgram(param2,_loc9_,param4));
         if(this._colorVector[3] < 1)
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc9_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         else
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         }
         skinProjectionShaderSetup(_loc9_,param3,param4,param6);
         _loc9_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,this._colorVector,1);
         _loc9_.setCulling(Context3DTriangleFace.FRONT);
         _loc9_.drawTriangles(param7,0,param8);
         skinProjectionShaderClean(_loc9_,param4);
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
      
      public function set color(param1:int) : void
      {
         this._color = param1;
         this._colorVector[0] = (this.color >> 16 & 0xFF) / 255;
         this._colorVector[1] = (this.color >> 8 & 0xFF) / 255;
         this._colorVector[2] = (this.color & 0xFF) / 255;
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return this._colorVector[3] < 1;
      }
      
      private function getMeshProgram(param1:Camera3D, param2:Context3D, param3:Boolean) : Program3D
      {
         var _loc4_:String = null;
         if(param3)
         {
            _loc4_ = "Fmesh" + param1.shadowCaster.getKey();
         }
         else
         {
            _loc4_ = "Fmesh";
         }
         var _loc5_:Program3D = param1.context3dCachedPrograms[_loc4_];
         if(_loc5_ == null)
         {
            _loc5_ = this.initMeshProgram(param1,param2,param3);
            param1.context3dCachedPrograms[_loc4_] = _loc5_;
         }
         return _loc5_;
      }
      
      private function getSkinProgram(param1:Camera3D, param2:Context3D, param3:uint) : Program3D
      {
         var _loc4_:String = "Fskin" + param3.toString() + ":" + param1.numDirectionalLights.toString();
         var _loc5_:Program3D = param1.context3dCachedPrograms[_loc4_];
         if(_loc5_ == null)
         {
            _loc5_ = this.initSkinProgram(param1,param2,param3);
            param1.context3dCachedPrograms[_loc4_] = _loc5_;
         }
         return _loc5_;
      }
      
      private function initMeshProgram(param1:Camera3D, param2:Context3D, param3:Boolean) : Program3D
      {
         var _loc5_:String = null;
         var _loc9_:DirectionalLight = null;
         var _loc4_:String = meshProjectionShader("op");
         if(param3)
         {
            _loc9_ = param1.shadowCaster;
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
         var _loc8_:Program3D = param2.createProgram();
         _loc8_.upload(_loc6_,_loc7_);
         return _loc8_;
      }
      
      private function initSkinProgram(param1:Camera3D, param2:Context3D, param3:uint) : Program3D
      {
         var _loc5_:String = null;
         var _loc4_:String = skinProjectionShader(param3,"op","vt0","vt1");
         _loc5_ = "mov oc, fc0";
         var _loc6_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,_loc4_,false);
         var _loc7_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,_loc5_,false);
         var _loc8_:Program3D = param2.createProgram();
         _loc8_.upload(_loc6_,_loc7_);
         return _loc8_;
      }
      
      override alternativa3d function drawMesh(param1:Mesh, param2:Camera3D) : void
      {
         var _loc5_:DirectionalLight = null;
         var _loc3_:Context3D = param2.view._context3d;
         var _loc4_:Boolean = param1.useShadows && param2.shadowCaster != null && param2.shadowCaster.currentSplitHaveShadow;
         _loc3_.setProgram(this.getMeshProgram(param2,_loc3_,_loc4_));
         if(this._colorVector[3] < 1)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc3_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         else
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         }
         meshProjectionShaderSetup(_loc3_,param1);
         if(_loc4_)
         {
            _loc5_ = param2.shadowCaster;
            _loc5_.attenuateProgramSetup(_loc3_,param1,4,0,1);
         }
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,this._colorVector,1);
         _loc3_.setCulling(Context3DTriangleFace.FRONT);
         _loc3_.drawTriangles(param1.geometry.indexBuffer,0,param1.geometry.numTriangles);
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
      
      public function set alpha(param1:Number) : void
      {
         this._colorVector[3] = param1;
      }
      
      public function get alpha() : Number
      {
         return this._colorVector[3];
      }
   }
}

Joint;

