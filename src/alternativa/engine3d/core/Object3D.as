package alternativa.engine3d.core
{
   import alternativa.engine3d.lights.DirectionalLight;
   import alternativa.engine3d.alternativa3d;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   use namespace alternativa3d;
   
   public class Object3D extends EventDispatcher
   {
      
      private static const boundVertices:Vector.<Number> = new Vector.<Number>(24);
      
      public var y:Number = 0;
      
      public var name:String;
      
      alternativa3d var cameraMatrixData:Vector.<Number> = new Vector.<Number>(16);
      
      public var boundMaxX:Number = 1e+22;
      
      public var boundMaxY:Number = 1e+22;
      
      public var boundMaxZ:Number = 1e+22;
      
      public var rotationX:Number = 0;
      
      public var rotationY:Number = 0;
      
      alternativa3d var inverseCameraMatrix:Matrix3D = new Matrix3D();
      
      public var rotationZ:Number = 0;
      
      alternativa3d var culling:int = 0;
      
      alternativa3d var cameraMatrix:Matrix3D = new Matrix3D();
      
      alternativa3d var _parent:Object3DContainer;
      
      public var useShadows:Boolean = true;
      
      public var scaleX:Number = 1;
      
      public var scaleY:Number = 1;
      
      public var scaleZ:Number = 1;
      
      public var boundMinY:Number = -1e+22;
      
      public var boundMinZ:Number = -1e+22;
      
      public var boundMinX:Number = -1e+22;
      
      public var visible:Boolean = true;
      
      alternativa3d var next:Object3D;
      
      alternativa3d var distance:Number;
      
      alternativa3d var projectionMatrix:Matrix3D = new Matrix3D();
      
      public var x:Number = 0;
      
      public var z:Number = 0;
      
      public function Object3D()
      {
         super();
      }
      
      alternativa3d function cullingInCamera(param1:Camera3D, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(param2 > 0)
         {
            boundVertices[0] = this.boundMinX;
            boundVertices[1] = this.boundMinY;
            boundVertices[2] = this.boundMinZ;
            boundVertices[3] = this.boundMaxX;
            boundVertices[4] = this.boundMinY;
            boundVertices[5] = this.boundMinZ;
            boundVertices[6] = this.boundMinX;
            boundVertices[7] = this.boundMaxY;
            boundVertices[8] = this.boundMinZ;
            boundVertices[9] = this.boundMaxX;
            boundVertices[10] = this.boundMaxY;
            boundVertices[11] = this.boundMinZ;
            boundVertices[12] = this.boundMinX;
            boundVertices[13] = this.boundMinY;
            boundVertices[14] = this.boundMaxZ;
            boundVertices[15] = this.boundMaxX;
            boundVertices[16] = this.boundMinY;
            boundVertices[17] = this.boundMaxZ;
            boundVertices[18] = this.boundMinX;
            boundVertices[19] = this.boundMaxY;
            boundVertices[20] = this.boundMaxZ;
            boundVertices[21] = this.boundMaxX;
            boundVertices[22] = this.boundMaxY;
            boundVertices[23] = this.boundMaxZ;
            this.cameraMatrix.transformVectors(boundVertices,boundVertices);
            _loc6_ = param1.focalLength * 2 / param1.view._width;
            _loc7_ = param1.focalLength * 2 / param1.view._height;
            _loc3_ = 0;
            while(_loc3_ < 24)
            {
               boundVertices[_loc3_] *= _loc6_;
               _loc3_++;
               boundVertices[_loc3_] *= _loc7_;
               _loc3_ += 2;
            }
            if(param2 & 1)
            {
               _loc3_ = 2;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 23)
               {
                  if(boundVertices[_loc3_] > param1.currentNearClipping)
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 62;
               }
            }
            if(param2 & 2)
            {
               _loc3_ = 2;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 23)
               {
                  if(boundVertices[_loc3_] < param1.currentFarClipping)
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 61;
               }
            }
            if(param2 & 4)
            {
               _loc3_ = 0;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 21)
               {
                  if(-boundVertices[_loc3_] < boundVertices[int(_loc3_ + 2)])
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 59;
               }
            }
            if(param2 & 8)
            {
               _loc3_ = 0;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 21)
               {
                  if(boundVertices[_loc3_] < boundVertices[int(_loc3_ + 2)])
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 55;
               }
            }
            if(param2 & 0x10)
            {
               _loc3_ = 1;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 22)
               {
                  if(-boundVertices[_loc3_] < boundVertices[int(_loc3_ + 1)])
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 47;
               }
            }
            if(param2 & 0x20)
            {
               _loc3_ = 1;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 22)
               {
                  if(boundVertices[_loc3_] < boundVertices[int(_loc3_ + 1)])
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 31;
               }
            }
         }
         this.culling = param2;
         return param2;
      }
      
      public function set matrix(param1:Matrix3D) : void
      {
         var _loc2_:Vector.<Vector3D> = param1.decompose();
         var _loc3_:Vector3D = _loc2_[0];
         var _loc4_:Vector3D = _loc2_[1];
         var _loc5_:Vector3D = _loc2_[2];
         this.x = _loc3_.x;
         this.y = _loc3_.y;
         this.z = _loc3_.z;
         this.rotationX = _loc4_.x;
         this.rotationY = _loc4_.y;
         this.rotationZ = _loc4_.z;
         this.scaleX = _loc5_.x;
         this.scaleY = _loc5_.y;
         this.scaleZ = _loc5_.z;
      }
      
      public function localToGlobal(param1:Vector3D) : Vector3D
      {
         this.composeMatrix();
         var _loc2_:Object3D = this;
         while(_loc2_._parent != null)
         {
            _loc2_ = _loc2_._parent;
            _loc2_.composeMatrix();
            this.cameraMatrix.append(_loc2_.cameraMatrix);
         }
         return this.cameraMatrix.transformVector(param1);
      }
      
      public function globalToLocal(param1:Vector3D) : Vector3D
      {
         this.composeMatrix();
         var _loc2_:Object3D = this;
         while(_loc2_._parent != null)
         {
            _loc2_ = _loc2_._parent;
            _loc2_.composeMatrix();
            this.cameraMatrix.append(_loc2_.cameraMatrix);
         }
         this.cameraMatrix.invert();
         return this.cameraMatrix.transformVector(param1);
      }
      
      alternativa3d function composeMatrix() : void
      {
         var _loc1_:Number = Math.cos(this.rotationX);
         var _loc2_:Number = Math.sin(this.rotationX);
         var _loc3_:Number = Math.cos(this.rotationY);
         var _loc4_:Number = Math.sin(this.rotationY);
         var _loc5_:Number = Math.cos(this.rotationZ);
         var _loc6_:Number = Math.sin(this.rotationZ);
         var _loc7_:Number = _loc5_ * _loc4_;
         var _loc8_:Number = _loc6_ * _loc4_;
         var _loc9_:Number = _loc3_ * this.scaleX;
         var _loc10_:Number = _loc2_ * this.scaleY;
         var _loc11_:Number = _loc1_ * this.scaleY;
         var _loc12_:Number = _loc1_ * this.scaleZ;
         var _loc13_:Number = _loc2_ * this.scaleZ;
         this.cameraMatrixData[0] = _loc5_ * _loc9_;
         this.cameraMatrixData[4] = _loc7_ * _loc10_ - _loc6_ * _loc11_;
         this.cameraMatrixData[8] = _loc7_ * _loc12_ + _loc6_ * _loc13_;
         this.cameraMatrixData[12] = this.x;
         this.cameraMatrixData[1] = _loc6_ * _loc9_;
         this.cameraMatrixData[5] = _loc8_ * _loc10_ + _loc5_ * _loc11_;
         this.cameraMatrixData[9] = _loc8_ * _loc12_ - _loc5_ * _loc13_;
         this.cameraMatrixData[13] = this.y;
         this.cameraMatrixData[2] = -_loc4_ * this.scaleX;
         this.cameraMatrixData[6] = _loc3_ * _loc10_;
         this.cameraMatrixData[10] = _loc3_ * _loc12_;
         this.cameraMatrixData[14] = this.z;
         this.cameraMatrixData[3] = 0;
         this.cameraMatrixData[7] = 0;
         this.cameraMatrixData[11] = 0;
         this.cameraMatrixData[15] = 1;
         this.cameraMatrix.rawData = this.cameraMatrixData;
      }
      
      protected function cloneBaseProperties(param1:Object3D) : void
      {
         this.name = param1.name;
         this.visible = param1.visible;
         this.distance = param1.distance;
         this.x = param1.x;
         this.y = param1.y;
         this.z = param1.z;
         this.rotationX = param1.rotationX;
         this.rotationY = param1.rotationY;
         this.rotationZ = param1.rotationZ;
         this.scaleX = param1.scaleX;
         this.scaleY = param1.scaleY;
         this.scaleZ = param1.scaleZ;
         this.boundMinX = param1.boundMinX;
         this.boundMinY = param1.boundMinY;
         this.boundMinZ = param1.boundMinZ;
         this.boundMaxX = param1.boundMaxX;
         this.boundMaxY = param1.boundMaxY;
         this.boundMaxZ = param1.boundMaxZ;
      }
      
      alternativa3d function drawInShadowMap(param1:Camera3D, param2:DirectionalLight) : void
      {
      }
      
      alternativa3d function boundIntersectRay(param1:Vector3D, param2:Vector3D, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number, param8:Number) : Boolean
      {
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         if(param1.x >= param3 && param1.x <= param6 && param1.y >= param4 && param1.y <= param7 && param1.z >= param5 && param1.z <= param8)
         {
            return true;
         }
         if(param1.x < param3 && param2.x <= 0)
         {
            return false;
         }
         if(param1.x > param6 && param2.x >= 0)
         {
            return false;
         }
         if(param1.y < param4 && param2.y <= 0)
         {
            return false;
         }
         if(param1.y > param7 && param2.y >= 0)
         {
            return false;
         }
         if(param1.z < param5 && param2.z <= 0)
         {
            return false;
         }
         if(param1.z > param8 && param2.z >= 0)
         {
            return false;
         }
         if(param2.x > 0.000001)
         {
            _loc9_ = (param3 - param1.x) / param2.x;
            _loc10_ = (param6 - param1.x) / param2.x;
         }
         else if(param2.x < -0.000001)
         {
            _loc9_ = (param6 - param1.x) / param2.x;
            _loc10_ = (param3 - param1.x) / param2.x;
         }
         else
         {
            _loc9_ = -1e+22;
            _loc10_ = 1e+22;
         }
         if(param2.y > 0.000001)
         {
            _loc11_ = (param4 - param1.y) / param2.y;
            _loc12_ = (param7 - param1.y) / param2.y;
         }
         else if(param2.y < -0.000001)
         {
            _loc11_ = (param7 - param1.y) / param2.y;
            _loc12_ = (param4 - param1.y) / param2.y;
         }
         else
         {
            _loc11_ = -1e+22;
            _loc12_ = 1e+22;
         }
         if(_loc11_ >= _loc10_ || _loc12_ <= _loc9_)
         {
            return false;
         }
         if(_loc11_ < _loc9_)
         {
            if(_loc12_ < _loc10_)
            {
               _loc10_ = _loc12_;
            }
         }
         else
         {
            _loc9_ = _loc11_;
            if(_loc12_ < _loc10_)
            {
               _loc10_ = _loc12_;
            }
         }
         if(param2.z > 0.000001)
         {
            _loc11_ = (param5 - param1.z) / param2.z;
            _loc12_ = (param8 - param1.z) / param2.z;
         }
         else if(param2.z < -0.000001)
         {
            _loc11_ = (param8 - param1.z) / param2.z;
            _loc12_ = (param5 - param1.z) / param2.z;
         }
         else
         {
            _loc11_ = -1e+22;
            _loc12_ = 1e+22;
         }
         if(_loc11_ >= _loc10_ || _loc12_ <= _loc9_)
         {
            return false;
         }
         return true;
      }
      
      public function get parent() : Object3DContainer
      {
         return this._parent;
      }
      
      public function intersectRay(param1:Vector3D, param2:Vector3D, param3:Dictionary = null, param4:Camera3D = null) : RayIntersectionData
      {
         return null;
      }
      
      alternativa3d function cullingInLight(param1:DirectionalLight, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         if(param2 > 0)
         {
            boundVertices[0] = this.boundMinX;
            boundVertices[1] = this.boundMinY;
            boundVertices[2] = this.boundMinZ;
            boundVertices[3] = this.boundMaxX;
            boundVertices[4] = this.boundMinY;
            boundVertices[5] = this.boundMinZ;
            boundVertices[6] = this.boundMinX;
            boundVertices[7] = this.boundMaxY;
            boundVertices[8] = this.boundMinZ;
            boundVertices[9] = this.boundMaxX;
            boundVertices[10] = this.boundMaxY;
            boundVertices[11] = this.boundMinZ;
            boundVertices[12] = this.boundMinX;
            boundVertices[13] = this.boundMinY;
            boundVertices[14] = this.boundMaxZ;
            boundVertices[15] = this.boundMaxX;
            boundVertices[16] = this.boundMinY;
            boundVertices[17] = this.boundMaxZ;
            boundVertices[18] = this.boundMinX;
            boundVertices[19] = this.boundMaxY;
            boundVertices[20] = this.boundMaxZ;
            boundVertices[21] = this.boundMaxX;
            boundVertices[22] = this.boundMaxY;
            boundVertices[23] = this.boundMaxZ;
            this.cameraMatrix.transformVectors(boundVertices,boundVertices);
            if(param2 & 1)
            {
               _loc3_ = 2;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 23)
               {
                  if(boundVertices[_loc3_] > param1.frustumMinZ)
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 62;
               }
            }
            if(param2 & 2)
            {
               _loc3_ = 2;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 23)
               {
                  if(boundVertices[_loc3_] < param1.frustumMaxZ)
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 61;
               }
            }
            if(param2 & 4)
            {
               _loc3_ = 0;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 21)
               {
                  if(boundVertices[_loc3_] > param1.frustumMinX)
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 59;
               }
            }
            if(param2 & 8)
            {
               _loc3_ = 0;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 21)
               {
                  if(boundVertices[_loc3_] < param1.frustumMaxX)
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 55;
               }
            }
            if(param2 & 0x10)
            {
               _loc3_ = 1;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 22)
               {
                  if(boundVertices[_loc3_] > param1.frustumMinY)
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 47;
               }
            }
            if(param2 & 0x20)
            {
               _loc3_ = 1;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 22)
               {
                  if(boundVertices[_loc3_] < param1.frustumMaxY)
                  {
                     _loc4_ = true;
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     _loc5_ = true;
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  _loc3_ += 3;
               }
               if(_loc5_)
               {
                  if(!_loc4_)
                  {
                     return -1;
                  }
               }
               else
               {
                  param2 &= 31;
               }
            }
         }
         this.culling = param2;
         return param2;
      }
      
      public function calculateBounds() : void
      {
         this.boundMinX = 1e+22;
         this.boundMinY = 1e+22;
         this.boundMinZ = 1e+22;
         this.boundMaxX = -1e+22;
         this.boundMaxY = -1e+22;
         this.boundMaxZ = -1e+22;
         this.updateBounds(this,null);
         if(this.boundMinX > this.boundMaxX)
         {
            this.boundMinX = -1e+22;
            this.boundMinY = -1e+22;
            this.boundMinZ = -1e+22;
            this.boundMaxX = 1e+22;
            this.boundMaxY = 1e+22;
            this.boundMaxZ = 1e+22;
         }
      }
      
      public function get matrix() : Matrix3D
      {
         var _loc1_:Matrix3D = new Matrix3D();
         var _loc2_:Vector3D = new Vector3D(this.x,this.y,this.z);
         var _loc3_:Vector3D = new Vector3D(this.rotationX,this.rotationY,this.rotationZ);
         var _loc4_:Vector3D = new Vector3D(this.scaleX,this.scaleY,this.scaleZ);
         var _loc5_:Vector.<Vector3D> = new Vector.<Vector3D>();
         _loc5_[0] = _loc2_;
         _loc5_[1] = _loc3_;
         _loc5_[2] = _loc4_;
         _loc1_.recompose(_loc5_);
         return _loc1_;
      }
      
      alternativa3d function draw(param1:Camera3D) : void
      {
      }
      
      alternativa3d function get isTransparent() : Boolean
      {
         return false;
      }
      
      public function clone() : Object3D
      {
         var _loc1_:Object3D = new Object3D();
         _loc1_.cloneBaseProperties(this);
         return _loc1_;
      }
      
      alternativa3d function updateBounds(param1:Object3D, param2:Matrix3D = null) : void
      {
      }
      
      override public function toString() : String
      {
         var _loc1_:String = getQualifiedClassName(this);
         return "[" + _loc1_.substr(_loc1_.indexOf("::") + 2) + " " + this.name + "]";
      }
      
      alternativa3d function drawToOmniShadowMap(param1:Camera3D) : void
      {
      }
   }
}

