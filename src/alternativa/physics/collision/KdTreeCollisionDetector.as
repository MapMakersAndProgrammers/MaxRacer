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
      
      public function addPrimitive(primitive:CollisionPrimitive, isStatic:Boolean = true) : Boolean
      {
         return true;
      }
      
      public function removePrimitive(primitive:CollisionPrimitive, isStatic:Boolean = true) : Boolean
      {
         return true;
      }
      
      public function init(collisionPrimitives:Vector.<CollisionPrimitive>) : void
      {
         this.tree.createTree(collisionPrimitives);
      }
      
      public function getAllContacts(contacts:Contact) : Contact
      {
         return contacts;
      }
      
      public function getContact(prim1:CollisionPrimitive, prim2:CollisionPrimitive, contact:Contact) : Boolean
      {
         if((prim1.collisionGroup & prim2.collisionGroup) == 0)
         {
            return false;
         }
         if(prim1.body != null && prim1.body == prim2.body)
         {
            return false;
         }
         if(!prim1.aabb.intersects(prim2.aabb,0.01))
         {
            return false;
         }
         var _loc4_:ICollider = this.colliders[prim1.type <= prim2.type ? prim1.type << 16 | prim2.type : prim2.type << 16 | prim1.type] as ICollider;
         if(_loc4_ != null && _loc4_.getContact(prim1,prim2,contact))
         {
            if(prim1.postCollisionPredicate != null && !prim1.postCollisionPredicate.considerCollision(prim2))
            {
               return false;
            }
            if(prim2.postCollisionPredicate != null && !prim2.postCollisionPredicate.considerCollision(prim1))
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public function testCollision(prim1:CollisionPrimitive, prim2:CollisionPrimitive) : Boolean
      {
         if((prim1.collisionGroup & prim2.collisionGroup) == 0)
         {
            return false;
         }
         if(prim1.body != null && prim1.body == prim2.body)
         {
            return false;
         }
         if(!prim1.aabb.intersects(prim2.aabb,0.01))
         {
            return false;
         }
         var _loc3_:ICollider = this.colliders[prim1.type <= prim2.type ? prim1.type << 16 | prim2.type : prim2.type << 16 | prim1.type] as ICollider;
         if(_loc3_ != null && _loc3_.haveCollision(prim1,prim2))
         {
            if(prim1.postCollisionPredicate != null && !prim1.postCollisionPredicate.considerCollision(prim2))
            {
               return false;
            }
            if(prim2.postCollisionPredicate != null && !prim2.postCollisionPredicate.considerCollision(prim1))
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public function raycast(origin:Vector3, dir:Vector3, collisionGroup:int, maxTime:Number, predicate:IRayCollisionPredicate, result:RayHit) : Boolean
      {
         var _loc7_:Boolean = this.raycastStatic(origin,dir,collisionGroup,maxTime,predicate,result);
         var _loc8_:Boolean = this.intersectRayWithDynamic(origin,dir,collisionGroup,maxTime,predicate,this._dynamicIntersection);
         if(!((_loc8_) || _loc7_))
         {
            return false;
         }
         if(_loc8_ && _loc7_)
         {
            if(result.t > this._dynamicIntersection.t)
            {
               result.copy(this._dynamicIntersection);
            }
            return true;
         }
         if(_loc7_)
         {
            return true;
         }
         result.copy(this._dynamicIntersection);
         return true;
      }
      
      public function raycastStatic(origin:Vector3, dir:Vector3, collisionGroup:int, maxTime:Number, predicate:IRayCollisionPredicate, result:RayHit) : Boolean
      {
         if(!this.getRayBoundBoxIntersection(origin,dir,this.tree.rootNode.boundBox,this._time))
         {
            return false;
         }
         if(this._time.max < 0 || this._time.min > maxTime)
         {
            return false;
         }
         if(this._time.min <= 0)
         {
            this._time.min = 0;
            this._o.x = origin.x;
            this._o.y = origin.y;
            this._o.z = origin.z;
         }
         else
         {
            this._o.x = origin.x + this._time.min * dir.x;
            this._o.y = origin.y + this._time.min * dir.y;
            this._o.z = origin.z + this._time.min * dir.z;
         }
         if(this._time.max > maxTime)
         {
            this._time.max = maxTime;
         }
         var _loc7_:Boolean = this.testRayAgainstNode(this.tree.rootNode,origin,this._o,dir,collisionGroup,this._time.min,this._time.max,predicate,result);
         return _loc7_ ? result.t <= maxTime : false;
      }
      
      public function testBodyPrimitiveCollision(body:Body, primitive:CollisionPrimitive) : Boolean
      {
         return false;
      }
      
      private function addCollider(type1:int, type2:int, collider:ICollider) : void
      {
         this.colliders[type1 <= type2 ? type1 << 16 | type2 : type2 << 16 | type1] = collider;
      }
      
      private function getPrimitiveNodeCollisions(node:CollisionKdNode, primitive:CollisionPrimitive, contacts:Contact) : Contact
      {
         return null;
      }
      
      private function intersectRayWithDynamic(origin:Vector3, dir:Vector3, collisionGroup:int, maxTime:Number, predicate:IRayCollisionPredicate, result:RayHit) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc12_:CollisionPrimitive = null;
         var _loc13_:BoundBox = null;
         var _loc14_:Number = NaN;
         var _loc7_:Number = origin.x + dir.x * maxTime;
         var _loc8_:Number = origin.y + dir.y * maxTime;
         var _loc9_:Number = origin.z + dir.z * maxTime;
         if(_loc7_ < origin.x)
         {
            _rayAABB.minX = _loc7_;
            _rayAABB.maxX = origin.x;
         }
         else
         {
            _rayAABB.minX = origin.x;
            _rayAABB.maxX = _loc7_;
         }
         if(_loc8_ < origin.y)
         {
            _rayAABB.minY = _loc8_;
            _rayAABB.maxY = origin.y;
         }
         else
         {
            _rayAABB.minY = origin.y;
            _rayAABB.maxY = _loc8_;
         }
         if(_loc9_ < origin.z)
         {
            _rayAABB.minZ = _loc9_;
            _rayAABB.maxZ = origin.z;
         }
         else
         {
            _rayAABB.minZ = origin.z;
            _rayAABB.maxZ = _loc9_;
         }
         _loc10_ = maxTime + 1;
         var _loc11_:int = 0;
         while(_loc11_ < this.dynamicPrimitivesNum)
         {
            _loc12_ = this.dynamicPrimitives[_loc11_];
            if((_loc12_.collisionGroup & collisionGroup) != 0)
            {
               _loc13_ = _loc12_.aabb;
               if(!(_rayAABB.maxX < _loc13_.minX || _rayAABB.minX > _loc13_.maxX || _rayAABB.maxY < _loc13_.minY || _rayAABB.minY > _loc13_.maxY || _rayAABB.maxZ < _loc13_.minZ || _rayAABB.minZ > _loc13_.maxZ))
               {
                  if(!(predicate != null && _loc12_.body != null && !predicate.considerBody(_loc12_.body)))
                  {
                     _loc14_ = _loc12_.raycast(origin,dir,this.threshold,this._n);
                     if(_loc14_ > 0 && _loc14_ < _loc10_)
                     {
                        _loc10_ = _loc14_;
                        result.primitive = _loc12_;
                        result.normal.x = this._n.x;
                        result.normal.y = this._n.y;
                        result.normal.z = this._n.z;
                     }
                  }
               }
            }
            _loc11_++;
         }
         if(_loc10_ > maxTime)
         {
            return false;
         }
         result.pos.x = origin.x + dir.x * _loc10_;
         result.pos.y = origin.y + dir.y * _loc10_;
         result.pos.z = origin.z + dir.z * _loc10_;
         result.t = _loc10_;
         return true;
      }
      
      private function getRayBoundBoxIntersection(origin:Vector3, dir:Vector3, bb:BoundBox, time:MinMax) : Boolean
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         time.min = -1;
         time.max = 1e+308;
         var _loc7_:int = 0;
         for(; _loc7_ < 3; _loc7_++)
         {
            switch(_loc7_)
            {
               case 0:
                  if(!(dir.x < this.threshold && dir.x > -this.threshold))
                  {
                     _loc5_ = (bb.minX - origin.x) / dir.x;
                     _loc6_ = (bb.maxX - origin.x) / dir.x;
                     break;
                  }
                  if(origin.x < bb.minX || origin.x > bb.maxX)
                  {
                     return false;
                  }
                  continue;
               case 1:
                  if(!(dir.y < this.threshold && dir.y > -this.threshold))
                  {
                     _loc5_ = (bb.minY - origin.y) / dir.y;
                     _loc6_ = (bb.maxY - origin.y) / dir.y;
                     break;
                  }
                  if(origin.y < bb.minY || origin.y > bb.maxY)
                  {
                     return false;
                  }
                  continue;
               case 2:
                  if(!(dir.z < this.threshold && dir.z > -this.threshold))
                  {
                     _loc5_ = (bb.minZ - origin.z) / dir.z;
                     _loc6_ = (bb.maxZ - origin.z) / dir.z;
                     break;
                  }
                  if(origin.z < bb.minZ || origin.z > bb.maxZ)
                  {
                     return false;
                  }
                  continue;
            }
            if(_loc5_ < _loc6_)
            {
               if(_loc5_ > time.min)
               {
                  time.min = _loc5_;
               }
               if(_loc6_ < time.max)
               {
                  time.max = _loc6_;
               }
            }
            else
            {
               if(_loc6_ > time.min)
               {
                  time.min = _loc6_;
               }
               if(_loc5_ < time.max)
               {
                  time.max = _loc5_;
               }
            }
            if(time.max < time.min)
            {
               return false;
            }
         }
         return true;
      }
      
      private function testRayAgainstNode(node:CollisionKdNode, origin:Vector3, localOrigin:Vector3, dir:Vector3, collisionGroup:int, t1:Number, t2:Number, predicate:IRayCollisionPredicate, result:RayHit) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc11_:CollisionKdNode = null;
         var _loc12_:Boolean = false;
         if(node.indices != null && this.getRayNodeIntersection(origin,dir,collisionGroup,this.tree.staticChildren,node.indices,predicate,result))
         {
            return true;
         }
         if(node.axis == -1)
         {
            return false;
         }
         switch(node.axis)
         {
            case 0:
               if(dir.x > -this.threshold && dir.x < this.threshold)
               {
                  _loc10_ = t2 + 1;
               }
               else
               {
                  _loc10_ = (node.coord - origin.x) / dir.x;
               }
               _loc11_ = localOrigin.x < node.coord ? node.negativeNode : node.positiveNode;
               break;
            case 1:
               if(dir.y > -this.threshold && dir.y < this.threshold)
               {
                  _loc10_ = t2 + 1;
               }
               else
               {
                  _loc10_ = (node.coord - origin.y) / dir.y;
               }
               _loc11_ = localOrigin.y < node.coord ? node.negativeNode : node.positiveNode;
               break;
            case 2:
               if(dir.z > -this.threshold && dir.z < this.threshold)
               {
                  _loc10_ = t2 + 1;
               }
               else
               {
                  _loc10_ = (node.coord - origin.z) / dir.z;
               }
               _loc11_ = localOrigin.z < node.coord ? node.negativeNode : node.positiveNode;
         }
         if(_loc10_ < t1 || _loc10_ > t2)
         {
            return this.testRayAgainstNode(_loc11_,origin,localOrigin,dir,collisionGroup,t1,t2,predicate,result);
         }
         _loc12_ = this.testRayAgainstNode(_loc11_,origin,localOrigin,dir,collisionGroup,t1,_loc10_,predicate,result);
         if(_loc12_)
         {
            return true;
         }
         this._o.x = origin.x + _loc10_ * dir.x;
         this._o.y = origin.y + _loc10_ * dir.y;
         this._o.z = origin.z + _loc10_ * dir.z;
         return this.testRayAgainstNode(_loc11_ == node.negativeNode ? node.positiveNode : node.negativeNode,origin,this._o,dir,collisionGroup,_loc10_,t2,predicate,result);
      }
      
      private function getRayNodeIntersection(origin:Vector3, dir:Vector3, collisionGroup:int, primitives:Vector.<CollisionPrimitive>, indices:Vector.<int>, predicate:IRayCollisionPredicate, intersection:RayHit) : Boolean
      {
         var _loc11_:CollisionPrimitive = null;
         var _loc12_:Number = NaN;
         var _loc8_:int = int(indices.length);
         var _loc9_:Number = 1e+308;
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            _loc11_ = primitives[indices[_loc10_]];
            if((_loc11_.collisionGroup & collisionGroup) != 0)
            {
               if(!(predicate != null && _loc11_.body != null && !predicate.considerBody(_loc11_.body)))
               {
                  _loc12_ = _loc11_.raycast(origin,dir,this.threshold,this._n);
                  if(_loc12_ > 0 && _loc12_ < _loc9_)
                  {
                     _loc9_ = _loc12_;
                     intersection.primitive = _loc11_;
                     intersection.normal.x = this._n.x;
                     intersection.normal.y = this._n.y;
                     intersection.normal.z = this._n.z;
                  }
               }
            }
            _loc10_++;
         }
         if(_loc9_ == 1e+308)
         {
            return false;
         }
         intersection.pos.x = origin.x + dir.x * _loc9_;
         intersection.pos.y = origin.y + dir.y * _loc9_;
         intersection.pos.z = origin.z + dir.z * _loc9_;
         intersection.t = _loc9_;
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
