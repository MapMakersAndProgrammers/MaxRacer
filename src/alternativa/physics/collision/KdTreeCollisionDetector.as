package alternativa.physics.collision
{
   import alternativa.physics.Body;
   import alternativa.physics.Contact;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.colliders.BoxBoxCollider;
   import alternativa.physics.collision.colliders.BoxSphereCollider;
   import alternativa.physics.collision.colliders.BoxRectCollider;
   import alternativa.physics.collision.colliders.BoxTriangleCollider;
   import alternativa.physics.collision.colliders.SphereSphereCollider;
   import alternativa.physics.collision.types.BoundBox;
   import alternativa.physics.collision.types.RayHit;
   
   public class KdTreeCollisionDetector implements ICollisionDetector
   {
      
      private static var §_-Hs§:BoundBox = new BoundBox();
      
      public var §_-r§:CollisionKdTree;
      
      public var §_-Ki§:Vector.<CollisionPrimitive>;
      
      public var §_-4u§:int;
      
      public var §_-O5§:Number = 0.0001;
      
      private var §_-3b§:Object = {};
      
      private var §_-MD§:MinMax = new MinMax();
      
      private var §_-88§:Vector3 = new Vector3();
      
      private var §_-La§:Vector3 = new Vector3();
      
      private var §_-Ja§:RayHit = new RayHit();
      
      public function KdTreeCollisionDetector()
      {
         super();
         this.§_-r§ = new CollisionKdTree();
         this.§_-Ki§ = new Vector.<CollisionPrimitive>();
         this.§_-Ag§(CollisionPrimitive.§_-9U§,CollisionPrimitive.§_-9U§,new BoxBoxCollider());
         this.§_-Ag§(CollisionPrimitive.§_-9U§,CollisionPrimitive.§_-J4§,new BoxSphereCollider());
         this.§_-Ag§(CollisionPrimitive.§_-9U§,CollisionPrimitive.§_-4v§,new BoxRectCollider());
         this.§_-Ag§(CollisionPrimitive.§_-9U§,CollisionPrimitive.§_-Cj§,new BoxTriangleCollider());
         this.§_-Ag§(CollisionPrimitive.§_-J4§,CollisionPrimitive.§_-J4§,new SphereSphereCollider());
      }
      
      public function §_-HU§(param1:CollisionPrimitive, param2:Boolean = true) : Boolean
      {
         return true;
      }
      
      public function §_-IX§(param1:CollisionPrimitive, param2:Boolean = true) : Boolean
      {
         return true;
      }
      
      public function §_-3Y§(param1:Vector.<CollisionPrimitive>) : void
      {
         this.§_-r§.§_-5U§(param1);
      }
      
      public function §_-E6§(param1:Contact) : Contact
      {
         return param1;
      }
      
      public function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:Contact) : Boolean
      {
         if((param1.§_-5J§ & param2.§_-5J§) == 0)
         {
            return false;
         }
         if(param1.body != null && param1.body == param2.body)
         {
            return false;
         }
         if(!param1.aabb.§_-Bh§(param2.aabb,0.01))
         {
            return false;
         }
         var _loc4_:ICollider = this.§_-3b§[param1.type <= param2.type ? param1.type << 16 | param2.type : param2.type << 16 | param1.type] as ICollider;
         if(_loc4_ != null && _loc4_.getContact(param1,param2,param3))
         {
            if(param1.postCollisionPredicate != null && !param1.postCollisionPredicate.§_-Ix§(param2))
            {
               return false;
            }
            if(param2.postCollisionPredicate != null && !param2.postCollisionPredicate.§_-Ix§(param1))
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public function §_-2J§(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean
      {
         if((param1.§_-5J§ & param2.§_-5J§) == 0)
         {
            return false;
         }
         if(param1.body != null && param1.body == param2.body)
         {
            return false;
         }
         if(!param1.aabb.§_-Bh§(param2.aabb,0.01))
         {
            return false;
         }
         var _loc3_:ICollider = this.§_-3b§[param1.type <= param2.type ? param1.type << 16 | param2.type : param2.type << 16 | param1.type] as ICollider;
         if(_loc3_ != null && _loc3_.haveCollision(param1,param2))
         {
            if(param1.postCollisionPredicate != null && !param1.postCollisionPredicate.§_-Ix§(param2))
            {
               return false;
            }
            if(param2.postCollisionPredicate != null && !param2.postCollisionPredicate.§_-Ix§(param1))
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public function raycast(param1:Vector3, param2:Vector3, param3:int, param4:Number, param5:IRayCollisionPredicate, param6:RayHit) : Boolean
      {
         var _loc7_:Boolean = this.§_-IW§(param1,param2,param3,param4,param5,param6);
         var _loc8_:Boolean = this.§_-Ch§(param1,param2,param3,param4,param5,this.§_-Ja§);
         if(!((_loc8_) || _loc7_))
         {
            return false;
         }
         if(_loc8_ && _loc7_)
         {
            if(param6.t > this.§_-Ja§.t)
            {
               param6.copy(this.§_-Ja§);
            }
            return true;
         }
         if(_loc7_)
         {
            return true;
         }
         param6.copy(this.§_-Ja§);
         return true;
      }
      
      public function §_-IW§(param1:Vector3, param2:Vector3, param3:int, param4:Number, param5:IRayCollisionPredicate, param6:RayHit) : Boolean
      {
         if(!this.§_-8f§(param1,param2,this.§_-r§.§_-2T§.§_-96§,this.§_-MD§))
         {
            return false;
         }
         if(this.§_-MD§.max < 0 || this.§_-MD§.min > param4)
         {
            return false;
         }
         if(this.§_-MD§.min <= 0)
         {
            this.§_-MD§.min = 0;
            this.§_-La§.x = param1.x;
            this.§_-La§.y = param1.y;
            this.§_-La§.z = param1.z;
         }
         else
         {
            this.§_-La§.x = param1.x + this.§_-MD§.min * param2.x;
            this.§_-La§.y = param1.y + this.§_-MD§.min * param2.y;
            this.§_-La§.z = param1.z + this.§_-MD§.min * param2.z;
         }
         if(this.§_-MD§.max > param4)
         {
            this.§_-MD§.max = param4;
         }
         var _loc7_:Boolean = this.§var §(this.§_-r§.§_-2T§,param1,this.§_-La§,param2,param3,this.§_-MD§.min,this.§_-MD§.max,param5,param6);
         return _loc7_ ? param6.t <= param4 : false;
      }
      
      public function §_-Jh§(param1:Body, param2:CollisionPrimitive) : Boolean
      {
         return false;
      }
      
      private function §_-Ag§(param1:int, param2:int, param3:ICollider) : void
      {
         this.§_-3b§[param1 <= param2 ? param1 << 16 | param2 : param2 << 16 | param1] = param3;
      }
      
      private function §_-L3§(param1:CollisionKdNode, param2:CollisionPrimitive, param3:Contact) : Contact
      {
         return null;
      }
      
      private function §_-Ch§(param1:Vector3, param2:Vector3, param3:int, param4:Number, param5:IRayCollisionPredicate, param6:RayHit) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc12_:CollisionPrimitive = null;
         var _loc13_:BoundBox = null;
         var _loc14_:Number = NaN;
         var _loc7_:Number = param1.x + param2.x * param4;
         var _loc8_:Number = param1.y + param2.y * param4;
         var _loc9_:Number = param1.z + param2.z * param4;
         if(_loc7_ < param1.x)
         {
            §_-Hs§.minX = _loc7_;
            §_-Hs§.maxX = param1.x;
         }
         else
         {
            §_-Hs§.minX = param1.x;
            §_-Hs§.maxX = _loc7_;
         }
         if(_loc8_ < param1.y)
         {
            §_-Hs§.minY = _loc8_;
            §_-Hs§.maxY = param1.y;
         }
         else
         {
            §_-Hs§.minY = param1.y;
            §_-Hs§.maxY = _loc8_;
         }
         if(_loc9_ < param1.z)
         {
            §_-Hs§.minZ = _loc9_;
            §_-Hs§.maxZ = param1.z;
         }
         else
         {
            §_-Hs§.minZ = param1.z;
            §_-Hs§.maxZ = _loc9_;
         }
         _loc10_ = param4 + 1;
         var _loc11_:int = 0;
         while(_loc11_ < this.§_-4u§)
         {
            _loc12_ = this.§_-Ki§[_loc11_];
            if((_loc12_.§_-5J§ & param3) != 0)
            {
               _loc13_ = _loc12_.aabb;
               if(!(§_-Hs§.maxX < _loc13_.minX || §_-Hs§.minX > _loc13_.maxX || §_-Hs§.maxY < _loc13_.minY || §_-Hs§.minY > _loc13_.maxY || §_-Hs§.maxZ < _loc13_.minZ || §_-Hs§.minZ > _loc13_.maxZ))
               {
                  if(!(param5 != null && _loc12_.body != null && !param5.considerBody(_loc12_.body)))
                  {
                     _loc14_ = _loc12_.raycast(param1,param2,this.§_-O5§,this.§_-88§);
                     if(_loc14_ > 0 && _loc14_ < _loc10_)
                     {
                        _loc10_ = _loc14_;
                        param6.primitive = _loc12_;
                        param6.normal.x = this.§_-88§.x;
                        param6.normal.y = this.§_-88§.y;
                        param6.normal.z = this.§_-88§.z;
                     }
                  }
               }
            }
            _loc11_++;
         }
         if(_loc10_ > param4)
         {
            return false;
         }
         param6.pos.x = param1.x + param2.x * _loc10_;
         param6.pos.y = param1.y + param2.y * _loc10_;
         param6.pos.z = param1.z + param2.z * _loc10_;
         param6.t = _loc10_;
         return true;
      }
      
      private function §_-8f§(param1:Vector3, param2:Vector3, param3:BoundBox, param4:MinMax) : Boolean
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         param4.min = -1;
         param4.max = 1e+308;
         var _loc7_:int = 0;
         for(; _loc7_ < 3; _loc7_++)
         {
            switch(_loc7_)
            {
               case 0:
                  if(!(param2.x < this.§_-O5§ && param2.x > -this.§_-O5§))
                  {
                     _loc5_ = (param3.minX - param1.x) / param2.x;
                     _loc6_ = (param3.maxX - param1.x) / param2.x;
                     break;
                  }
                  if(param1.x < param3.minX || param1.x > param3.maxX)
                  {
                     return false;
                  }
                  continue;
               case 1:
                  if(!(param2.y < this.§_-O5§ && param2.y > -this.§_-O5§))
                  {
                     _loc5_ = (param3.minY - param1.y) / param2.y;
                     _loc6_ = (param3.maxY - param1.y) / param2.y;
                     break;
                  }
                  if(param1.y < param3.minY || param1.y > param3.maxY)
                  {
                     return false;
                  }
                  continue;
               case 2:
                  if(!(param2.z < this.§_-O5§ && param2.z > -this.§_-O5§))
                  {
                     _loc5_ = (param3.minZ - param1.z) / param2.z;
                     _loc6_ = (param3.maxZ - param1.z) / param2.z;
                     break;
                  }
                  if(param1.z < param3.minZ || param1.z > param3.maxZ)
                  {
                     return false;
                  }
                  continue;
            }
            if(_loc5_ < _loc6_)
            {
               if(_loc5_ > param4.min)
               {
                  param4.min = _loc5_;
               }
               if(_loc6_ < param4.max)
               {
                  param4.max = _loc6_;
               }
            }
            else
            {
               if(_loc6_ > param4.min)
               {
                  param4.min = _loc6_;
               }
               if(_loc5_ < param4.max)
               {
                  param4.max = _loc5_;
               }
            }
            if(param4.max < param4.min)
            {
               return false;
            }
         }
         return true;
      }
      
      private function §var §(param1:CollisionKdNode, param2:Vector3, param3:Vector3, param4:Vector3, param5:int, param6:Number, param7:Number, param8:IRayCollisionPredicate, param9:RayHit) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc11_:CollisionKdNode = null;
         var _loc12_:Boolean = false;
         if(param1.indices != null && this.§_-CE§(param2,param4,param5,this.§_-r§.§_-Gx§,param1.indices,param8,param9))
         {
            return true;
         }
         if(param1.§finally§ == -1)
         {
            return false;
         }
         switch(param1.§finally§)
         {
            case 0:
               if(param4.x > -this.§_-O5§ && param4.x < this.§_-O5§)
               {
                  _loc10_ = param7 + 1;
               }
               else
               {
                  _loc10_ = (param1.§_-Mo§ - param2.x) / param4.x;
               }
               _loc11_ = param3.x < param1.§_-Mo§ ? param1.§_-Ov§ : param1.§_-8P§;
               break;
            case 1:
               if(param4.y > -this.§_-O5§ && param4.y < this.§_-O5§)
               {
                  _loc10_ = param7 + 1;
               }
               else
               {
                  _loc10_ = (param1.§_-Mo§ - param2.y) / param4.y;
               }
               _loc11_ = param3.y < param1.§_-Mo§ ? param1.§_-Ov§ : param1.§_-8P§;
               break;
            case 2:
               if(param4.z > -this.§_-O5§ && param4.z < this.§_-O5§)
               {
                  _loc10_ = param7 + 1;
               }
               else
               {
                  _loc10_ = (param1.§_-Mo§ - param2.z) / param4.z;
               }
               _loc11_ = param3.z < param1.§_-Mo§ ? param1.§_-Ov§ : param1.§_-8P§;
         }
         if(_loc10_ < param6 || _loc10_ > param7)
         {
            return this.§var §(_loc11_,param2,param3,param4,param5,param6,param7,param8,param9);
         }
         _loc12_ = this.§var §(_loc11_,param2,param3,param4,param5,param6,_loc10_,param8,param9);
         if(_loc12_)
         {
            return true;
         }
         this.§_-La§.x = param2.x + _loc10_ * param4.x;
         this.§_-La§.y = param2.y + _loc10_ * param4.y;
         this.§_-La§.z = param2.z + _loc10_ * param4.z;
         return this.§var §(_loc11_ == param1.§_-Ov§ ? param1.§_-8P§ : param1.§_-Ov§,param2,this.§_-La§,param4,param5,_loc10_,param7,param8,param9);
      }
      
      private function §_-CE§(param1:Vector3, param2:Vector3, param3:int, param4:Vector.<CollisionPrimitive>, param5:Vector.<int>, param6:IRayCollisionPredicate, param7:RayHit) : Boolean
      {
         var _loc11_:CollisionPrimitive = null;
         var _loc12_:Number = NaN;
         var _loc8_:int = int(param5.length);
         var _loc9_:Number = 1e+308;
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            _loc11_ = param4[param5[_loc10_]];
            if((_loc11_.§_-5J§ & param3) != 0)
            {
               if(!(param6 != null && _loc11_.body != null && !param6.considerBody(_loc11_.body)))
               {
                  _loc12_ = _loc11_.raycast(param1,param2,this.§_-O5§,this.§_-88§);
                  if(_loc12_ > 0 && _loc12_ < _loc9_)
                  {
                     _loc9_ = _loc12_;
                     param7.primitive = _loc11_;
                     param7.normal.x = this.§_-88§.x;
                     param7.normal.y = this.§_-88§.y;
                     param7.normal.z = this.§_-88§.z;
                  }
               }
            }
            _loc10_++;
         }
         if(_loc9_ == 1e+308)
         {
            return false;
         }
         param7.pos.x = param1.x + param2.x * _loc9_;
         param7.pos.y = param1.y + param2.y * _loc9_;
         param7.pos.z = param1.z + param2.z * _loc9_;
         param7.t = _loc9_;
         return true;
      }
   }
}

class MinMax
{
   
   public var min:Number = 0;
   
   public var max:Number = 0;
   
   public function MinMax()
   {
      super();
   }
}
