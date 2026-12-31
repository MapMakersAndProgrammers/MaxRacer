package classes
{
   import alternativa.physics.Body;
   import alternativa.physics.BodyListItem;
   import alternativa.physics.BodyList;
   import alternativa.physics.Contact;
   import alternativa.physics.ContactPoint;
   import alternativa.physics.CollisionPrimitiveListItem;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.IBodyCollisionPredicate;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.CollisionKdTree;
   import alternativa.physics.collision.ICollider;
   import alternativa.physics.collision.IRayCollisionPredicate;
   import alternativa.physics.collision.ICollisionDetector;
   import alternativa.physics.collision.CollisionKdNode;
   import alternativa.physics.collision.colliders.BoxBoxCollider;
   import alternativa.physics.collision.colliders.BoxSphereCollider;
   import alternativa.physics.collision.colliders.BoxRectCollider;
   import alternativa.physics.collision.colliders.BoxTriangleCollider;
   import alternativa.physics.collision.types.BoundBox;
   import alternativa.physics.collision.types.RayHit;
   import flash.utils.Dictionary;
   
   public class §_-DK§ implements ICollisionDetector
   {
      
      private var §_-Hs§:BoundBox = new BoundBox();
      
      private var §_-83§:BodyList = new BodyList();
      
      private var §_-r§:CollisionKdTree;
      
      private var §_-H1§:BodyList;
      
      private var §_-Ja§:RayHit = new RayHit();
      
      public var §_-O5§:Number = 0.0001;
      
      private var §_-MD§:MinMax = new MinMax();
      
      private var §_-88§:Vector3 = new Vector3();
      
      private var §_-La§:Vector3 = new Vector3();
      
      public var §_-AB§:Body;
      
      private var §_-3b§:Object = new Dictionary();
      
      public function §_-DK§()
      {
         super();
         this.§_-r§ = new CollisionKdTree();
         this.§_-H1§ = new BodyList();
         this.§_-Ag§(CollisionPrimitive.§_-9U§,CollisionPrimitive.§_-9U§,new BoxBoxCollider());
         this.§_-Ag§(CollisionPrimitive.§_-9U§,CollisionPrimitive.§_-4v§,new BoxRectCollider());
         this.§_-Ag§(CollisionPrimitive.§_-9U§,CollisionPrimitive.§_-Cj§,new BoxTriangleCollider());
         this.§_-Ag§(CollisionPrimitive.§_-9U§,CollisionPrimitive.§_-J4§,new BoxSphereCollider());
      }
      
      public function §_-E6§(param1:Contact) : Contact
      {
         var _loc2_:CollisionPrimitiveListItem = null;
         var _loc4_:Body = null;
         var _loc5_:Body = null;
         var _loc6_:BodyListItem = null;
         var _loc7_:Body = null;
         var _loc8_:Body = null;
         var _loc3_:BodyListItem = this.§_-H1§.head;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_.body;
            if(!_loc4_.frozen)
            {
               _loc2_ = _loc4_.collisionPrimitives.head;
               while(_loc2_ != null)
               {
                  param1 = this.§_-L3§(this.§_-r§.§_-2T§,_loc2_.primitive,param1);
                  _loc2_ = _loc2_.next;
               }
            }
            _loc5_ = _loc4_;
            if(_loc5_ != null)
            {
               _loc6_ = _loc3_.next;
               while(_loc6_ != null)
               {
                  _loc7_ = _loc6_.body;
                  if(_loc4_.frozen && _loc7_.frozen || !_loc4_.aabb.§_-Bh§(_loc7_.aabb,0.1))
                  {
                     _loc6_ = _loc6_.next;
                  }
                  else
                  {
                     _loc8_ = _loc7_;
                     if(_loc8_ != null)
                     {
                        param1 = this.§_-4R§(_loc5_,_loc8_,param1);
                     }
                     _loc6_ = _loc6_.next;
                  }
               }
            }
            _loc3_ = _loc3_.next;
         }
         return param1;
      }
      
      private function §_-O7§(param1:Vector.<CollisionPrimitive>, param2:Vector.<CollisionPrimitive>, param3:Contact) : Contact
      {
         var _loc7_:CollisionPrimitive = null;
         var _loc8_:int = 0;
         var _loc9_:CollisionPrimitive = null;
         var _loc10_:IBodyCollisionPredicate = null;
         var _loc4_:int = int(param1.length);
         var _loc5_:int = int(param2.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc7_ = param1[_loc6_];
            _loc8_ = 0;
            while(_loc8_ < _loc5_)
            {
               _loc9_ = param2[_loc8_];
               if(this.getContact(_loc7_,_loc9_,param3))
               {
                  _loc10_ = _loc7_.body.postCollisionPredicate;
                  if(_loc10_ != null && !_loc10_.§_-BZ§(_loc7_.body,_loc9_.body))
                  {
                     return param3;
                  }
                  _loc10_ = _loc9_.body.postCollisionPredicate;
                  if(_loc10_ != null && !_loc10_.§_-BZ§(_loc9_.body,_loc7_.body))
                  {
                     return param3;
                  }
                  param3 = param3.next;
               }
               _loc8_++;
            }
            _loc6_++;
         }
         return param3;
      }
      
      private function §_-L3§(param1:CollisionKdNode, param2:CollisionPrimitive, param3:Contact) : Contact
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Vector.<CollisionPrimitive> = null;
         var _loc7_:Vector.<int> = null;
         var _loc8_:* = 0;
         if(param1.indices != null)
         {
            _loc6_ = this.§_-r§.§_-Gx§;
            _loc7_ = param1.indices;
            _loc8_ = int(_loc7_.length - 1);
            while(_loc8_ >= 0)
            {
               if(this.getContact(param2,_loc6_[_loc7_[_loc8_]],param3))
               {
                  param3 = param3.next;
               }
               _loc8_--;
            }
         }
         if(param1.§finally§ == -1)
         {
            return param3;
         }
         switch(param1.§finally§)
         {
            case 0:
               _loc4_ = param2.aabb.minX;
               _loc5_ = param2.aabb.maxX;
               break;
            case 1:
               _loc4_ = param2.aabb.minY;
               _loc5_ = param2.aabb.maxY;
               break;
            case 2:
               _loc4_ = param2.aabb.minZ;
               _loc5_ = param2.aabb.maxZ;
         }
         if(_loc4_ < param1.§_-Mo§)
         {
            param3 = this.§_-L3§(param1.§_-Ov§,param2,param3);
         }
         if(_loc5_ > param1.§_-Mo§)
         {
            param3 = this.§_-L3§(param1.§_-8P§,param2,param3);
         }
         if(param1.§_-Ah§ != null && _loc4_ < param1.§_-Mo§ && _loc5_ > param1.§_-Mo§)
         {
            param3 = this.§_-L3§(param1.§_-Ah§.§_-2T§,param2,param3);
         }
         return param3;
      }
      
      public function §_-DX§(param1:CollisionPrimitive) : Boolean
      {
         return this.§_-5§(param1,this.§_-r§.§_-2T§);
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
         var _loc3_:int = param1.type <= param2.type ? param1.type << 16 | param2.type : param2.type << 16 | param1.type;
         var _loc4_:ICollider = this.§_-3b§[_loc3_];
         if(_loc4_ != null && _loc4_.haveCollision(param1,param2))
         {
            if(param1.postCollisionPredicate != null && !param1.postCollisionPredicate.§_-Ix§(param2))
            {
               return false;
            }
            return !(param2.postCollisionPredicate != null && !param2.postCollisionPredicate.§_-Ix§(param1));
         }
         return false;
      }
      
      public function §_-6J§(param1:Body) : void
      {
         this.§_-H1§.remove(param1);
      }
      
      public function §_-H8§(param1:Body) : void
      {
         this.§_-H1§.append(param1);
      }
      
      private function §_-Ch§(param1:Vector3, param2:Vector3, param3:int, param4:Number, param5:IRayCollisionPredicate, param6:RayHit) : Boolean
      {
         var _loc12_:Body = null;
         var _loc13_:BoundBox = null;
         var _loc14_:CollisionPrimitiveListItem = null;
         var _loc15_:CollisionPrimitive = null;
         var _loc16_:Number = NaN;
         var _loc7_:Number = param1.x + param2.x * param4;
         var _loc8_:Number = param1.y + param2.y * param4;
         var _loc9_:Number = param1.z + param2.z * param4;
         if(_loc7_ < param1.x)
         {
            this.§_-Hs§.minX = _loc7_;
            this.§_-Hs§.maxX = param1.x;
         }
         else
         {
            this.§_-Hs§.minX = param1.x;
            this.§_-Hs§.maxX = _loc7_;
         }
         if(_loc8_ < param1.y)
         {
            this.§_-Hs§.minY = _loc8_;
            this.§_-Hs§.maxY = param1.y;
         }
         else
         {
            this.§_-Hs§.minY = param1.y;
            this.§_-Hs§.maxY = _loc8_;
         }
         if(_loc9_ < param1.z)
         {
            this.§_-Hs§.minZ = _loc9_;
            this.§_-Hs§.maxZ = param1.z;
         }
         else
         {
            this.§_-Hs§.minZ = param1.z;
            this.§_-Hs§.maxZ = _loc9_;
         }
         var _loc10_:Number = param4 + 1;
         var _loc11_:BodyListItem = this.§_-H1§.head;
         while(_loc11_ != null)
         {
            _loc12_ = _loc11_.body;
            _loc13_ = _loc12_.aabb;
            if(this.§_-Hs§.maxX < _loc13_.minX || this.§_-Hs§.minX > _loc13_.maxX || this.§_-Hs§.maxY < _loc13_.minY || this.§_-Hs§.minY > _loc13_.maxY || this.§_-Hs§.maxZ < _loc13_.minZ || this.§_-Hs§.minZ > _loc13_.maxZ)
            {
               _loc11_ = _loc11_.next;
            }
            else
            {
               _loc14_ = _loc12_.collisionPrimitives.head;
               while(_loc14_ != null)
               {
                  _loc15_ = _loc14_.primitive;
                  if((_loc15_.§_-5J§ & param3) == 0)
                  {
                     _loc14_ = _loc14_.next;
                  }
                  else
                  {
                     _loc13_ = _loc15_.aabb;
                     if(this.§_-Hs§.maxX < _loc13_.minX || this.§_-Hs§.minX > _loc13_.maxX || this.§_-Hs§.maxY < _loc13_.minY || this.§_-Hs§.minY > _loc13_.maxY || this.§_-Hs§.maxZ < _loc13_.minZ || this.§_-Hs§.minZ > _loc13_.maxZ)
                     {
                        _loc14_ = _loc14_.next;
                     }
                     else if(param5 != null && !param5.considerBody(_loc12_))
                     {
                        _loc14_ = _loc14_.next;
                     }
                     else
                     {
                        _loc16_ = _loc15_.raycast(param1,param2,this.§_-O5§,this.§_-88§);
                        if(_loc16_ > 0 && _loc16_ < _loc10_)
                        {
                           _loc10_ = _loc16_;
                           param6.primitive = _loc15_;
                           param6.normal.x = this.§_-88§.x;
                           param6.normal.y = this.§_-88§.y;
                           param6.normal.z = this.§_-88§.z;
                        }
                        _loc14_ = _loc14_.next;
                     }
                  }
               }
               _loc11_ = _loc11_.next;
            }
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
      
      private function §_-5§(param1:CollisionPrimitive, param2:CollisionKdNode) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Vector.<CollisionPrimitive> = null;
         var _loc6_:Vector.<int> = null;
         var _loc7_:* = 0;
         if(param2.indices != null)
         {
            _loc5_ = this.§_-r§.§_-Gx§;
            _loc6_ = param2.indices;
            _loc7_ = int(_loc6_.length - 1);
            while(_loc7_ >= 0)
            {
               if(this.§_-2J§(param1,_loc5_[_loc6_[_loc7_]]))
               {
                  return true;
               }
               _loc7_--;
            }
         }
         if(param2.§finally§ == -1)
         {
            return false;
         }
         switch(param2.§finally§)
         {
            case 0:
               _loc3_ = param1.aabb.minX;
               _loc4_ = param1.aabb.maxX;
               break;
            case 1:
               _loc3_ = param1.aabb.minY;
               _loc4_ = param1.aabb.maxY;
               break;
            case 2:
               _loc3_ = param1.aabb.minZ;
               _loc4_ = param1.aabb.maxZ;
         }
         if(param2.§_-Ah§ != null && _loc3_ < param2.§_-Mo§ && _loc4_ > param2.§_-Mo§)
         {
            if(this.§_-5§(param1,param2.§_-Ah§.§_-2T§))
            {
               return true;
            }
         }
         if(_loc3_ < param2.§_-Mo§)
         {
            if(this.§_-5§(param1,param2.§_-Ov§))
            {
               return true;
            }
         }
         if(_loc4_ > param2.§_-Mo§)
         {
            if(this.§_-5§(param1,param2.§_-8P§))
            {
               return true;
            }
         }
         return false;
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
      
      private function §var §(param1:CollisionKdNode, param2:Vector3, param3:Vector3, param4:Vector3, param5:int, param6:Number, param7:Number, param8:IRayCollisionPredicate, param9:RayHit) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc11_:CollisionKdNode = null;
         var _loc12_:Boolean = false;
         var _loc13_:CollisionKdNode = null;
         var _loc14_:* = 0;
         var _loc15_:CollisionPrimitive = null;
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
         if(param1.§_-Ah§ != null)
         {
            _loc13_ = param1.§_-Ah§.§_-2T§;
            while(_loc13_ != null && _loc13_.§finally§ != -1)
            {
               switch(_loc13_.§finally§)
               {
                  case 0:
                     _loc13_ = this.§_-La§.x < _loc13_.§_-Mo§ ? _loc13_.§_-Ov§ : _loc13_.§_-8P§;
                     break;
                  case 1:
                     _loc13_ = this.§_-La§.y < _loc13_.§_-Mo§ ? _loc13_.§_-Ov§ : _loc13_.§_-8P§;
                     break;
                  case 2:
                     _loc13_ = this.§_-La§.z < _loc13_.§_-Mo§ ? _loc13_.§_-Ov§ : _loc13_.§_-8P§;
               }
            }
            if(_loc13_ != null && _loc13_.indices != null)
            {
               _loc14_ = int(_loc13_.indices.length - 1);
               while(_loc14_ >= 0)
               {
                  _loc15_ = this.§_-r§.§_-Gx§[_loc13_.indices[_loc14_]];
                  if((_loc15_.§_-5J§ & param5) != 0)
                  {
                     if(!(param8 != null && _loc15_.body != null && !param8.considerBody(_loc15_.body)))
                     {
                        param9.t = _loc15_.raycast(param2,param4,this.§_-O5§,param9.normal);
                        if(param9.t >= 0)
                        {
                           param9.pos.copy(this.§_-La§);
                           param9.primitive = _loc15_;
                           return true;
                        }
                     }
                  }
                  _loc14_--;
               }
            }
         }
         return this.§var §(_loc11_ == param1.§_-Ov§ ? param1.§_-8P§ : param1.§_-Ov§,param2,this.§_-La§,param4,param5,_loc10_,param7,param8,param9);
      }
      
      private function §_-4R§(param1:Body, param2:Body, param3:Contact) : Contact
      {
         var _loc5_:CollisionPrimitiveListItem = null;
         var _loc4_:CollisionPrimitiveListItem = param1.collisionPrimitives.head;
         while(_loc4_ != null)
         {
            _loc5_ = param2.collisionPrimitives.head;
            while(_loc5_ != null)
            {
               if(this.getContact(_loc4_.primitive,_loc5_.primitive,param3))
               {
                  param3 = param3.next;
               }
               _loc5_ = _loc5_.next;
            }
            _loc4_ = _loc4_.next;
         }
         return param3;
      }
      
      public function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:Contact) : Boolean
      {
         var _loc6_:Body = null;
         var _loc7_:Body = null;
         var _loc8_:Number = NaN;
         var _loc9_:* = 0;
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
         var _loc4_:int = param1.type <= param2.type ? param1.type << 16 | param2.type : param2.type << 16 | param1.type;
         var _loc5_:ICollider = this.§_-3b§[_loc4_];
         if(_loc5_ != null && _loc5_.getContact(param1,param2,param3))
         {
            if(param1.postCollisionPredicate != null && !param1.postCollisionPredicate.§_-Ix§(param2))
            {
               return false;
            }
            if(param2.postCollisionPredicate != null && !param2.postCollisionPredicate.§_-Ix§(param1))
            {
               return false;
            }
            _loc6_ = param1.body;
            _loc7_ = param2.body;
            if(_loc6_ != null && _loc7_ != null)
            {
               if(_loc6_.postCollisionPredicate != null && !_loc6_.postCollisionPredicate.§_-BZ§(_loc6_,_loc7_))
               {
                  return false;
               }
               if(_loc7_.postCollisionPredicate != null && !_loc7_.postCollisionPredicate.§_-BZ§(_loc7_,_loc6_))
               {
                  return false;
               }
            }
            param3.maxPenetration = ContactPoint(param3.points[0]).penetration;
            _loc9_ = int(param3.pcount - 1);
            while(_loc9_ >= 1)
            {
               _loc8_ = ContactPoint(param3.points[_loc9_]).penetration;
               if(_loc8_ > param3.maxPenetration)
               {
                  param3.maxPenetration = _loc8_;
               }
               _loc9_--;
            }
            return true;
         }
         return false;
      }
      
      public function §extends§(param1:Vector.<CollisionPrimitive>, param2:BoundBox = null) : void
      {
         this.§_-r§.§_-5U§(param1,param2);
      }
      
      private function §_-Ag§(param1:int, param2:int, param3:ICollider) : void
      {
         this.§_-3b§[param1 <= param2 ? param1 << 16 | param2 : param2 << 16 | param1] = param3;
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
