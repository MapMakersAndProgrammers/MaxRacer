package alternativa.engine3d.lights
{
   import alternativa.engine3d.materials.GridMaterial;
   import alternativa.engine3d.materials.TextureMaterial;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DProgramType;
   import flash.display3D.Context3DTextureFormat;
   import flash.display3D.textures.Texture;
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   import flash.utils.getTimer;
   
   use namespace alternativa3d;
   
   public class DirectionalLight extends Light3D
   {
      
      private static var dummy:Texture;
      
      public static var name_K9:Boolean = false;
      
      public var shadowLambda:Number = 1;
      
      private var far:Number;
      
      public var debugShadowMaterial:GridMaterial;
      
      private var shadowMap:Texture;
      
      public var options:Vector.<Number> = Vector.<Number>([0.007,10000,1,0]);
      
      public var debugMaterial:TextureMaterial;
      
      private var near:Number;
      
      alternativa3d var currentSplitHaveShadow:Boolean = false;
      
      public var useSingle:Boolean = false;
      
      alternativa3d var currentSplitFar:Number;
      
      public var numSplits:uint;
      
      alternativa3d var uvMatrix:Matrix3D = new Matrix3D();
      
      private var _width:uint;
      
      alternativa3d var frustumMinX:Number;
      
      alternativa3d var frustumMinY:Number;
      
      alternativa3d var frustumMinZ:Number;
      
      private var _height:uint;
      
      public var createTextures:Boolean = false;
      
      alternativa3d var globalVector:Vector3D;
      
      public var color:Vector.<Number> = Vector.<Number>([1,1,1,1]);
      
      alternativa3d var currentSplitNear:Number;
      
      alternativa3d var frustumMaxX:Number;
      
      alternativa3d var frustumMaxY:Number;
      
      alternativa3d var frustumMaxZ:Number;
      
      alternativa3d var lightMatrix:Matrix3D = new Matrix3D();
      
      public function DirectionalLight(width:uint, height:uint, near:Number, far:Number, numSplits:uint = 4)
      {
         super();
         this._width = width;
         this._height = height;
         this.near = near;
         this.far = far;
         this.numSplits = numSplits;
      }
      
      alternativa3d function attenuateProgramSetup(context3d:Context3D, obj:Object3D, const4x4:uint, texture:uint, constF2:uint) : void
      {
         var _loc6_:Matrix3D = obj.cameraMatrix.clone();
         _loc6_.append(this.lightMatrix);
         context3d.setTextureAt(texture,this.shadowMap);
         context3d.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,const4x4,_loc6_,true);
         if(this.debugShadowMaterial != null)
         {
            this.debugShadowMaterial.evaluateProgramSetupSimple(context3d,constF2,texture);
         }
         else
         {
            this.options[1] = -this.options[0];
            context3d.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,constF2,this.options,1);
         }
      }
      
      alternativa3d function getKey() : String
      {
         return this.debugShadowMaterial != null ? "D" : "d" + (name_K9 ? "S" : "s");
      }
      
      alternativa3d function attenuateFragmentShader(result4:String, v4:String, texture:uint, const0:uint) : String
      {
         if(this.debugShadowMaterial != null)
         {
            return this.debugShadowMaterial.evaluateFragmentShaderSimple(result4,v4,const0,texture);
         }
         if(name_K9)
         {
            return "tex " + result4 + ", " + v4 + ", fs" + texture.toString() + " <2d," + (this.useSingle ? "single," : "") + "clamp, nearest> \n";
         }
         return "tex " + result4 + ", " + v4 + ", fs" + texture.toString() + " <2d," + (this.useSingle ? "single," : "") + "clamp,linear> \n" + "mul " + result4 + ".z, " + v4 + ".z, fc" + const0.toString() + ".y \n" + "exp " + result4 + ".z, " + result4 + ".z \n" + "mul " + result4 + ".z, " + result4 + ".x, " + result4 + ".z \n" + "sat " + result4 + ".z, " + result4 + ".z \n" + "mov " + result4 + ", " + result4 + ".zzzz \n";
      }
      
      alternativa3d function attenuateProgramClean(context3d:Context3D, texture:uint) : void
      {
      }
      
      alternativa3d function attenuateVertexShader(param1:String, param2:uint, param3:String = "va0") : String
      {
         return "dp4 " + param1 + ".x, " + param3 + ", vc" + param2 + " \n" + "dp4 " + param1 + ".y, " + param3 + ", vc" + (param2 + 1) + " \n" + "dp4 " + param1 + ".z, " + param3 + ", vc" + (param2 + 2) + " \n" + "dp4 " + param1 + ".w, " + param3 + ", vc" + (param2 + 3) + " \n";
      }
      
      alternativa3d function update(param1:Camera3D, param2:Object3D, param3:Context3D, param4:int) : void
      {
         var _loc9_:Vector3D = null;
         composeMatrix();
         var _loc5_:Object3D = this;
         while(_loc5_._parent != null)
         {
            _loc5_ = _loc5_._parent;
            _loc5_.composeMatrix();
            cameraMatrix.append(_loc5_.cameraMatrix);
         }
         this.globalVector = cameraMatrix.deltaTransformVector(Vector3D.Z_AXIS);
         cameraMatrix.invert();
         var _loc6_:Number = param1.view._width / 2 / param1.focalLength;
         var _loc7_:Number = param1.view._height / 2 / param1.focalLength;
         var _loc8_:Vector.<Vector3D> = new Vector.<Vector3D>();
         _loc8_[0] = new Vector3D(-_loc6_,-_loc7_,0);
         _loc8_[1] = new Vector3D(_loc6_,-_loc7_,0);
         _loc8_[2] = new Vector3D(_loc6_,_loc7_,0);
         _loc8_[3] = new Vector3D(-_loc6_,_loc7_,0);
         var _loc10_:Vector3D = new Vector3D();
         var _loc11_:Number = param1.nearClipping < this.near ? this.near : param1.nearClipping;
         var _loc12_:Number = param1.farClipping < this.far ? param1.farClipping : this.far;
         this.frustumMinX = Number.MAX_VALUE;
         this.frustumMinY = Number.MAX_VALUE;
         this.frustumMinZ = Number.MAX_VALUE;
         this.frustumMaxX = -Number.MAX_VALUE;
         this.frustumMaxY = -Number.MAX_VALUE;
         this.frustumMaxZ = -Number.MAX_VALUE;
         var _loc13_:Number = param4 / this.numSplits;
         var _loc14_:Number = this.shadowLambda * _loc11_ * Math.pow(_loc12_ / _loc11_,_loc13_) + (1 - this.shadowLambda) * (_loc11_ + _loc13_ * (_loc12_ - _loc11_));
         var _loc15_:Number = (param4 + 1) / this.numSplits;
         var _loc16_:Number = this.shadowLambda * _loc11_ * Math.pow(_loc12_ / _loc11_,_loc15_) + (1 - this.shadowLambda) * (_loc11_ + _loc15_ * (_loc12_ - _loc11_));
         this.currentSplitNear = _loc14_;
         this.currentSplitFar = _loc16_;
         projectionMatrix.identity();
         projectionMatrix.append(param1.globalMatrix);
         projectionMatrix.append(cameraMatrix);
         var _loc17_:int = 0;
         while(_loc17_ < 8)
         {
            if(_loc17_ < 4)
            {
               _loc9_ = _loc8_[_loc17_];
               _loc10_.x = _loc9_.x * _loc14_;
               _loc10_.y = _loc9_.y * _loc14_;
               _loc10_.z = _loc14_;
            }
            else
            {
               _loc9_ = _loc8_[_loc17_ - 4];
               _loc10_.x = _loc9_.x * _loc16_;
               _loc10_.y = _loc9_.y * _loc16_;
               _loc10_.z = _loc16_;
            }
            _loc9_ = projectionMatrix.transformVector(_loc10_);
            if(_loc9_.x < this.frustumMinX)
            {
               this.frustumMinX = _loc9_.x;
            }
            else if(_loc9_.x > this.frustumMaxX)
            {
               this.frustumMaxX = _loc9_.x;
            }
            if(_loc9_.y < this.frustumMinY)
            {
               this.frustumMinY = _loc9_.y;
            }
            else if(_loc9_.y > this.frustumMaxY)
            {
               this.frustumMaxY = _loc9_.y;
            }
            if(_loc9_.z > this.frustumMaxZ)
            {
               this.frustumMaxZ = _loc9_.z;
            }
            _loc17_++;
         }
         this.frustumMinZ = 0;
         var _loc18_:Number = 1 / this._width;
         var _loc19_:Vector.<Number> = new Vector.<Number>(16);
         _loc19_[0] = 2 / (this.frustumMaxX - this.frustumMinX);
         _loc19_[5] = 2 / (this.frustumMaxY - this.frustumMinY);
         _loc19_[10] = 1 / (this.frustumMaxZ - this.frustumMinZ);
         _loc19_[12] = -0.5 * (this.frustumMaxX + this.frustumMinX) * _loc19_[0];
         _loc19_[13] = -0.5 * (this.frustumMaxY + this.frustumMinY) * _loc19_[5];
         _loc19_[14] = -this.frustumMinZ / (this.frustumMaxZ - this.frustumMinZ);
         _loc19_[15] = 1;
         projectionMatrix.rawData = _loc19_;
         _loc19_[0] = 1 / (this.frustumMaxX - this.frustumMinX);
         if(this.useSingle)
         {
            _loc19_[5] = 1 / (this.frustumMaxY - this.frustumMinY);
         }
         else
         {
            _loc19_[5] = -1 / (this.frustumMaxY - this.frustumMinY);
         }
         _loc19_[12] = 0.5 - 0.5 * (this.frustumMaxX + this.frustumMinX) * _loc19_[0];
         _loc19_[13] = 0.5 - 0.5 * (this.frustumMaxY + this.frustumMinY) * _loc19_[5];
         this.uvMatrix = new Matrix3D(_loc19_);
         this.lightMatrix.identity();
         this.lightMatrix.append(param1.globalMatrix);
         this.lightMatrix.append(cameraMatrix);
         this.lightMatrix.append(this.uvMatrix);
         if(this.debugShadowMaterial != null)
         {
            this.debugShadowMaterial.update(param3);
         }
         this.currentSplitHaveShadow = false;
         var _loc20_:int = getTimer();
         if(_loc5_ != this && _loc5_.visible && _loc5_.useShadows)
         {
            _loc5_.composeMatrix();
            _loc5_.cameraMatrix.append(cameraMatrix);
            if(_loc5_.cullingInLight(this,63) >= 0)
            {
               _loc5_.drawInShadowMap(param1,this);
            }
         }
         if(this.currentSplitHaveShadow)
         {
            param3.setRenderToBackBuffer();
         }
      }
      
      alternativa3d function calcLightMatrix(param1:Camera3D, param2:Object3D) : void
      {
         composeMatrix();
         var _loc3_:Object3D = this;
         while(_loc3_._parent != null)
         {
            _loc3_ = _loc3_._parent;
            _loc3_.composeMatrix();
            cameraMatrix.append(_loc3_.cameraMatrix);
         }
         this.globalVector = cameraMatrix.deltaTransformVector(Vector3D.Z_AXIS);
         cameraMatrix.invert();
         this.lightMatrix.identity();
         this.lightMatrix.append(param1.globalMatrix);
         this.lightMatrix.append(cameraMatrix);
      }
      
      alternativa3d function predraw(context3d:Context3D) : void
      {
         var _loc2_:Number = NaN;
         if(!this.currentSplitHaveShadow)
         {
            if(this.createTextures || this.shadowMap == null)
            {
               if(this.useSingle)
               {
                  this.shadowMap = context3d.createTexture(this._width,this._height,Context3DTextureFormat.BGRA,true);
               }
               else
               {
                  this.shadowMap = context3d.createTexture(this._width,this._height,Context3DTextureFormat.BGRA,true);
               }
            }
            context3d.setRenderToTexture(this.shadowMap,true);
            if(name_K9)
            {
               context3d.clear(1,1,1);
            }
            else
            {
               _loc2_ = Math.pow(2,this.options[0]);
               context3d.clear(_loc2_,_loc2_,_loc2_,1,1);
            }
            this.currentSplitHaveShadow = true;
         }
      }
   }
}

