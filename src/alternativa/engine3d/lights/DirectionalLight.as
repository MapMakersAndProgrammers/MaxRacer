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
      
      private static var §_-Of§:Texture;
      
      public static var §_-K9§:Boolean = false;
      
      public var §_-4h§:Number = 1;
      
      private var §_-6w§:Number;
      
      public var §_-2W§:GridMaterial;
      
      private var §_-De§:Texture;
      
      public var §_-Fi§:Vector.<Number> = Vector.<Number>([0.007,10000,1,0]);
      
      public var §_-OC§:TextureMaterial;
      
      private var §_-Cc§:Number;
      
      alternativa3d var § for§:Boolean = false;
      
      public var §_-4b§:Boolean = false;
      
      alternativa3d var §_-2S§:Number;
      
      public var §_-B1§:uint;
      
      alternativa3d var §_-Bt§:Matrix3D = new Matrix3D();
      
      private var §_-0V§:uint;
      
      alternativa3d var §_-Cu§:Number;
      
      alternativa3d var §for§:Number;
      
      alternativa3d var §_-Hd§:Number;
      
      private var §_-Jx§:uint;
      
      public var §_-1r§:Boolean = false;
      
      alternativa3d var §_-BB§:Vector3D;
      
      public var color:Vector.<Number> = Vector.<Number>([1,1,1,1]);
      
      alternativa3d var §_-GG§:Number;
      
      alternativa3d var §_-3f§:Number;
      
      alternativa3d var §_-AU§:Number;
      
      alternativa3d var §_-IG§:Number;
      
      alternativa3d var §_-3I§:Matrix3D = new Matrix3D();
      
      public function DirectionalLight(param1:uint, param2:uint, param3:Number, param4:Number, param5:uint = 4)
      {
         super();
         this.§_-0V§ = param1;
         this.§_-Jx§ = param2;
         this.§_-Cc§ = param3;
         this.§_-6w§ = param4;
         this.§_-B1§ = param5;
      }
      
      alternativa3d function §_-Jn§(param1:Context3D, param2:Object3D, param3:uint, param4:uint, param5:uint) : void
      {
         var _loc6_:Matrix3D = param2.cameraMatrix.clone();
         _loc6_.append(this.§_-3I§);
         param1.setTextureAt(param4,this.§_-De§);
         param1.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,param3,_loc6_,true);
         if(this.§_-2W§ != null)
         {
            this.§_-2W§.§import§(param1,param5,param4);
         }
         else
         {
            this.§_-Fi§[1] = -this.§_-Fi§[0];
            param1.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,param5,this.§_-Fi§,1);
         }
      }
      
      alternativa3d function §_-Bs§() : String
      {
         return this.§_-2W§ != null ? "D" : "d" + (§_-K9§ ? "S" : "s");
      }
      
      alternativa3d function §_-Jt§(param1:String, param2:String, param3:uint, param4:uint) : String
      {
         if(this.§_-2W§ != null)
         {
            return this.§_-2W§.§_-C8§(param1,param2,param4,param3);
         }
         if(§_-K9§)
         {
            return "tex " + param1 + ", " + param2 + ", fs" + param3.toString() + " <2d," + (this.§_-4b§ ? "single," : "") + "clamp, nearest> \n";
         }
         return "tex " + param1 + ", " + param2 + ", fs" + param3.toString() + " <2d," + (this.§_-4b§ ? "single," : "") + "clamp,linear> \n" + "mul " + param1 + ".z, " + param2 + ".z, fc" + param4.toString() + ".y \n" + "exp " + param1 + ".z, " + param1 + ".z \n" + "mul " + param1 + ".z, " + param1 + ".x, " + param1 + ".z \n" + "sat " + param1 + ".z, " + param1 + ".z \n" + "mov " + param1 + ", " + param1 + ".zzzz \n";
      }
      
      alternativa3d function §_-FY§(param1:Context3D, param2:uint) : void
      {
      }
      
      alternativa3d function §_-Ms§(param1:String, param2:uint, param3:String = "va0") : String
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
         this.§_-BB§ = cameraMatrix.deltaTransformVector(Vector3D.Z_AXIS);
         cameraMatrix.invert();
         var _loc6_:Number = param1.view.§_-0V§ / 2 / param1.focalLength;
         var _loc7_:Number = param1.view.§_-Jx§ / 2 / param1.focalLength;
         var _loc8_:Vector.<Vector3D> = new Vector.<Vector3D>();
         _loc8_[0] = new Vector3D(-_loc6_,-_loc7_,0);
         _loc8_[1] = new Vector3D(_loc6_,-_loc7_,0);
         _loc8_[2] = new Vector3D(_loc6_,_loc7_,0);
         _loc8_[3] = new Vector3D(-_loc6_,_loc7_,0);
         var _loc10_:Vector3D = new Vector3D();
         var _loc11_:Number = param1.nearClipping < this.§_-Cc§ ? this.§_-Cc§ : param1.nearClipping;
         var _loc12_:Number = param1.farClipping < this.§_-6w§ ? param1.farClipping : this.§_-6w§;
         this.§_-Cu§ = Number.MAX_VALUE;
         this.§for§ = Number.MAX_VALUE;
         this.§_-Hd§ = Number.MAX_VALUE;
         this.§_-3f§ = -Number.MAX_VALUE;
         this.§_-AU§ = -Number.MAX_VALUE;
         this.§_-IG§ = -Number.MAX_VALUE;
         var _loc13_:Number = param4 / this.§_-B1§;
         var _loc14_:Number = this.§_-4h§ * _loc11_ * Math.pow(_loc12_ / _loc11_,_loc13_) + (1 - this.§_-4h§) * (_loc11_ + _loc13_ * (_loc12_ - _loc11_));
         var _loc15_:Number = (param4 + 1) / this.§_-B1§;
         var _loc16_:Number = this.§_-4h§ * _loc11_ * Math.pow(_loc12_ / _loc11_,_loc15_) + (1 - this.§_-4h§) * (_loc11_ + _loc15_ * (_loc12_ - _loc11_));
         this.§_-GG§ = _loc14_;
         this.§_-2S§ = _loc16_;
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
            if(_loc9_.x < this.§_-Cu§)
            {
               this.§_-Cu§ = _loc9_.x;
            }
            else if(_loc9_.x > this.§_-3f§)
            {
               this.§_-3f§ = _loc9_.x;
            }
            if(_loc9_.y < this.§for§)
            {
               this.§for§ = _loc9_.y;
            }
            else if(_loc9_.y > this.§_-AU§)
            {
               this.§_-AU§ = _loc9_.y;
            }
            if(_loc9_.z > this.§_-IG§)
            {
               this.§_-IG§ = _loc9_.z;
            }
            _loc17_++;
         }
         this.§_-Hd§ = 0;
         var _loc18_:Number = 1 / this.§_-0V§;
         var _loc19_:Vector.<Number> = new Vector.<Number>(16);
         _loc19_[0] = 2 / (this.§_-3f§ - this.§_-Cu§);
         _loc19_[5] = 2 / (this.§_-AU§ - this.§for§);
         _loc19_[10] = 1 / (this.§_-IG§ - this.§_-Hd§);
         _loc19_[12] = -0.5 * (this.§_-3f§ + this.§_-Cu§) * _loc19_[0];
         _loc19_[13] = -0.5 * (this.§_-AU§ + this.§for§) * _loc19_[5];
         _loc19_[14] = -this.§_-Hd§ / (this.§_-IG§ - this.§_-Hd§);
         _loc19_[15] = 1;
         projectionMatrix.rawData = _loc19_;
         _loc19_[0] = 1 / (this.§_-3f§ - this.§_-Cu§);
         if(this.§_-4b§)
         {
            _loc19_[5] = 1 / (this.§_-AU§ - this.§for§);
         }
         else
         {
            _loc19_[5] = -1 / (this.§_-AU§ - this.§for§);
         }
         _loc19_[12] = 0.5 - 0.5 * (this.§_-3f§ + this.§_-Cu§) * _loc19_[0];
         _loc19_[13] = 0.5 - 0.5 * (this.§_-AU§ + this.§for§) * _loc19_[5];
         this.§_-Bt§ = new Matrix3D(_loc19_);
         this.§_-3I§.identity();
         this.§_-3I§.append(param1.globalMatrix);
         this.§_-3I§.append(cameraMatrix);
         this.§_-3I§.append(this.§_-Bt§);
         if(this.§_-2W§ != null)
         {
            this.§_-2W§.update(param3);
         }
         this.§ for§ = false;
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
         if(this.§ for§)
         {
            param3.setRenderToBackBuffer();
         }
      }
      
      alternativa3d function §_-NY§(param1:Camera3D, param2:Object3D) : void
      {
         composeMatrix();
         var _loc3_:Object3D = this;
         while(_loc3_._parent != null)
         {
            _loc3_ = _loc3_._parent;
            _loc3_.composeMatrix();
            cameraMatrix.append(_loc3_.cameraMatrix);
         }
         this.§_-BB§ = cameraMatrix.deltaTransformVector(Vector3D.Z_AXIS);
         cameraMatrix.invert();
         this.§_-3I§.identity();
         this.§_-3I§.append(param1.globalMatrix);
         this.§_-3I§.append(cameraMatrix);
      }
      
      alternativa3d function §_-6N§(param1:Context3D) : void
      {
         var _loc2_:Number = NaN;
         if(!this.§ for§)
         {
            if(this.§_-1r§ || this.§_-De§ == null)
            {
               if(this.§_-4b§)
               {
                  this.§_-De§ = param1.createTexture(this.§_-0V§,this.§_-Jx§,Context3DTextureFormat.BGRA,true);
               }
               else
               {
                  this.§_-De§ = param1.createTexture(this.§_-0V§,this.§_-Jx§,Context3DTextureFormat.BGRA,true);
               }
            }
            param1.setRenderToTexture(this.§_-De§,true);
            if(§_-K9§)
            {
               param1.clear(1,1,1);
            }
            else
            {
               _loc2_ = Math.pow(2,this.§_-Fi§[0]);
               param1.clear(_loc2_,_loc2_,_loc2_,1,1);
            }
            this.§ for§ = true;
         }
      }
   }
}

