package alternativa.physics.collision.primitives
{
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionSphere extends CollisionPrimitive
   {
      
      public var r:Number = 0;
      
      public function CollisionSphere(param1:Number, param2:int)
      {
         super(§_-J4§,param2);
         this.r = param1;
      }
      
      override public function calculateAABB() : BoundBox
      {
         §_-H7§.maxX = transform.d + this.r;
         §_-H7§.minX = transform.d - this.r;
         §_-H7§.maxY = transform.h + this.r;
         §_-H7§.minY = transform.h - this.r;
         §_-H7§.maxZ = transform.l + this.r;
         §_-H7§.minZ = transform.l - this.r;
         return §_-H7§;
      }
      
      override public function raycast(param1:Vector3, param2:Vector3, param3:Number, param4:Vector3) : Number
      {
         var _loc5_:Number = param1.x - transform.d;
         var _loc6_:Number = param1.y - transform.h;
         var _loc7_:Number = param1.z - transform.l;
         var _loc8_:Number = param2.x * _loc5_ + param2.y * _loc6_ + param2.z * _loc7_;
         if(_loc8_ > 0)
         {
            return -1;
         }
         var _loc9_:Number = param2.x * param2.x + param2.y * param2.y + param2.z * param2.z;
         var _loc10_:Number = _loc8_ * _loc8_ - _loc9_ * (_loc5_ * _loc5_ + _loc6_ * _loc6_ + _loc7_ * _loc7_ - this.r * this.r);
         if(_loc10_ < 0)
         {
            return -1;
         }
         return -(_loc8_ + Math.sqrt(_loc10_)) / _loc9_;
      }
      
      override public function copyFrom(param1:CollisionPrimitive) : CollisionPrimitive
      {
         var _loc2_:CollisionSphere = param1 as CollisionSphere;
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
         return new CollisionSphere(this.r,§_-5J§);
      }
   }
}

