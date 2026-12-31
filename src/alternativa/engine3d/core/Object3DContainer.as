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
      
      override alternativa3d function drawInShadowMap(param1:Camera3D, param2:DirectionalLight) : void
      {
         var _loc3_:Object3D = this.childrenList;
         while(_loc3_ != null)
         {
            if(_loc3_.visible && _loc3_.useShadows)
            {
               _loc3_.composeMatrix();
               _loc3_.cameraMatrix.append(cameraMatrix);
               if(_loc3_.cullingInLight(param2,culling) >= 0)
               {
                  _loc3_.drawInShadowMap(param1,param2);
               }
            }
            _loc3_ = _loc3_.next;
         }
      }
      
      override public function intersectRay(param1:Vector3D, param2:Vector3D, param3:Dictionary = null, param4:Camera3D = null) : RayIntersectionData
      {
         var _loc5_:RayIntersectionData = null;
         var _loc8_:Vector3D = null;
         var _loc9_:Vector3D = null;
         var _loc10_:RayIntersectionData = null;
         if(param3 != null && Boolean(param3[this]))
         {
            return null;
         }
         if(!boundIntersectRay(param1,param2,boundMinX,boundMinY,boundMinZ,boundMaxX,boundMaxY,boundMaxZ))
         {
            return null;
         }
         var _loc6_:Number = 1e+22;
         var _loc7_:Object3D = this.childrenList;
         while(_loc7_ != null)
         {
            _loc7_.composeMatrix();
            _loc7_.cameraMatrix.invert();
            _loc8_ = _loc7_.cameraMatrix.transformVector(param1);
            _loc9_ = _loc7_.cameraMatrix.deltaTransformVector(param2);
            _loc10_ = _loc7_.intersectRay(_loc8_,_loc9_,param3,param4);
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
      
      public function swapChildrenAt(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object3D = null;
         var _loc5_:Object3D = null;
         var _loc6_:Object3D = null;
         if(param1 < 0 || param2 < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         if(param1 != param2)
         {
            _loc4_ = this.childrenList;
            _loc3_ = 0;
            while(_loc3_ < param1)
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
            while(_loc3_ < param2)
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
      
      public function contains(param1:Object3D) : Boolean
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(param1 == this)
         {
            return true;
         }
         var _loc2_:Object3D = this.childrenList;
         while(_loc2_ != null)
         {
            if(_loc2_ is Object3DContainer)
            {
               if((_loc2_ as Object3DContainer).contains(param1))
               {
                  return true;
               }
            }
            else if(_loc2_ == param1)
            {
               return true;
            }
            _loc2_ = _loc2_.next;
         }
         return false;
      }
      
      public function getChildByName(param1:String) : Object3D
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter name must be non-null.");
         }
         var _loc2_:Object3D = this.childrenList;
         while(_loc2_ != null)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc2_ = _loc2_.next;
         }
         return null;
      }
      
      alternativa3d function addToList(param1:Object3D, param2:Object3D = null) : void
      {
         var _loc3_:Object3D = null;
         param1.next = param2;
         param1._parent = this;
         if(param2 == this.childrenList)
         {
            this.childrenList = param1;
         }
         else
         {
            _loc3_ = this.childrenList;
            while(_loc3_ != null)
            {
               if(_loc3_.next == param2)
               {
                  _loc3_.next = param1;
                  break;
               }
               _loc3_ = _loc3_.next;
            }
         }
      }
      
      public function removeChildAt(param1:int) : Object3D
      {
         if(param1 < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         var _loc2_:Object3D = this.childrenList;
         var _loc3_:int = 0;
         while(_loc3_ < param1)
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
      
      public function getChildIndex(param1:Object3D) : int
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(param1._parent != this)
         {
            throw new ArgumentError("The supplied Object3D must be a child of the caller.");
         }
         var _loc2_:int = 0;
         var _loc3_:Object3D = this.childrenList;
         while(_loc3_ != null)
         {
            if(_loc3_ == param1)
            {
               return _loc2_;
            }
            _loc2_++;
            _loc3_ = _loc3_.next;
         }
         throw new ArgumentError("Cannot get child index.");
      }
      
      public function addChildAt(param1:Object3D, param2:int) : Object3D
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(param1 == this)
         {
            throw new ArgumentError("An object cannot be added as a child of itself.");
         }
         if(param2 < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         var _loc3_:Object3DContainer = _parent;
         while(_loc3_ != null)
         {
            if(_loc3_ == param1)
            {
               throw new ArgumentError("An object cannot be added as a child to one of it\'s children (or children\'s children, etc.).");
            }
            _loc3_ = _loc3_._parent;
         }
         var _loc4_:Object3D = this.childrenList;
         var _loc5_:int = 0;
         while(_loc5_ < param2)
         {
            if(_loc4_ == null)
            {
               throw new RangeError("The supplied index is out of bounds.");
            }
            _loc4_ = _loc4_.next;
            _loc5_++;
         }
         if(param1._parent != null)
         {
            param1._parent.removeChild(param1);
         }
         this.addToList(param1,_loc4_);
         return param1;
      }
      
      public function swapChildren(param1:Object3D, param2:Object3D) : void
      {
         var _loc3_:Object3D = null;
         if(param1 == null || param2 == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(param1._parent != this || param2._parent != this)
         {
            throw new ArgumentError("The supplied Object3D must be a child of the caller.");
         }
         if(param1 != param2)
         {
            if(param1.next == param2)
            {
               this.removeChild(param2);
               this.addToList(param2,param1);
            }
            else if(param2.next == param1)
            {
               this.removeChild(param1);
               this.addToList(param1,param2);
            }
            else
            {
               _loc3_ = param1.next;
               this.removeChild(param1);
               this.addToList(param1,param2);
               this.removeChild(param2);
               this.addToList(param2,_loc3_);
            }
         }
      }
      
      override alternativa3d function draw(param1:Camera3D) : void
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
                  if(_loc2_.isTransparent)
                  {
                     param1.transparentObjects[int(param1.numTransparent++)] = _loc2_;
                  }
                  else
                  {
                     _loc2_.draw(param1);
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
      
      public function removeChild(param1:Object3D) : Object3D
      {
         var _loc2_:Object3D = null;
         var _loc3_:Object3D = null;
         if(param1 == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(param1._parent != this)
         {
            throw new ArgumentError("The supplied Object3D must be a child of the caller.");
         }
         _loc3_ = this.childrenList;
         while(_loc3_ != null)
         {
            if(_loc3_ == param1)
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
               return param1;
            }
            _loc2_ = _loc3_;
            _loc3_ = _loc3_.next;
         }
         throw new ArgumentError("Cannot remove child.");
      }
      
      public function getChildAt(param1:int) : Object3D
      {
         if(param1 < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         var _loc2_:Object3D = this.childrenList;
         var _loc3_:int = 0;
         while(_loc3_ < param1)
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
      
      public function addChild(param1:Object3D) : Object3D
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(param1 == this)
         {
            throw new ArgumentError("An object cannot be added as a child of itself.");
         }
         var _loc2_:Object3DContainer = _parent;
         while(_loc2_ != null)
         {
            if(_loc2_ == param1)
            {
               throw new ArgumentError("An object cannot be added as a child to one of it\'s children (or children\'s children, etc.).");
            }
            _loc2_ = _loc2_._parent;
         }
         if(param1._parent != null)
         {
            param1._parent.removeChild(param1);
         }
         this.addToList(param1);
         return param1;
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
      
      override alternativa3d function updateBounds(param1:Object3D, param2:Matrix3D = null) : void
      {
         var _loc3_:Object3D = this.childrenList;
         while(_loc3_ != null)
         {
            _loc3_.composeMatrix();
            if(param2 != null)
            {
               _loc3_.cameraMatrix.append(param2);
            }
            _loc3_.updateBounds(param1,_loc3_.cameraMatrix);
            _loc3_ = _loc3_.next;
         }
      }
      
      public function setChildIndex(param1:Object3D, param2:int) : void
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter child must be non-null.");
         }
         if(param1._parent != this)
         {
            throw new ArgumentError("The supplied Object3D must be a child of the caller.");
         }
         if(param2 < 0)
         {
            throw new RangeError("The supplied index is out of bounds.");
         }
         var _loc3_:Object3D = this.childrenList;
         var _loc4_:int = 0;
         while(_loc4_ < param2)
         {
            if(_loc3_ == null)
            {
               throw new RangeError("The supplied index is out of bounds.");
            }
            _loc3_ = _loc3_.next;
            _loc4_++;
         }
         this.removeChild(param1);
         this.addToList(param1,_loc3_);
      }
   }
}

