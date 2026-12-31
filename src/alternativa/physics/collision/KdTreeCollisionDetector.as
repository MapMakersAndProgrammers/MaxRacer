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
      
      private static var _rayAABB:BoundBox = new BoundBox();
      
      public var tree:CollisionKdTree;
      
      public var dynamicPrimitives:Vector.<CollisionPrimitive>;
      
      public var dynamicPrimitivesNum:int;
      
      public var threshold:Number = 0.0001;
      
      private var colliders:Object = {};
      
      private var _time:MinMax = new MinMax();
      
      private var _n:Vector3 = new Vector3();
      
      private var _o:Vector3 = new Vector3();
      
      private var _dynamicIntersection:RayHit = new RayHit();
      
      public function KdTreeCollisionDetector()
      {
         super();
         this.tree = new CollisionKdTree();
         this.dynamicPrimitives = new Vector.<CollisionPrimitive>();
         this.addCollider(CollisionPrimitive.BOX,CollisionPrimitive.BOX,new BoxBoxCollider());
         this.addCollider(CollisionPrimitive.BOX,CollisionPrimitive.SPHERE,new BoxSphereCollider());
         this.addCollider(CollisionPrimitive.BOX,CollisionPrimitive.RECT,new BoxRectCollider());
         this.addCollider(CollisionPrimitive.BOX,CollisionPrimitive.TRIANGLE,new BoxTriangleCollider());
         this.addCollider(CollisionPrimitive.SPHERE,CollisionPrimitive.SPHERE,new SphereSphereCollider());
      }
      
      public function addPrimitive(param1:CollisionPrimitive, param2:Boolean = true) : Boolean
      {
         return true;
      }
      
      public function removePrimitive(param1:CollisionPrimitive, param2:Boolean = true) : Boolean
      {
         return true;
      }
      
      public function init(param1:Vector.<CollisionPrimitive>) : void
      {
         this.tree.createTree(param1);
      }
      
      public function getAllContacts(param1:Contact) : Contact
      {
         return param1;
      }
      
      public function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:Contact) : Boolean
      {
         if((param1.collisionGroup & param2.collisionGroup) == 0)
         {
            return false;
         }
         if(param1.body != null && param1.body == param2.body)
         {
            return false;
         }
         if(!param1.aabb.intersects(param2.aabb,0.01))
         {
            return false;
         }
         var _loc4_:ICollider = this.colliders[param1.type <= param2.type ? param1.type << 16 | param2.type : param2.type << 16 | param1.type] as ICollider;
         if(_loc4_ != null && _loc4_.getContact(param1,param2,param3))
         {
            if(param1.postCollisionPredicate != null && !param1.postCollisionPredicate.considerCollision(param2))
            {
               return false;
            }
            if(param2.postCollisionPredicate != null && !param2.postCollisionPredicate.considerCollision(param1))
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public function testCollision(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean
      {
         if((param1.collisionGroup & param2.collisionGroup) == 0)
         {
            return false;
         }
         if(param1.body != null && param1.body == param2.body)
         {
            return false;
         }
         if(!param1.aabb.intersects(param2.aabb,0.01))
         {
            return false;
         }
         var _loc3_:ICollider = this.colliders[param1.type <= param2.type ? param1.type << 16 | param2.type : param2.type << 16 | param1.type] as ICollider;
         if(_loc3_ != null && _loc3_.haveCollision(param1,param2))
         {
            if(param1.postCollisionPredicate != null && !param1.postCollisionPredicate.considerCollision(param2))
            {
               return false;
            }
            if(param2.postCollisionPredicate != null && !param2.postCollisionPredicate.considerCollision(param1))
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public function raycast(param1:Vector3, param2:Vector3, param3:int, param4:Number, param5:IRayCollisionPredicate, param6:RayHit) : Boolean
      {
         var _loc7_:Boolean = this.raycastStatic(param1,param2,param3,param4,param5,param6);
         var _loc8_:Boolean = this.intersectRayWithDynamic(param1,param2,param3,param4,param5,this._dynamicIntersection);
         if(!((_loc8_) || _loc7_))
         {
            return false;
         }
         if(_loc8_ && _loc7_)
         {
            if(param6.t > this._dynamicIntersection.t)
            {
               param6.copy(this._dynamicIntersection);
            }
            return true;
         }
         if(_loc7_)
         {
            return true;
         }
         param6.copy(this._dynamicIntersection);
         return true;
      }
      
      public function raycastStatic(param1:Vector3, param2:Vector3, param3:int, param4:Number, param5:IRayCollisionPredicate, param6:RayHit) : Boolean
      {
         if(!this.getRayBoundBoxIntersection(param1,param2,this.tree.rootNode.boundBox,this._time))
         {
            return false;
         }
         if(this._time.max < 0 || this._time.min > param4)
         {
            return false;
         }
         if(this._time.min <= 0)
         {
            this._time.min = 0;
            this._o.x = param1.x;
            this._o.y = param1.y;
            this._o.z = param1.z;
         }
         else
         {
            this._o.x = param1.x + this._time.min * param2.x;
            this._o.y = param1.y + this._time.min * param2.y;
            this._o.z = param1.z + this._time.min * param2.z;
         }
         if(this._time.max > param4)
         {
            this._time.max = param4;
         }
         var _loc7_:Boolean = this.testRayAgainstNode(this.tree.rootNode,param1,this._o,param2,param3,this._time.min,this._time.max,param5,param6);
         return _loc7_ ? param6.t <= param4 : false;
      }
      
      public function testBodyPrimitiveCollision(param1:Body, param2:CollisionPrimitive) : Boolean
      {
         return false;
      }
      
      private function addCollider(param1:int, param2:int, param3:ICollider) : void
      {
         this.colliders[param1 <= param2 ? param1 << 16 | param2 : param2 << 16 | param1] = param3;
      }
      
      private function getPrimitiveNodeCollisions(param1:CollisionKdNode, param2:CollisionPrimitive, param3:Contact) : Contact
      {
         return null;
      }
      
      private function intersectRayWithDynamic(param1:Vector3, param2:Vector3, param3:int, param4:Number, param5:IRayCollisionPredicate, param6:RayHit) : Boolean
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
            _rayAABB.minX = _loc7_;
            _rayAABB.maxX = param1.x;
         }
         else
         {
            _rayAABB.minX = param1.x;
            _rayAABB.maxX = _loc7_;
         }
         if(_loc8_ < param1.y)
         {
            _rayAABB.minY = _loc8_;
            _rayAABB.maxY = param1.y;
         }
         else
         {
            _rayAABB.minY = param1.y;
            _rayAABB.maxY = _loc8_;
         }
         if(_loc9_ < param1.z)
         {
            _rayAABB.minZ = _loc9_;
            _rayAABB.maxZ = param1.z;
         }
         else
         {
            _rayAABB.minZ = param1.z;
            _rayAABB.maxZ = _loc9_;
         }
         _loc10_ = param4 + 1;
         var _loc11_:int = 0;
         while(_loc11_ < this.dynamicPrimitivesNum)
         {
            _loc12_ = this.dynamicPrimitives[_loc11_];
            if((_loc12_.collisionGroup & param3) != 0)
            {
               _loc13_ = _loc12_.aabb;
               if(!(_rayAABB.maxX < _loc13_.minX || _rayAABB.minX > _loc13_.maxX || _rayAABB.maxY < _loc13_.minY || _rayAABB.minY > _loc13_.maxY || _rayAABB.maxZ < _loc13_.minZ || _rayAABB.minZ > _loc13_.maxZ))
               {
                  if(!(param5 != null && _loc12_.body != null && !param5.considerBody(_loc12_.body)))
                  {
                     _loc14_ = _loc12_.raycast(param1,param2,this.threshold,this._n);
                     if(_loc14_ > 0 && _loc14_ < _loc10_)
                     {
                        _loc10_ = _loc14_;
                        param6.primitive = _loc12_;
                        param6.normal.x = this._n.x;
                        param6.normal.y = this._n.y;
                        param6.normal.z = this._n.z;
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
      
      private function getRayBoundBoxIntersection(param1:Vector3, param2:Vector3, param3:BoundBox, param4:MinMax) : Boolean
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
                  if(!(param2.x < this.threshold && param2.x > -this.threshold))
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
                  if(!(param2.y < this.threshold && param2.y > -this.threshold))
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
                  if(!(param2.z < this.threshold && param2.z > -this.threshold))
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
      
      private function testRayAgainstNode(param1:CollisionKdNode, param2:Vector3, param3:Vector3, param4:Vector3, param5:int, param6:Number, param7:Number, param8:IRayCollisionPredicate, param9:RayHit) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc11_:CollisionKdNode = null;
         var _loc12_:Boolean = false;
         if(param1.indices != null && this.getRayNodeIntersection(param2,param4,param5,this.tree.staticChildren,param1.indices,param8,param9))
         {
            return true;
         }
         if(param1.axis == -1)
         {
            return false;
         }
         switch(param1.axis)
         {
            case 0:
               if(param4.x > -this.threshold && param4.x < this.threshold)
               {
                  _loc10_ = param7 + 1;
               }
               else
               {
                  _loc10_ = (param1.coord - param2.x) / param4.x;
               }
               _loc11_ = param3.x < param1.coord ? param1.negativeNode : param1.positiveNode;
               break;
            case 1:
               if(param4.y > -this.threshold && param4.y < this.threshold)
               {
                  _loc10_ = param7 + 1;
               }
               else
               {
                  _loc10_ = (param1.coord - param2.y) / param4.y;
               }
               _loc11_ = param3.y < param1.coord ? param1.negativeNode : param1.positiveNode;
               break;
            case 2:
               if(param4.z > -this.threshold && param4.z < this.threshold)
               {
                  _loc10_ = param7 + 1;
               }
               else
               {
                  _loc10_ = (param1.coord - param2.z) / param4.z;
               }
               _loc11_ = param3.z < param1.coord ? param1.negativeNode : param1.positiveNode;
         }
         if(_loc10_ < param6 || _loc10_ > param7)
         {
            return this.testRayAgainstNode(_loc11_,param2,param3,param4,param5,param6,param7,param8,param9);
         }
         _loc12_ = this.testRayAgainstNode(_loc11_,param2,param3,param4,param5,param6,_loc10_,param8,param9);
         if(_loc12_)
         {
            return true;
         }
         this._o.x = param2.x + _loc10_ * param4.x;
         this._o.y = param2.y + _loc10_ * param4.y;
         this._o.z = param2.z + _loc10_ * param4.z;
         return this.testRayAgainstNode(_loc11_ == param1.negativeNode ? param1.positiveNode : param1.negativeNode,param2,this._o,param4,param5,_loc10_,param7,param8,param9);
      }
      
      private function getRayNodeIntersection(param1:Vector3, param2:Vector3, param3:int, param4:Vector.<CollisionPrimitive>, param5:Vector.<int>, param6:IRayCollisionPredicate, param7:RayHit) : Boolean
      {
         var _loc11_:CollisionPrimitive = null;
         var _loc12_:Number = NaN;
         var _loc8_:int = int(param5.length);
         var _loc9_:Number = 1e+308;
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            _loc11_ = param4[param5[_loc10_]];
            if((_loc11_.collisionGroup & param3) != 0)
            {
               if(!(param6 != null && _loc11_.body != null && !param6.considerBody(_loc11_.body)))
               {
                  _loc12_ = _loc11_.raycast(param1,param2,this.threshold,this._n);
                  if(_loc12_ > 0 && _loc12_ < _loc9_)
                  {
                     _loc9_ = _loc12_;
                     param7.primitive = _loc11_;
                     param7.normal.x = this._n.x;
                     param7.normal.y = this._n.y;
                     param7.normal.z = this._n.z;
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
