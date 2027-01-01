package alternativa.engine3d.materials
{
   import alternativa.engine3d.lights.DirectionalLight;
   import alternativa.engine3d.objects.Skin;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.objects.Joint;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.core.Fog;
   import alternativa.engine3d.alternativa3d;
   import flash.display.BitmapData;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DBlendFactor;
   import flash.display3D.Context3DCompareMode;
   import flash.display3D.Context3DProgramType;
   import flash.display3D.Context3DTriangleFace;
   import flash.display3D.Context3DVertexBufferFormat;
   import flash.display3D.IndexBuffer3D;
   import flash.display3D.Program3D;
   import flash.display3D.VertexBuffer3D;
   import flash.display3D.textures.CubeTexture;
   import flash.display3D.textures.Texture;
   import flash.geom.Matrix;
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class CommonMaterial extends Material
   {
      
      private static const DIFFUSE:int = 0;
      
      private static const LIGHTING:int = 1;
      
      private static const SHADOW:int = 2;
      
      private static const DIFFUSE_LIGHTING:int = 3;
      
      private static const SPECULAR:int = 4;
      
      private static const name_L0:int = 5;
      
      private static const AMBIENT_CUBE:int = 6;
      
      private static const ALL:int = 7;
      
      private static var debugMode:int = 7;
      
      private static var vector:Vector.<Number> = Vector.<Number>([0,1,0,1]);
      
      private var opacity3D:Texture;
      
      public var useTangents:Boolean = true;
      
      public var ambientCube:CubeTexture;
      
      public var emission3D:Texture;
      
      public var specular3D:Texture;
      
      public var useSpecularMap:Boolean = true;
      
      public var diffuse3D:Texture;
      
      public var specularMapURL:String;
      
      public var repeat:Boolean = true;
      
      public var normals3D:Texture;
      
      public var opacityMapURL:String;
      
      public var ambient:Number = 0;
      
      public var emissionMapURL:String;
      
      public var shadows:Boolean = false;
      
      public var flipX:Boolean = false;
      
      public var flipY:Boolean = false;
      
      public var diffuseMapURL:String;
      
      public var normalMapURL:String;
      
      public var emissionChannel:uint = 0;
      
      public var glossiness:Number = 50;
      
      public function CommonMaterial()
      {
         super();
         alternativa3d::castShadow = true;
      }
      
      public static function uploadTextureWithMipmaps(dest:Texture, src:BitmapData) : void
      {
         var _loc3_:int = src.width;
         var _loc4_:int = src.height;
         var _loc5_:int = 0;
         var _loc6_:BitmapData = new BitmapData(src.width,src.height);
         var _loc7_:Matrix = new Matrix();
         while(_loc3_ > 1 && _loc4_ > 1)
         {
            _loc6_.draw(src,_loc7_,null,null,null,true);
            dest.uploadFromBitmapData(_loc6_,_loc5_);
            _loc7_.scale(0.5,0.5);
            _loc5_++;
            _loc3_ >>= 1;
            _loc4_ >>= 1;
         }
         _loc6_.dispose();
      }
      
      public static function reset() : void
      {
         debugMode = ALL;
      }
      
      public static function nextDebugMode() : void
      {
         debugMode = debugMode == 7 ? 0 : int(debugMode + 1);
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return this.opacity3D != null;
      }
      
      override alternativa3d function drawSkin(param1:Skin, param2:Camera3D, param3:Vector.<Joint>, param4:int, param5:int, param6:VertexBuffer3D, param7:IndexBuffer3D, param8:int) : void
      {
         var _loc11_:DirectionalLight = null;
         var _loc12_:DirectionalLight = null;
         var _loc13_:Matrix3D = null;
         var _loc14_:Vector3D = null;
         var _loc15_:Vector3D = null;
         var _loc16_:Matrix3D = null;
         if(this.diffuse3D == null || this.normals3D == null)
         {
            return;
         }
         var _loc9_:Context3D = param2.view._context3d;
         var _loc10_:Boolean = param1.useShadows && param2.shadowCaster != null && param2.shadowCaster.currentSplitHaveShadow && this.shadows;
         _loc9_.setProgram(this.getMeshProgram(param2,_loc9_,_loc10_));
         if(this.opacity3D != null)
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc9_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         _loc9_.setVertexBufferAt(0,param6,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc9_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
         _loc9_.setVertexBufferAt(1,param6,3,Context3DVertexBufferFormat.FLOAT_2);
         if(this.useTangents)
         {
            _loc9_.setVertexBufferAt(2,param6,5,Context3DVertexBufferFormat.FLOAT_4);
            _loc9_.setVertexBufferAt(3,param6,9,Context3DVertexBufferFormat.FLOAT_3);
         }
         if(this.emissionChannel > 0)
         {
            _loc9_.setVertexBufferAt(4,param1.geometry.additionalUVChannels,0,Context3DVertexBufferFormat.FLOAT_2);
         }
         _loc9_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,Vector.<Number>([0.5,this.glossiness,this.ambient,1]),1);
         if(_loc10_)
         {
            _loc11_ = param2.shadowCaster;
            _loc11_.attenuateProgramSetup(_loc9_,param1,12,5,2);
         }
         if(param2.numDirectionalLights > 0)
         {
            _loc12_ = param2.directionalLights[0];
            _loc13_ = param1.cameraMatrix.clone();
            _loc13_.append(_loc12_.lightMatrix);
            _loc13_.invert();
            _loc14_ = _loc13_.deltaTransformVector(Vector3D.Z_AXIS);
            _loc14_.normalize();
            if(this.useTangents)
            {
               _loc9_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,5,Vector.<Number>([-_loc14_.x,-_loc14_.y,-_loc14_.z,1]),1);
            }
            else
            {
               _loc9_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,Vector.<Number>([-_loc14_.x,-_loc14_.y,-_loc14_.z,1]),1);
            }
            _loc13_.identity();
            _loc13_.append(param1.cameraMatrix);
            _loc13_.invert();
            _loc15_ = _loc13_.position;
            _loc9_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,4,Vector.<Number>([_loc15_.x,_loc15_.y,_loc15_.z,1]),1);
            _loc9_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,6,vector,1);
            _loc9_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,3,_loc12_.color,1);
         }
         else
         {
            _loc9_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,Vector.<Number>([0,0,1,1]),1);
         }
         if(param2.fog != null)
         {
            param2.fog.evaluateProgramSetup(_loc9_,param1,16,17,4);
         }
         _loc9_.setTextureAt(0,this.diffuse3D);
         _loc9_.setTextureAt(1,this.normals3D);
         if(this.opacity3D != null)
         {
            _loc9_.setTextureAt(2,this.opacity3D);
         }
         if(this.emission3D != null)
         {
            _loc9_.setTextureAt(3,this.emission3D);
         }
         if(this.useSpecularMap && this.specular3D != null)
         {
            _loc9_.setTextureAt(4,this.specular3D);
         }
         if(this.ambientCube != null)
         {
            _loc16_ = param1.cameraMatrix.clone();
            _loc16_.append(param2.globalMatrix);
            _loc16_.invert();
            _loc9_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,8,_loc16_);
            _loc9_.setTextureAt(6,this.ambientCube);
         }
         _loc9_.setCulling(Context3DTriangleFace.FRONT);
         _loc9_.drawTriangles(param7,0,param8);
         if(_loc10_)
         {
            _loc11_.attenuateProgramClean(_loc9_,5);
         }
         _loc9_.setVertexBufferAt(1,null);
         if(this.useTangents)
         {
            _loc9_.setVertexBufferAt(2,null);
            _loc9_.setVertexBufferAt(3,null);
         }
         if(this.emissionChannel > 0)
         {
            _loc9_.setVertexBufferAt(4,null);
         }
         if(this.opacity3D != null)
         {
            _loc9_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
            _loc9_.setDepthTest(true,Context3DCompareMode.LESS);
         }
      }
      
      public function set opacityTexture(param1:Texture) : void
      {
         this.opacity3D = param1;
         castShadow = param1 == null;
      }
      
      private function getFragmentShader(param1:Fog, param2:Boolean, param3:DirectionalLight) : String
      {
         var _loc4_:String = "";
         _loc4_ = _loc4_ + ("tex ft0, v0, fs0 <2d, " + (this.repeat ? "repeat" : "clamp") + ", linear, miplinear> \n");
         if(this.opacity3D != null)
         {
            _loc4_ += "tex ft1, v0, fs2 <2d, " + (this.repeat ? "repeat" : "clamp") + ", linear, miplinear> \n" + "mov ft0.w, ft1.x \n";
         }
         if(debugMode == DIFFUSE)
         {
            return _loc4_ + "mov oc, ft0";
         }
         _loc4_ += "tex ft1, v0, fs1 <2d, " + (this.repeat ? "repeat" : "clamp") + ", linear, miplinear> \n";
         _loc4_ = _loc4_ + "sub ft1, ft1, fc0.xxxx \n";
         _loc4_ = _loc4_ + "add ft1, ft1, ft1 \n";
         if(this.flipX || this.flipY)
         {
            _loc4_ += this.flipX && this.flipY ? "neg ft1.xy, ft1.xy \n" : (this.flipX ? "neg ft1.x, ft1.x \n" : "neg ft1.y, ft1.y \n");
         }
         if(this.useTangents)
         {
            _loc4_ += "nrm ft4.xyz, v2.xyz \n";
            _loc4_ = _loc4_ + "mov ft4.w, fc0.w \n";
            _loc4_ = _loc4_ + "dp3 ft2, ft1, ft4 \n";
         }
         else
         {
            _loc4_ += "dp3 ft2, ft1, fc1 \n";
         }
         _loc4_ += "sat ft2.x, ft2.x \n";
         if(debugMode == LIGHTING)
         {
            _loc4_ += "mov ft2.w, fc0.w\n";
            _loc4_ = _loc4_ + "mov ft2.xyz, ft2.xxx\n";
            return _loc4_ + "mov oc, ft2";
         }
         if(param2)
         {
            _loc4_ += param3.attenuateFragmentShader("ft5","v3",5,2);
            if(debugMode == SHADOW)
            {
               return _loc4_ + "mov oc, ft5";
            }
            _loc4_ += "mul ft2.x, ft2.x, ft5.x \n";
         }
         else if(debugMode == SHADOW)
         {
            _loc4_ += "mov ft5, fc0.wwww\n";
            return _loc4_ + "mov oc, ft5";
         }
         if(this.ambient > 0)
         {
            _loc4_ += "add ft2.x, ft2.x, fc0.z \n";
         }
         if(this.emission3D != null)
         {
            _loc4_ += "tex ft3, " + (this.emissionChannel > 0 ? "v4" : "v0") + ", fs3 <2d, " + (this.repeat ? "repeat" : "clamp") + ", linear, miplinear> \n" + "add ft3, ft3, ft3 \n" + "add ft2.x, ft2.x, ft3.x \n";
         }
         _loc4_ += "mul ft2, ft2.xxxx, fc3 \n";
         if(this.ambientCube != null)
         {
            _loc4_ += "tex ft3, v5, fs6 <cube, linear, mipnone>\n";
            if(debugMode == AMBIENT_CUBE)
            {
               return _loc4_ + "mov oc, ft3 \n";
            }
            if(debugMode == ALL)
            {
               _loc4_ += "add ft2, ft2, ft3\n";
            }
         }
         _loc4_ += "mul ft0.xyz, ft0.xyz, ft2.xyz \n";
         if(debugMode == DIFFUSE_LIGHTING)
         {
            return _loc4_ + "mov oc, ft0";
         }
         if(this.useSpecularMap && this.specular3D != null)
         {
            _loc4_ += "nrm ft2.xyz, v1.xyz \n";
            if(this.useTangents)
            {
               _loc4_ += "add ft2, ft2, ft4 \n";
            }
            else
            {
               _loc4_ += "add ft2, ft2, fc1 \n";
            }
            _loc4_ += "nrm ft2.xyz, ft2.xyz \ndp3 ft2, ft2, ft1 \nsat ft2.x, ft2.x \npow ft2.x, ft2.x, fc0.y \n";
            _loc4_ = _loc4_ + "mul ft2, ft2.x, fc3 \n";
            _loc4_ = _loc4_ + ("tex ft1, v0, fs4 <2d, " + (this.repeat ? "repeat" : "clamp") + ", linear, miplinear> \n" + "mul ft2, ft2, ft1.x \n");
            if(debugMode == SPECULAR)
            {
               return _loc4_ + "mov oc, ft2";
            }
            if(param2)
            {
               _loc4_ += "mul ft2, ft2, ft5.x \n";
            }
            _loc4_ += "add ft0.xyz, ft0.xyz, ft2.xxx \n";
         }
         else if(debugMode == SPECULAR)
         {
            _loc4_ += "mov ft2.x, fc1.w \n";
            _loc4_ = _loc4_ + "neg ft0.xyz, ft2.x \n";
            return _loc4_ + "mov oc, ft0";
         }
         if(param1 != null)
         {
            _loc4_ += param1.evaluateFragmentShader("v6","ft0","ft1","ft2",4);
         }
         return _loc4_ + "mov oc, ft0";
      }
      
      override alternativa3d function drawMesh(mesh:Mesh, camera:Camera3D) : void
      {
         var _loc5_:DirectionalLight = null;
         var _loc6_:DirectionalLight = null;
         var _loc7_:Matrix3D = null;
         var _loc8_:Vector3D = null;
         var _loc9_:Vector3D = null;
         var _loc10_:Matrix3D = null;
         if(this.diffuse3D == null || this.normals3D == null)
         {
            return;
         }
         var _loc3_:Context3D = camera.view._context3d;
         var _loc4_:Boolean = mesh.useShadows && camera.shadowCaster != null && camera.shadowCaster.currentSplitHaveShadow && this.shadows;
         _loc3_.setProgram(this.getMeshProgram(camera,_loc3_,_loc4_));
         if(this.opacity3D != null)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc3_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         meshProjectionShaderSetup(_loc3_,mesh);
         _loc3_.setVertexBufferAt(1,mesh.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         if(this.useTangents)
         {
            _loc3_.setVertexBufferAt(2,mesh.geometry.vertexBuffer,5,Context3DVertexBufferFormat.FLOAT_4);
            _loc3_.setVertexBufferAt(3,mesh.geometry.vertexBuffer,9,Context3DVertexBufferFormat.FLOAT_3);
         }
         if(this.emissionChannel > 0)
         {
            _loc3_.setVertexBufferAt(4,mesh.geometry.additionalUVChannels,0,Context3DVertexBufferFormat.FLOAT_2);
         }
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,Vector.<Number>([0.5,this.glossiness,this.ambient,1]),1);
         if(_loc4_)
         {
            _loc5_ = camera.shadowCaster;
            _loc5_.attenuateProgramSetup(_loc3_,mesh,12,5,2);
         }
         else
         {
            _loc3_.setTextureAt(5,null);
         }
         if(camera.numDirectionalLights > 0)
         {
            _loc6_ = camera.directionalLights[0];
            _loc7_ = mesh.cameraMatrix.clone();
            _loc7_.append(_loc6_.lightMatrix);
            _loc7_.invert();
            _loc8_ = _loc7_.deltaTransformVector(Vector3D.Z_AXIS);
            _loc8_.normalize();
            if(this.useTangents)
            {
               _loc3_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,5,Vector.<Number>([-_loc8_.x,-_loc8_.y,-_loc8_.z,1]),1);
            }
            else
            {
               _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,Vector.<Number>([-_loc8_.x,-_loc8_.y,-_loc8_.z,1]),1);
            }
            _loc7_.identity();
            _loc7_.append(mesh.cameraMatrix);
            _loc7_.invert();
            _loc9_ = _loc7_.position;
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,4,Vector.<Number>([_loc9_.x,_loc9_.y,_loc9_.z,1]),1);
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,6,Vector.<Number>([0,1,0,1]),1);
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,3,_loc6_.color,1);
         }
         else
         {
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,Vector.<Number>([0,0,1,1]),1);
         }
         if(camera.fog != null)
         {
            camera.fog.evaluateProgramSetup(_loc3_,mesh,16,17,4);
         }
         _loc3_.setTextureAt(0,this.diffuse3D);
         if(debugMode != DIFFUSE)
         {
            _loc3_.setTextureAt(1,this.normals3D);
            if(this.useSpecularMap)
            {
               _loc3_.setTextureAt(4,this.specular3D);
            }
            else
            {
               _loc3_.setTextureAt(4,null);
            }
            if(this.ambientCube != null)
            {
               _loc10_ = mesh.cameraMatrix.clone();
               _loc10_.append(camera.globalMatrix);
               _loc10_.invert();
               _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,8,_loc10_);
               _loc3_.setTextureAt(6,this.ambientCube);
            }
            else
            {
               _loc3_.setTextureAt(6,null);
            }
            _loc3_.setTextureAt(3,this.emission3D);
         }
         else
         {
            _loc3_.setTextureAt(1,null);
            _loc3_.setTextureAt(3,null);
            _loc3_.setTextureAt(4,null);
            _loc3_.setTextureAt(6,null);
         }
         _loc3_.setTextureAt(2,this.opacity3D);
         _loc3_.setCulling(Context3DTriangleFace.FRONT);
         _loc3_.drawTriangles(mesh.geometry.indexBuffer,0,mesh.geometry.numTriangles);
         if(_loc4_)
         {
            _loc5_.attenuateProgramClean(_loc3_,5);
         }
         camera.view.clearUnusedTextures(7);
         _loc3_.setVertexBufferAt(1,null);
         if(this.useTangents)
         {
            _loc3_.setVertexBufferAt(2,null);
            _loc3_.setVertexBufferAt(3,null);
         }
         if(this.emissionChannel > 0)
         {
            _loc3_.setVertexBufferAt(4,null);
         }
         if(this.opacity3D != null)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
            _loc3_.setDepthTest(true,Context3DCompareMode.LESS);
         }
      }
      
      private function initMeshProgram(camera:Camera3D, context3d:Context3D, makeShadows:Boolean) : Program3D
      {
         var _loc4_:DirectionalLight = null;
         if(makeShadows)
         {
            _loc4_ = camera.shadowCaster;
         }
         var _loc5_:String = meshProjectionShader("op") + "mov v0, va1 \n";
         if(this.useTangents)
         {
            _loc5_ += "mov vt2, va3 \ncrs vt0.xyz, vt2, va2 \nmov vt0.w, va2.w \nsub vt1, vc4, va0 \ndp3 v1.x, vt1, va2 \ndp3 v1.y, vt1, vt0 \ndp3 v1.z, vt1, va3 \nmov v1.w, vc5.w \ndp3 v2.x, vc5, va2 \ndp3 v2.y, vc5, vt0 \ndp3 v2.z, vc5, va3 \nmov v2.w, vc5.w \n";
         }
         else
         {
            _loc5_ += "sub v1, vc4, va0 \n";
         }
         if(this.emissionChannel > 0)
         {
            _loc5_ += "mov v4, va4 \n";
         }
         if(makeShadows)
         {
            _loc5_ += _loc4_.attenuateVertexShader("v3",12);
         }
         if(this.ambientCube != null)
         {
            _loc5_ += "dp3 vt0.x, va3, vc8 \ndp3 vt0.y, va3, vc9 \ndp3 vt0.z, va3, vc10 \ndp3 vt0.w, va3, vc11 \nneg vt0.y, vt0.y\nmov v5, vt0 \n";
         }
         var _loc6_:Fog = camera.fog;
         if(_loc6_ != null)
         {
            _loc5_ += _loc6_.evaluateVertexShader("v6","vt0",16,17);
         }
         var _loc7_:String = this.getFragmentShader(_loc6_,makeShadows,_loc4_);
         var _loc8_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,_loc5_,false);
         var _loc9_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,_loc7_,false);
         var _loc10_:Program3D = context3d.createProgram();
         _loc10_.upload(_loc8_,_loc9_);
         return _loc10_;
      }
      
      private function getMeshProgram(camera:Camera3D, context3d:Context3D, makeShadows:Boolean) : Program3D
      {
         var _loc4_:String = "Cmesh" + debugMode.toString() + (this.repeat ? "R" : "r") + (this.useTangents ? "T" : "t") + (this.opacity3D != null ? "O" : "o") + (this.emission3D != null ? "E" : "e") + (this.useSpecularMap && this.specular3D != null ? "S" : "s") + (this.flipX ? "X" : "x") + (this.flipY ? "Y" : "y") + (this.emissionChannel > 0 ? "E" : "e") + (this.ambientCube != null ? "A" : "a") + (makeShadows ? "1" : "0") + (camera.fog != null ? "F" : "f");
         var _loc5_:Program3D = camera.context3dCachedPrograms[_loc4_];
         if(_loc5_ == null)
         {
            _loc5_ = this.initMeshProgram(camera,context3d,makeShadows);
            camera.context3dCachedPrograms[_loc4_] = _loc5_;
         }
         return _loc5_;
      }
      
      public function get opacityTexture() : Texture
      {
         return this.opacity3D;
      }
   }
}

Joint;

