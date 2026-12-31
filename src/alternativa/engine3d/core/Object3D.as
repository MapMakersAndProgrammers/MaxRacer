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
      
      alternativa3d function cullingInCamera(camera:Camera3D, culling:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(culling > 0)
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
            _loc6_ = camera.focalLength * 2 / camera.view._width;
            _loc7_ = camera.focalLength * 2 / camera.view._height;
            _loc3_ = 0;
            while(_loc3_ < 24)
            {
               boundVertices[_loc3_] *= _loc6_;
               _loc3_++;
               boundVertices[_loc3_] *= _loc7_;
               _loc3_ += 2;
            }
            if(culling & 1)
            {
               _loc3_ = 2;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 23)
               {
                  if(boundVertices[_loc3_] > camera.currentNearClipping)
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
                  culling &= 62;
               }
            }
            if(culling & 2)
            {
               _loc3_ = 2;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 23)
               {
                  if(boundVertices[_loc3_] < camera.currentFarClipping)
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
                  culling &= 61;
               }
            }
            if(culling & 4)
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
                  culling &= 59;
               }
            }
            if(culling & 8)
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
                  culling &= 55;
               }
            }
            if(culling & 0x10)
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
                  culling &= 47;
               }
            }
            if(culling & 0x20)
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
                  culling &= 31;
               }
            }
         }
         this.culling = culling;
         return culling;
      }
      
      public function set matrix(value:Matrix3D) : void
      {
         var _loc2_:Vector.<Vector3D> = value.decompose();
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
      
      public function localToGlobal(point:Vector3D) : Vector3D
      {
         this.composeMatrix();
         var _loc2_:Object3D = this;
         while(_loc2_._parent != null)
         {
            _loc2_ = _loc2_._parent;
            _loc2_.composeMatrix();
            this.cameraMatrix.append(_loc2_.cameraMatrix);
         }
         return this.cameraMatrix.transformVector(point);
      }
      
      public function globalToLocal(point:Vector3D) : Vector3D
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
         return this.cameraMatrix.transformVector(point);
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
      
      protected function cloneBaseProperties(source:Object3D) : void
      {
         this.name = source.name;
         this.visible = source.visible;
         this.distance = source.distance;
         this.x = source.x;
         this.y = source.y;
         this.z = source.z;
         this.rotationX = source.rotationX;
         this.rotationY = source.rotationY;
         this.rotationZ = source.rotationZ;
         this.scaleX = source.scaleX;
         this.scaleY = source.scaleY;
         this.scaleZ = source.scaleZ;
         this.boundMinX = source.boundMinX;
         this.boundMinY = source.boundMinY;
         this.boundMinZ = source.boundMinZ;
         this.boundMaxX = source.boundMaxX;
         this.boundMaxY = source.boundMaxY;
         this.boundMaxZ = source.boundMaxZ;
      }
      
      alternativa3d function drawInShadowMap(camera:Camera3D, light:DirectionalLight) : void
      {
      }
      
      alternativa3d function boundIntersectRay(origin:Vector3D, direction:Vector3D, boundMinX:Number, boundMinY:Number, boundMinZ:Number, boundMaxX:Number, boundMaxY:Number, boundMaxZ:Number) : Boolean
      {
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         if(origin.x >= boundMinX && origin.x <= boundMaxX && origin.y >= boundMinY && origin.y <= boundMaxY && origin.z >= boundMinZ && origin.z <= boundMaxZ)
         {
            return true;
         }
         if(origin.x < boundMinX && direction.x <= 0)
         {
            return false;
         }
         if(origin.x > boundMaxX && direction.x >= 0)
         {
            return false;
         }
         if(origin.y < boundMinY && direction.y <= 0)
         {
            return false;
         }
         if(origin.y > boundMaxY && direction.y >= 0)
         {
            return false;
         }
         if(origin.z < boundMinZ && direction.z <= 0)
         {
            return false;
         }
         if(origin.z > boundMaxZ && direction.z >= 0)
         {
            return false;
         }
         if(direction.x > 0.000001)
         {
            _loc9_ = (boundMinX - origin.x) / direction.x;
            _loc10_ = (boundMaxX - origin.x) / direction.x;
         }
         else if(direction.x < -0.000001)
         {
            _loc9_ = (boundMaxX - origin.x) / direction.x;
            _loc10_ = (boundMinX - origin.x) / direction.x;
         }
         else
         {
            _loc9_ = -1e+22;
            _loc10_ = 1e+22;
         }
         if(direction.y > 0.000001)
         {
            _loc11_ = (boundMinY - origin.y) / direction.y;
            _loc12_ = (boundMaxY - origin.y) / direction.y;
         }
         else if(direction.y < -0.000001)
         {
            _loc11_ = (boundMaxY - origin.y) / direction.y;
            _loc12_ = (boundMinY - origin.y) / direction.y;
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
         if(direction.z > 0.000001)
         {
            _loc11_ = (boundMinZ - origin.z) / direction.z;
            _loc12_ = (boundMaxZ - origin.z) / direction.z;
         }
         else if(direction.z < -0.000001)
         {
            _loc11_ = (boundMaxZ - origin.z) / direction.z;
            _loc12_ = (boundMinZ - origin.z) / direction.z;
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
      
      public function intersectRay(origin:Vector3D, direction:Vector3D, exludedObjects:Dictionary = null, camera:Camera3D = null) : RayIntersectionData
      {
         return null;
      }
      
      alternativa3d function cullingInLight(light:DirectionalLight, culling:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         if(culling > 0)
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
            if(culling & 1)
            {
               _loc3_ = 2;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 23)
               {
                  if(boundVertices[_loc3_] > light.frustumMinZ)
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
                  culling &= 62;
               }
            }
            if(culling & 2)
            {
               _loc3_ = 2;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 23)
               {
                  if(boundVertices[_loc3_] < light.frustumMaxZ)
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
                  culling &= 61;
               }
            }
            if(culling & 4)
            {
               _loc3_ = 0;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 21)
               {
                  if(boundVertices[_loc3_] > light.frustumMinX)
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
                  culling &= 59;
               }
            }
            if(culling & 8)
            {
               _loc3_ = 0;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 21)
               {
                  if(boundVertices[_loc3_] < light.frustumMaxX)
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
                  culling &= 55;
               }
            }
            if(culling & 0x10)
            {
               _loc3_ = 1;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 22)
               {
                  if(boundVertices[_loc3_] > light.frustumMinY)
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
                  culling &= 47;
               }
            }
            if(culling & 0x20)
            {
               _loc3_ = 1;
               _loc4_ = false;
               _loc5_ = false;
               while(_loc3_ <= 22)
               {
                  if(boundVertices[_loc3_] < light.frustumMaxY)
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
                  culling &= 31;
               }
            }
         }
         this.culling = culling;
         return culling;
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
      
      alternativa3d function draw(camera:Camera3D) : void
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
      
      alternativa3d function updateBounds(bounds:Object3D, matrix:Matrix3D = null) : void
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

