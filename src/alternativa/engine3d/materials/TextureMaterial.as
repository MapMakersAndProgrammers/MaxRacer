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
   import flash.display3D.Context3DVertexBufferFormat;
   import flash.display3D.IndexBuffer3D;
   import flash.display3D.Program3D;
   import flash.display3D.VertexBuffer3D;
   import flash.display3D.textures.Texture;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class TextureMaterial extends Material
   {
      
      public var useMipmapping:Boolean = true;
      
      alternativa3d var texture3d:Texture;
      
      public var smooth:Boolean = true;
      
      public var transparent:Boolean = false;
      
      public var diffuseMapURL:String;
      
      public var repeat:Boolean = false;
      
      public var opacityMapURL:String;
      
      public function TextureMaterial(param1:Texture = null, param2:Boolean = false, param3:Boolean = false, param4:Boolean = true)
      {
         super();
         this.texture3d = param1;
         this.transparent = param2;
         this.repeat = param3;
         this.smooth = param4;
      }
      
      override alternativa3d function drawMesh(mesh:Mesh, camera:Camera3D) : void
      {
         var _loc5_:DirectionalLight = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:ByteArray = null;
         var _loc9_:ByteArray = null;
         var _loc10_:Program3D = null;
         if(this.texture3d == null)
         {
            return;
         }
         var _loc3_:Context3D = camera.view._context3d;
         var _loc4_:Boolean = mesh.useShadows && camera.shadowCaster != null && camera.shadowCaster.currentSplitHaveShadow;
         if(this.transparent)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc3_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         else
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         }
         if(mesh.omniesLength == 0)
         {
            _loc3_.setProgram(this.getMeshProgram(camera,_loc3_,_loc4_));
            meshProjectionShaderSetup(_loc3_,mesh);
            _loc3_.setVertexBufferAt(1,mesh.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
            if(_loc4_)
            {
               _loc5_ = camera.shadowCaster;
               _loc5_.attenuateProgramSetup(_loc3_,mesh,4,1,0);
            }
         }
         else
         {
            _loc3_.setVertexBufferAt(0,mesh.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
            _loc3_.setVertexBufferAt(1,mesh.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
            _loc3_.setVertexBufferAt(2,mesh.geometry.vertexBuffer,5,Context3DVertexBufferFormat.FLOAT_3);
            _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,mesh.projectionMatrix,true);
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,4,Vector.<Number>([0,0,0,1]),1);
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,5,mesh.omnies,mesh.omniesLength / 4);
            _loc6_ = "dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \nmov vt3, vc4.x \n";
            _loc7_ = 0;
            while(_loc7_ < mesh.omniesLength / 8)
            {
               _loc6_ += "sub vt0, vc" + int(5 + 2 * _loc7_) + ", va0 \n" + "dp3 vt1.x, vt0, vt0 \n" + "rsq vt1.x, vt1.x \n" + "div vt2.x, vc4.w, vt1.x \n" + "mul vt1, vt0, vt1.x \n" + "dp3 vt1.x, va2, vt1 \n" + "sat vt1.x, vt1.x \n" + "mul vt2.x, vt2.x, vc" + int(5 + 2 * _loc7_) + ".w \n" + "sub vt2.x, vc4.w, vt2.x \n" + "sat vt2.x, vt2.x \n" + "mul vt1.x, vt1.x, vt2.x \n" + "mul vt1.xyz, vc" + int(6 + 2 * _loc7_) + ".xyz, vt1.x \n" + "mul vt1.xyz, vc" + int(6 + 2 * _loc7_) + ".w, vt1.xyz \n" + "add vt3.xyz, vt3.xyz, vt1.xyz \n";
               _loc7_++;
            }
            _loc6_ += "add vt3.xyz, vt3.xyz, vt3.xyz \nmov v1, vt3 \nmov v0, va1";
            _loc8_ = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,_loc6_,false);
            _loc9_ = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft0, v0, fs0 <2d,clamp,linear,miplinear> \nmul ft0.xyz, ft0.xyz, v1.xyz \nmov oc, ft0",false);
            _loc10_ = _loc3_.createProgram();
            _loc10_.upload(_loc8_,_loc9_);
            _loc3_.setProgram(_loc10_);
         }
         _loc3_.setTextureAt(0,this.texture3d);
         _loc3_.setCulling(Context3DTriangleFace.FRONT);
         _loc3_.drawTriangles(mesh.geometry.indexBuffer,0,mesh.geometry.numTriangles);
         if(_loc4_)
         {
            _loc5_.attenuateProgramClean(_loc3_,1);
         }
         _loc3_.setVertexBufferAt(1,null);
         _loc3_.setTextureAt(0,null);
         if(this.transparent)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
            _loc3_.setDepthTest(true,Context3DCompareMode.LESS);
         }
      }
      
      public function set texture(param1:Texture) : void
      {
         this.texture3d = param1;
      }
      
      private function initMeshProgram(camera:Camera3D, context3d:Context3D, makeShadows:Boolean) : Program3D
      {
         var _loc9_:DirectionalLight = null;
         var _loc4_:String = meshProjectionShader("op") + "mov v0, va1 \n";
         var _loc5_:String = "tex ft0, v0, fs0 <2d," + (this.repeat ? "repeat" : "clamp") + "," + (this.smooth ? "linear" : "nearest") + "," + (this.useMipmapping ? "miplinear" : "mipnone") + "> \n";
         if(makeShadows)
         {
            _loc9_ = camera.shadowCaster;
            _loc4_ += _loc9_.attenuateVertexShader("v1",4);
            _loc5_ += _loc9_.attenuateFragmentShader("ft1","v1",1,0);
            _loc5_ = _loc5_ + "mul ft0, ft1, ft0 \nmov oc, ft0";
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
      
      private function getMeshProgram(camera:Camera3D, context3d:Context3D, makeShadows:Boolean) : Program3D
      {
         var _loc4_:String = "Tmesh" + (this.useMipmapping ? "M" : "m") + (this.repeat ? "R" : "r") + (this.smooth ? "S" : "s") + (makeShadows ? "1" : "0");
         var _loc5_:Program3D = camera.context3dCachedPrograms[_loc4_];
         if(_loc5_ == null)
         {
            _loc5_ = this.initMeshProgram(camera,context3d,makeShadows);
            camera.context3dCachedPrograms[_loc4_] = _loc5_;
         }
         return _loc5_;
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return this.transparent;
      }
      
      override alternativa3d function drawSkin(skin:Skin, camera:Camera3D, joints:Vector.<Joint>, numJoints:int, maxJoints:int, vertexBuffer:VertexBuffer3D, indexBuffer:IndexBuffer3D, numTriangles:int) : void
      {
         if(this.texture3d == null || numJoints < 1)
         {
            return;
         }
         var _loc9_:Context3D = camera.view._context3d;
         _loc9_.setProgram(this.getSkinProgram(camera,_loc9_,numJoints));
         if(this.transparent)
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc9_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         else
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         }
         skinProjectionShaderSetup(_loc9_,joints,numJoints,vertexBuffer);
         _loc9_.setVertexBufferAt(1,vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         _loc9_.setTextureAt(0,this.texture3d);
         _loc9_.setCulling(Context3DTriangleFace.FRONT);
         _loc9_.drawTriangles(indexBuffer,0,numTriangles);
         skinProjectionShaderClean(_loc9_,numJoints);
         _loc9_.setVertexBufferAt(1,null);
         if(this.transparent)
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
            _loc9_.setDepthTest(true,Context3DCompareMode.LESS);
         }
      }
      
      private function getSkinProgram(camera:Camera3D, context3d:Context3D, numJoints:uint) : Program3D
      {
         var _loc4_:String = "Tskin" + (this.repeat ? "R" : "r") + (this.smooth ? "S" : "s") + numJoints.toString();
         var _loc5_:Program3D = camera.context3dCachedPrograms[_loc4_];
         if(_loc5_ == null)
         {
            _loc5_ = this.initSkinProgram(context3d,numJoints);
            camera.context3dCachedPrograms[_loc4_] = _loc5_;
         }
         return _loc5_;
      }
      
      private function initSkinProgram(context3d:Context3D, numJoints:uint) : Program3D
      {
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,skinProjectionShader(numJoints,"op","vt0","vt1") + "mov v0, va1",false);
         var _loc4_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft0, v0, fs0 <2d," + (this.repeat ? "repeat" : "clamp") + "," + (this.smooth ? "linear" : "nearest") + ",miplinear> \n" + "mov oc, ft0",false);
         var _loc5_:Program3D = context3d.createProgram();
         _loc5_.upload(_loc3_,_loc4_);
         return _loc5_;
      }
      
      public function get texture() : Texture
      {
         return this.texture3d;
      }
   }
}

Joint;

