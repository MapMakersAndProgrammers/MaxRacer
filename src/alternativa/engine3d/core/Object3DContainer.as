package alternativa.engine3d.core
{
   import alternativa.engine3d.lights.DirectionalLight;
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   import flash.utils.Dictionary;
   
   use namespace alternativa3d;
   
   public class Object3DContainer extends Object3D
   {
      
      alternativa3d var childrenList:Object3D;
      
      public function Object3DContainer()
      {
         super();
      }
      
      override protected function cloneBaseProperties(param1:Object3D) : void
      {
         var _loc4_:Object3D = null;
         var _loc5_:Object3D = null;
         super.cloneBaseProperties(param1);
         var _loc2_:Object3DContainer = Object3DContainer(param1);
         var _loc3_:Object3D = _loc2_.childrenList;
         while(_loc3_ != null)
         {
            _loc5_ = _loc3_.clone();
            if(this.childrenList != null)
            {
               _loc4_.next = _loc5_;
            }
            else
            {
               this.childrenList = _loc5_;
            }
            _loc4_ = _loc5_;
            _loc5_._parent = this;
            _loc3_ = _loc3_.next;
         }
      }
      
      override alternativa3d function drawInShadowMap(camera:Camera3D, light:DirectionalLight) : void
      {
         var _loc3_:Object3D = this.childrenList;
         while(_loc3_ != null)
         {
            if(_loc3_.visible && _loc3_.useShadows)
            {
               _loc3_.composeMatrix();
               _loc3_.cameraMatrix.append(cameraMatrix);
               if(_loc3_.cullingInLight(light,culling) >= 0)
               {
                  _loc3_.drawInShadowMap(camera,light);
               }
            }
            _loc3_ = _loc3_.next;
         }
      }
      
      override public function intersectRay(origin:Vector3D, direction:Vector3D, exludedObjects:Dictionary = null, camera:Camera3D = null) : RayIntersectionData
      {
         var _loc5_:RayIntersectionData = null;
         var _loc8_:Vector3D = null;
         var _loc9_:Vector3D = null;
         var _loc10_:RayIntersectionData = null;
         if(exludedObjects != null && Boolean(exludedObjects[this]))
         {
            return null;
         }
         if(!boundIntersectRay(origin,direction,boundMinX,boundMinY,boundMinZ,boundMaxX,boundMaxY,boundMaxZ))
         {
            return null;
         }
         var _loc6_:Number = 1e+22;
         var _loc7_:Object3D = this.childrenList;
         while(_loc7_ != null)
         {
            _loc7_.composeMatrix();
            _loc7_.cameraMatrix.invert();
            _loc8_ = _loc7_.cameraMatrix.transformVector(origin);
            _loc9_ = _loc7_.cameraMatrix.deltaTransformVector(direction);
            _loc10_ = _loc7_.intersectRay(_loc8_,_loc9_,exludedObjects,camera);
            if(_loc10_ != null && _loc10_.time < _loc6_)
            {
               _loc6_ = _loc10_.time;
               _loc5_ = _loc10_;
            }
            _loc7_ = _loc7_.next;
         }
         return _loc5_;
      }
      
      override public function clone() : Object3D
      {
         var _loc1_:Object3DContainer = new Object3DContainer();
         _loc1_.cloneBaseProperties(this);
         return _loc1_;
      }
      
      public function swapChildrenAt(index1:int, index2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object3D = null;
         var _loc5_:Object3D = null;
         var _loc6_:Object3D = null;
         if(index1 < 0 || index2 < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         if(index1 != index2)
         {
            _loc4_ = this.childrenList;
            _loc3_ = 0;
            while(_loc3_ < index1)
            {
               if(_loc4_ == null)
               {
                  throw new RangeError("The supplied index is out of bounds.");
               }
               _loc4_ = _loc4_.next;
               _loc3_++;
            }
            if(_loc4_ == null)
            {
               throw new RangeError("The supplied index is out of bounds.");
            }
            _loc5_ = this.childrenList;
            _loc3_ = 0;
            while(_loc3_ < index2)
            {
               if(_loc5_ == null)
               {
                  throw new RangeError("The supplied index is out of bounds.");
               }
               _loc5_ = _loc5_.next;
               _loc3_++;
            }
            if(_loc5_ == null)
            {
               throw new RangeError("The supplied index is out of bounds.");
            }
            if(_loc4_ != _loc5_)
            {
               if(_loc4_.next == _loc5_)
               {
                  this.removeChild(_loc5_);
                  this.addToList(_loc5_,_loc4_);
               }
               else if(_loc5_.next == _loc4_)
               {
                  this.removeChild(_loc4_);
                  this.addToList(_loc4_,_loc5_);
               }
               else
               {
                  _loc6_ = _loc4_.next;
                  this.removeChild(_loc4_);
                  this.addToList(_loc4_,_loc5_);
                  this.removeChild(_loc5_);
                  this.addToList(_loc5_,_loc6_);
               }
            }
         }
      }
      
      public function contains(child:Object3D) : Boolean
      {
         if(child == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(child == this)
         {
            return true;
         }
         var _loc2_:Object3D = this.childrenList;
         while(_loc2_ != null)
         {
            if(_loc2_ is Object3DContainer)
            {
               if((_loc2_ as Object3DContainer).contains(child))
               {
                  return true;
               }
            }
            else if(_loc2_ == child)
            {
               return true;
            }
            _loc2_ = _loc2_.next;
         }
         return false;
      }
      
      public function getChildByName(name:String) : Object3D
      {
         if(name == null)
         {
            throw new TypeError("Parameter name must be non-null.");
         }
         var _loc2_:Object3D = this.childrenList;
         while(_loc2_ != null)
         {
            if(_loc2_.name == name)
            {
               return _loc2_;
            }
            _loc2_ = _loc2_.next;
         }
         return null;
      }
      
      alternativa3d function addToList(child:Object3D, item:Object3D = null) : void
      {
         var _loc3_:Object3D = null;
         child.next = item;
         child._parent = this;
         if(item == this.childrenList)
         {
            this.childrenList = child;
         }
         else
         {
            _loc3_ = this.childrenList;
            while(_loc3_ != null)
            {
               if(_loc3_.next == item)
               {
                  _loc3_.next = child;
                  break;
               }
               _loc3_ = _loc3_.next;
            }
         }
      }
      
      public function removeChildAt(index:int) : Object3D
      {
         if(index < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         var _loc2_:Object3D = this.childrenList;
         var _loc3_:int = 0;
         while(_loc3_ < index)
         {
            if(_loc2_ == null)
            {
               throw new RangeError("The supplied index is out of bounds.");
            }
            _loc2_ = _loc2_.next;
            _loc3_++;
         }
         if(_loc2_ == null)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         this.removeChild(_loc2_);
         return _loc2_;
      }
      
      public function getChildIndex(child:Object3D) : int
      {
         if(child == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(child._parent != this)
         {
            throw new ArgumentError("The supplied Object3D must be a child of the caller.");
         }
         var _loc2_:int = 0;
         var _loc3_:Object3D = this.childrenList;
         while(_loc3_ != null)
         {
            if(_loc3_ == child)
            {
               return _loc2_;
            }
            _loc2_++;
            _loc3_ = _loc3_.next;
         }
         throw new ArgumentError("Cannot get child index.");
      }
      
      public function addChildAt(child:Object3D, index:int) : Object3D
      {
         if(child == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(child == this)
         {
            throw new ArgumentError("An object cannot be added as a child of itself.");
         }
         if(index < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         var _loc3_:Object3DContainer = _parent;
         while(_loc3_ != null)
         {
            if(_loc3_ == child)
            {
               throw new ArgumentError("An object cannot be added as a child to one of it\'s children (or children\'s children, etc.).");
            }
            _loc3_ = _loc3_._parent;
         }
         var _loc4_:Object3D = this.childrenList;
         var _loc5_:int = 0;
         while(_loc5_ < index)
         {
            if(_loc4_ == null)
            {
               throw new RangeError("The supplied index is out of bounds.");
            }
            _loc4_ = _loc4_.next;
            _loc5_++;
         }
         if(child._parent != null)
         {
            child._parent.removeChild(child);
         }
         this.addToList(child,_loc4_);
         return child;
      }
      
      public function swapChildren(child1:Object3D, child2:Object3D) : void
      {
         var _loc3_:Object3D = null;
         if(child1 == null || child2 == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(child1._parent != this || child2._parent != this)
         {
            throw new ArgumentError("The supplied Object3D must be a child of the caller.");
         }
         if(child1 != child2)
         {
            if(child1.next == child2)
            {
               this.removeChild(child2);
               this.addToList(child2,child1);
            }
            else if(child2.next == child1)
            {
               this.removeChild(child1);
               this.addToList(child1,child2);
            }
            else
            {
               _loc3_ = child1.next;
               this.removeChild(child1);
               this.addToList(child1,child2);
               this.removeChild(child2);
               this.addToList(child2,_loc3_);
            }
         }
      }
      
      override alternativa3d function draw(camera:Camera3D) : void
      {
         var _loc2_:Object3D = this.childrenList;
         while(_loc2_ != null)
         {
            if(_loc2_.visible)
            {
               _loc2_.composeMatrix();
               _loc2_.cameraMatrix.append(cameraMatrix);
               if(_loc2_.cullingInCamera(camera,culling) >= 0)
               {
                  if(_loc2_.isTransparent)
                  {
                     camera.transparentObjects[int(camera.numTransparent++)] = _loc2_;
                  }
                  else
                  {
                     _loc2_.draw(camera);
                  }
               }
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      public function get numChildren() : int
      {
         var _loc1_:int = 0;
         var _loc2_:Object3D = this.childrenList;
         while(_loc2_ != null)
         {
            _loc1_++;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function removeChild(child:Object3D) : Object3D
      {
         var _loc2_:Object3D = null;
         var _loc3_:Object3D = null;
         if(child == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(child._parent != this)
         {
            throw new ArgumentError("The supplied Object3D must be a child of the caller.");
         }
         _loc3_ = this.childrenList;
         while(_loc3_ != null)
         {
            if(_loc3_ == child)
            {
               if(_loc2_ != null)
               {
                  _loc2_.next = _loc3_.next;
               }
               else
               {
                  this.childrenList = _loc3_.next;
               }
               _loc3_.next = null;
               _loc3_._parent = null;
               return child;
            }
            _loc2_ = _loc3_;
            _loc3_ = _loc3_.next;
         }
         throw new ArgumentError("Cannot remove child.");
      }
      
      public function getChildAt(index:int) : Object3D
      {
         if(index < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         var _loc2_:Object3D = this.childrenList;
         var _loc3_:int = 0;
         while(_loc3_ < index)
         {
            if(_loc2_ == null)
            {
               throw new RangeError("The supplied index is out of bounds.");
            }
            _loc2_ = _loc2_.next;
            _loc3_++;
         }
         if(_loc2_ == null)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         return _loc2_;
      }
      
      public function addChild(child:Object3D) : Object3D
      {
         if(child == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(child == this)
         {
            throw new ArgumentError("An object cannot be added as a child of itself.");
         }
         var _loc2_:Object3DContainer = _parent;
         while(_loc2_ != null)
         {
            if(_loc2_ == child)
            {
               throw new ArgumentError("An object cannot be added as a child to one of it\'s children (or children\'s children, etc.).");
            }
            _loc2_ = _loc2_._parent;
         }
         if(child._parent != null)
         {
            child._parent.removeChild(child);
         }
         this.addToList(child);
         return child;
      }
      
      override alternativa3d function drawToOmniShadowMap(param1:Camera3D) : void
      {
         var _loc2_:Object3D = this.childrenList;
         while(_loc2_ != null)
         {
            if(_loc2_.visible)
            {
               _loc2_.composeMatrix();
               _loc2_.cameraMatrix.append(cameraMatrix);
               if(_loc2_.cullingInCamera(param1,culling) >= 0)
               {
                  _loc2_.drawToOmniShadowMap(param1);
               }
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      override alternativa3d function updateBounds(bounds:Object3D, matrix:Matrix3D = null) : void
      {
         var _loc3_:Object3D = this.childrenList;
         while(_loc3_ != null)
         {
            _loc3_.composeMatrix();
            if(matrix != null)
            {
               _loc3_.cameraMatrix.append(matrix);
            }
            _loc3_.updateBounds(bounds,_loc3_.cameraMatrix);
            _loc3_ = _loc3_.next;
         }
      }
      
      public function setChildIndex(child:Object3D, index:int) : void
      {
         if(child == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(child._parent != this)
         {
            throw new ArgumentError("The supplied Object3D must be a child of the caller.");
         }
         if(index < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         var _loc3_:Object3D = this.childrenList;
         var _loc4_:int = 0;
         while(_loc4_ < index)
         {
            if(_loc3_ == null)
            {
               throw new RangeError("The supplied index is out of bounds.");
            }
            _loc3_ = _loc3_.next;
            _loc4_++;
         }
         this.removeChild(child);
         this.addToList(child,_loc3_);
      }
   }
}

