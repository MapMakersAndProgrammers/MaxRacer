package alternativa.physics.collision.primitives
{
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionSphere extends CollisionPrimitive
   {
      
      public var r:Number = 0;
      
      public function CollisionSphere(r:Number, collisionGroup:int)
      {
         super(SPHERE,collisionGroup);
         this.r = r;
      }
      
      override public function calculateAABB() : BoundBox
      {
         aabb.maxX = transform.d + this.r;
         aabb.minX = transform.d - this.r;
         aabb.maxY = transform.h + this.r;
         aabb.minY = transform.h - this.r;
         aabb.maxZ = transform.l + this.r;
         aabb.minZ = transform.l - this.r;
         return aabb;
      }
      
      override public function raycast(origin:Vector3, vector:Vector3, threshold:Number, normal:Vector3) : Number
      {
         var _loc5_:Number = origin.x - transform.d;
         var _loc6_:Number = origin.y - transform.h;
         var _loc7_:Number = origin.z - transform.l;
         var _loc8_:Number = vector.x * _loc5_ + vector.y * _loc6_ + vector.z * _loc7_;
         if(_loc8_ > 0)
         {
            return -1;
         }
         var _loc9_:Number = vector.x * vector.x + vector.y * vector.y + vector.z * vector.z;
         var _loc10_:Number = _loc8_ * _loc8_ - _loc9_ * (_loc5_ * _loc5_ + _loc6_ * _loc6_ + _loc7_ * _loc7_ - this.r * this.r);
         if(_loc10_ < 0)
         {
            return -1;
         }
         return -(_loc8_ + Math.sqrt(_loc10_)) / _loc9_;
      }
      
      override public function copyFrom(source:CollisionPrimitive) : CollisionPrimitive
      {
         var _loc2_:CollisionSphere = source as CollisionSphere;
         if(_loc2_ == null)
         {
            return this;
         }
         super.copyFrom(_loc2_);
         this.r = _loc2_.r;
         return this;
      }
      
      override protected function createPrimitive() : CollisionPrimitive
      {
         return new CollisionSphere(this.r,collisionGroup);
      }
   }
}

