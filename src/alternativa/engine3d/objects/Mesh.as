package alternativa.engine3d.objects
{
   import alternativa.engine3d.lights.DirectionalLight;
   import alternativa.engine3d.lights.OmniLight;
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Vertex;
   import alternativa.engine3d.core.Wrapper;
   import alternativa.engine3d.core.Face;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.core.RayIntersectionData;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   import flash.utils.Dictionary;
   
   use namespace alternativa3d;
   
   public class Mesh extends Object3D
   {
      
      private static const scaleAxis:Vector.<Number> = Vector.<Number>([0,0,1,0,0,0]);
      
      private static const localScaleAxis:Vector.<Number> = new Vector.<Number>(6);
      
      private static const localLightCoords:Vector.<Number> = new Vector.<Number>(3);
      
      alternativa3d var omniLights:Vector.<OmniLight> = new Vector.<OmniLight>();
      
      public var material:Material;
      
      alternativa3d var omniesLength:int = 0;
      
      public var geometry:Geometry;
      
      alternativa3d var omnies:Vector.<Number> = new Vector.<Number>();
      
      public function Mesh()
      {
         super();
      }
      
      override protected function cloneBaseProperties(param1:Object3D) : void
      {
         super.cloneBaseProperties(param1);
         var _loc2_:Mesh = param1 as Mesh;
         this.geometry = _loc2_.geometry;
         this.material = _loc2_.material;
      }
      
      override public function intersectRay(origin:Vector3D, direction:Vector3D, exludedObjects:Dictionary = null, camera:Camera3D = null) : RayIntersectionData
      {
         var _loc11_:Vector3D = null;
         var _loc12_:Face = null;
         var _loc14_:Face = null;
         var _loc15_:Wrapper = null;
         var _loc16_:Vertex = null;
         var _loc17_:Vertex = null;
         var _loc18_:Vertex = null;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:Number = NaN;
         var _loc29_:Number = NaN;
         var _loc30_:Number = NaN;
         var _loc31_:Number = NaN;
         var _loc32_:Number = NaN;
         var _loc33_:Number = NaN;
         var _loc34_:Number = NaN;
         var _loc35_:Wrapper = null;
         var _loc36_:RayIntersectionData = null;
         if(exludedObjects != null && Boolean(exludedObjects[this]))
         {
            return null;
         }
         if(!boundIntersectRay(origin,direction,boundMinX,boundMinY,boundMinZ,boundMaxX,boundMaxY,boundMaxZ))
         {
            return null;
         }
         var _loc5_:Number = origin.x;
         var _loc6_:Number = origin.y;
         var _loc7_:Number = origin.z;
         var _loc8_:Number = direction.x;
         var _loc9_:Number = direction.y;
         var _loc10_:Number = direction.z;
         var _loc13_:Number = 1e+22;
         for each(_loc14_ in this.geometry._faces)
         {
            _loc15_ = _loc14_.wrapper;
            _loc16_ = _loc15_.vertex;
            _loc15_ = _loc15_.next;
            _loc17_ = _loc15_.vertex;
            _loc15_ = _loc15_.next;
            _loc18_ = _loc15_.vertex;
            _loc19_ = _loc17_._x - _loc16_._x;
            _loc20_ = _loc17_._y - _loc16_._y;
            _loc21_ = _loc17_._z - _loc16_._z;
            _loc22_ = _loc18_._x - _loc16_._x;
            _loc23_ = _loc18_._y - _loc16_._y;
            _loc24_ = _loc18_._z - _loc16_._z;
            _loc25_ = _loc24_ * _loc20_ - _loc23_ * _loc21_;
            _loc26_ = _loc22_ * _loc21_ - _loc24_ * _loc19_;
            _loc27_ = _loc23_ * _loc19_ - _loc22_ * _loc20_;
            _loc28_ = _loc25_ * _loc25_ + _loc26_ * _loc26_ + _loc27_ * _loc27_;
            if(_loc28_ > 0.001)
            {
               _loc28_ = 1 / Math.sqrt(_loc28_);
               _loc25_ *= _loc28_;
               _loc26_ *= _loc28_;
               _loc27_ *= _loc28_;
            }
            _loc29_ = _loc8_ * _loc25_ + _loc9_ * _loc26_ + _loc10_ * _loc27_;
            if(_loc29_ < 0)
            {
               _loc30_ = _loc5_ * _loc25_ + _loc6_ * _loc26_ + _loc7_ * _loc27_ - (_loc16_._x * _loc25_ + _loc16_._y * _loc26_ + _loc16_._z * _loc27_);
               if(_loc30_ > 0)
               {
                  _loc31_ = -_loc30_ / _loc29_;
                  if(_loc11_ == null || _loc31_ < _loc13_)
                  {
                     _loc32_ = _loc5_ + _loc8_ * _loc31_;
                     _loc33_ = _loc6_ + _loc9_ * _loc31_;
                     _loc34_ = _loc7_ + _loc10_ * _loc31_;
                     _loc35_ = _loc14_.wrapper;
                     while(_loc35_ != null)
                     {
                        _loc16_ = _loc35_.vertex;
                        _loc17_ = _loc35_.next != null ? _loc35_.next.vertex : _loc14_.wrapper.vertex;
                        _loc19_ = _loc17_._x - _loc16_._x;
                        _loc20_ = _loc17_._y - _loc16_._y;
                        _loc21_ = _loc17_._z - _loc16_._z;
                        _loc22_ = _loc32_ - _loc16_._x;
                        _loc23_ = _loc33_ - _loc16_._y;
                        _loc24_ = _loc34_ - _loc16_._z;
                        if((_loc24_ * _loc20_ - _loc23_ * _loc21_) * _loc25_ + (_loc22_ * _loc21_ - _loc24_ * _loc19_) * _loc26_ + (_loc23_ * _loc19_ - _loc22_ * _loc20_) * _loc27_ < 0)
                        {
                           break;
                        }
                        _loc35_ = _loc35_.next;
                     }
                     if(_loc35_ == null)
                     {
                        if(_loc31_ < _loc13_)
                        {
                           _loc13_ = _loc31_;
                           if(_loc11_ == null)
                           {
                              _loc11_ = new Vector3D();
                           }
                           _loc11_.x = _loc32_;
                           _loc11_.y = _loc33_;
                           _loc11_.z = _loc34_;
                           _loc12_ = _loc14_;
                        }
                     }
                  }
               }
            }
         }
         if(_loc11_ != null)
         {
            _loc36_ = new RayIntersectionData();
            _loc36_.object = this;
            _loc36_.face = _loc12_;
            _loc36_.point = _loc11_;
            _loc36_.time = _loc13_;
            return _loc36_;
         }
         return null;
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return this.material == null ? false : this.material.isTransparent;
      }
      
      override alternativa3d function draw(camera:Camera3D) : void
      {
         if(this.geometry == null || this.material == null)
         {
            return;
         }
         if(camera.omniLights != null && camera.omniLights.length > 0)
         {
            this.calculateOmnies(camera);
         }
         projectionMatrix.identity();
         projectionMatrix.append(cameraMatrix);
         projectionMatrix.append(camera.projectionMatrix);
         this.geometry.update(camera.view._context3d);
         if(this.geometry.numTriangles == 0)
         {
            return;
         }
         this.material.update(camera.view._context3d);
         this.material.drawMesh(this,camera);
         ++camera.numDraws;
         camera.numTriangles += this.geometry.numTriangles;
      }
      
      override alternativa3d function drawInShadowMap(camera:Camera3D, light:DirectionalLight) : void
      {
         if(this.geometry == null || this.material == null || !this.material.castShadow)
         {
            return;
         }
         projectionMatrix.identity();
         projectionMatrix.append(cameraMatrix);
         projectionMatrix.append(light.projectionMatrix);
         var _loc3_:Context3D = camera.view._context3d;
         this.geometry.update(_loc3_);
         if(this.geometry.numTriangles == 0)
         {
            return;
         }
         this.material.update(_loc3_);
         light.predraw(_loc3_);
         this.material.drawMeshInShadowMap(this,camera,light);
      }
      
      alternativa3d function calculateOmnies(camera:Camera3D) : void
      {
         var _loc7_:OmniLight = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         inverseCameraMatrix.identity();
         inverseCameraMatrix.append(cameraMatrix);
         inverseCameraMatrix.invert();
         inverseCameraMatrix.transformVectors(scaleAxis,localScaleAxis);
         var _loc2_:Number = localScaleAxis[0] - localScaleAxis[3];
         var _loc3_:Number = localScaleAxis[1] - localScaleAxis[4];
         var _loc4_:Number = localScaleAxis[2] - localScaleAxis[5];
         var _loc5_:Number = Math.sqrt(_loc2_ * _loc2_ + _loc3_ * _loc3_ + _loc4_ * _loc4_);
         this.omniesLength = 0;
         var _loc6_:int = 0;
         for each(_loc7_ in camera.omniLights)
         {
            inverseCameraMatrix.transformVectors(_loc7_.cameraCoords,localLightCoords);
            _loc8_ = localLightCoords[0];
            _loc9_ = localLightCoords[1];
            _loc10_ = localLightCoords[2];
            if(_loc8_ + _loc7_.radius > boundMinX && _loc8_ - _loc7_.radius < boundMaxX && _loc9_ + _loc7_.radius > boundMinY && _loc9_ - _loc7_.radius < boundMaxY && _loc10_ + _loc7_.radius > boundMinZ && _loc10_ - _loc7_.radius < boundMaxZ)
            {
               var _loc13_:Number;
               this.omnies[_loc13_ = this.omniesLength++] = _loc8_;
               var _loc14_:Number;
               this.omnies[_loc14_ = this.omniesLength++] = _loc9_;
               var _loc15_:Number;
               this.omnies[_loc15_ = this.omniesLength++] = _loc10_;
               var _loc16_:Number;
               this.omnies[_loc16_ = this.omniesLength++] = 1 / _loc7_.radius / _loc5_;
               var _loc17_:Number;
               this.omnies[_loc17_ = this.omniesLength++] = (_loc7_.color >> 16 & 0xFF) / 255;
               var _loc18_:Number;
               this.omnies[_loc18_ = this.omniesLength++] = (_loc7_.color >> 8 & 0xFF) / 255;
               var _loc19_:Number;
               this.omnies[_loc19_ = this.omniesLength++] = (_loc7_.color & 0xFF) / 255;
               var _loc20_:Number;
               this.omnies[_loc20_ = this.omniesLength++] = _loc7_.strength;
               var _loc21_:Number;
               this.omnies[_loc21_ = this.omniesLength++] = _loc7_.globalCoords[0];
               var _loc22_:Number;
               this.omnies[_loc22_ = this.omniesLength++] = _loc7_.globalCoords[1];
               var _loc23_:Number;
               this.omnies[_loc23_ = this.omniesLength++] = _loc7_.globalCoords[2];
               var _loc24_:Number;
               this.omnies[_loc24_ = this.omniesLength++] = 255 / _loc7_.radius / _loc7_.radius;
               this.omniLights[_loc6_] = _loc7_;
               if(++_loc6_ >= 7)
               {
                  break;
               }
            }
         }
      }
      
      override alternativa3d function drawToOmniShadowMap(param1:Camera3D) : void
      {
         if(this.geometry == null || this.material == null)
         {
            return;
         }
         projectionMatrix.identity();
         projectionMatrix.append(cameraMatrix);
         projectionMatrix.append(param1.projectionMatrix);
         this.geometry.update(param1.view._context3d);
         if(this.geometry.numTriangles == 0)
         {
            return;
         }
         this.material.update(param1.view._context3d);
         this.material.drawMeshInOmniShadowMap(this,param1);
      }
      
      override public function clone() : Object3D
      {
         var _loc1_:Mesh = new Mesh();
         _loc1_.cloneBaseProperties(this);
         return _loc1_;
      }
      
      override alternativa3d function updateBounds(bounds:Object3D, matrix:Matrix3D = null) : void
      {
         var _loc3_:Vertex = null;
         var _loc4_:Vector.<Number> = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         if(this.geometry != null)
         {
            if(matrix != null)
            {
               _loc4_ = matrix.rawData;
               _loc5_ = _loc4_[0];
               _loc6_ = _loc4_[4];
               _loc7_ = _loc4_[8];
               _loc8_ = _loc4_[12];
               _loc9_ = _loc4_[1];
               _loc10_ = _loc4_[5];
               _loc11_ = _loc4_[9];
               _loc12_ = _loc4_[13];
               _loc13_ = _loc4_[2];
               _loc14_ = _loc4_[6];
               _loc15_ = _loc4_[10];
               _loc16_ = _loc4_[14];
               for each(_loc3_ in this.geometry._vertices)
               {
                  _loc17_ = _loc5_ * _loc3_.x + _loc6_ * _loc3_.y + _loc7_ * _loc3_.z + _loc8_;
                  _loc18_ = _loc9_ * _loc3_.x + _loc10_ * _loc3_.y + _loc11_ * _loc3_.z + _loc12_;
                  _loc19_ = _loc13_ * _loc3_.x + _loc14_ * _loc3_.y + _loc15_ * _loc3_.z + _loc16_;
                  if(_loc17_ < bounds.boundMinX)
                  {
                     bounds.boundMinX = _loc17_;
                  }
                  if(_loc17_ > bounds.boundMaxX)
                  {
                     bounds.boundMaxX = _loc17_;
                  }
                  if(_loc18_ < bounds.boundMinY)
                  {
                     bounds.boundMinY = _loc18_;
                  }
                  if(_loc18_ > bounds.boundMaxY)
                  {
                     bounds.boundMaxY = _loc18_;
                  }
                  if(_loc19_ < bounds.boundMinZ)
                  {
                     bounds.boundMinZ = _loc19_;
                  }
                  if(_loc19_ > bounds.boundMaxZ)
                  {
                     bounds.boundMaxZ = _loc19_;
                  }
               }
            }
            else
            {
               for each(_loc3_ in this.geometry._vertices)
               {
                  if(_loc3_.x < bounds.boundMinX)
                  {
                     bounds.boundMinX = _loc3_.x;
                  }
                  if(_loc3_.x > bounds.boundMaxX)
                  {
                     bounds.boundMaxX = _loc3_.x;
                  }
                  if(_loc3_.y < bounds.boundMinY)
                  {
                     bounds.boundMinY = _loc3_.y;
                  }
                  if(_loc3_.y > bounds.boundMaxY)
                  {
                     bounds.boundMaxY = _loc3_.y;
                  }
                  if(_loc3_.z < bounds.boundMinZ)
                  {
                     bounds.boundMinZ = _loc3_.z;
                  }
                  if(_loc3_.z > bounds.boundMaxZ)
                  {
                     bounds.boundMaxZ = _loc3_.z;
                  }
               }
            }
         }
      }
   }
}

