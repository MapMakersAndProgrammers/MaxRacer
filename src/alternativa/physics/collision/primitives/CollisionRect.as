package alternativa.physics.collision.primitives
{
   import alternativa.math.Matrix4;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionRect extends CollisionPrimitive
   {
      
      private static const EPSILON:Number = 0.005;
      
      public var hs:Vector3 = new Vector3();
      
      public var twoSided:Boolean = true;
      
      public function CollisionRect(hs:Vector3, collisionGroup:int)
      {
         super(RECT,collisionGroup);
         this.hs.copy(hs);
      }
      
      override public function calculateAABB() : BoundBox
      {
         var _loc1_:Matrix4 = null;
         _loc1_ = transform;
         var _loc2_:Number = _loc1_.a < 0 ? -_loc1_.a : _loc1_.a;
         var _loc3_:Number = _loc1_.b < 0 ? -_loc1_.b : _loc1_.b;
         var _loc4_:Number = _loc1_.c < 0 ? -_loc1_.c : _loc1_.c;
         aabb.maxX = this.hs.x * _loc2_ + this.hs.y * _loc3_ + EPSILON * _loc4_;
         aabb.minX = -aabb.maxX;
         _loc2_ = _loc1_.e < 0 ? -_loc1_.e : _loc1_.e;
         _loc3_ = _loc1_.f < 0 ? -_loc1_.f : _loc1_.f;
         _loc4_ = _loc1_.g < 0 ? -_loc1_.g : _loc1_.g;
         aabb.maxY = this.hs.x * _loc2_ + this.hs.y * _loc3_ + EPSILON * _loc4_;
         aabb.minY = -aabb.maxY;
         _loc2_ = _loc1_.i < 0 ? -_loc1_.i : _loc1_.i;
         _loc3_ = _loc1_.j < 0 ? -_loc1_.j : _loc1_.j;
         _loc4_ = _loc1_.k < 0 ? -_loc1_.k : _loc1_.k;
         aabb.maxZ = this.hs.x * _loc2_ + this.hs.y * _loc3_ + EPSILON * _loc4_;
         aabb.minZ = -aabb.maxZ;
         aabb.minX += _loc1_.d;
         aabb.maxX += _loc1_.d;
         aabb.minY += _loc1_.h;
         aabb.maxY += _loc1_.h;
         aabb.minZ += _loc1_.l;
         aabb.maxZ += _loc1_.l;
         return aabb;
      }
      
      override public function copyFrom(source:CollisionPrimitive) : CollisionPrimitive
      {
         var _loc2_:CollisionRect = source as CollisionRect;
         if(_loc2_ == null)
         {
            return this;
         }
         super.copyFrom(_loc2_);
         this.hs.copy(_loc2_.hs);
         return this;
      }
      
      override public function toString() : String
      {
         return "[CollisionRect hs=" + this.hs + "]";
      }
      
      override protected function createPrimitive() : CollisionPrimitive
      {
         return new CollisionRect(this.hs,collisionGroup);
      }
      
      override public function raycast(origin:Vector3, vector:Vector3, threshold:Number, normal:Vector3) : Number
      {
         var _loc11_:Number = NaN;
         var _loc5_:Number = origin.x - transform.d;
         var _loc6_:Number = origin.y - transform.h;
         var _loc7_:Number = origin.z - transform.l;
         var _loc8_:Number = transform.a * _loc5_ + transform.e * _loc6_ + transform.i * _loc7_;
         var _loc9_:Number = transform.b * _loc5_ + transform.f * _loc6_ + transform.j * _loc7_;
         var _loc10_:Number = transform.c * _loc5_ + transform.g * _loc6_ + transform.k * _loc7_;
         _loc5_ = transform.a * vector.x + transform.e * vector.y + transform.i * vector.z;
         _loc6_ = transform.b * vector.x + transform.f * vector.y + transform.j * vector.z;
         _loc7_ = transform.c * vector.x + transform.g * vector.y + transform.k * vector.z;
         if(_loc7_ > -threshold && _loc7_ < threshold)
         {
            return -1;
         }
         _loc11_ = -_loc10_ / _loc7_;
         if(_loc11_ < 0)
         {
            return -1;
         }
         _loc8_ += _loc5_ * _loc11_;
         _loc9_ += _loc6_ * _loc11_;
         _loc10_ = 0;
         if(_loc8_ < -this.hs.x - threshold || _loc8_ > this.hs.x + threshold || _loc9_ < -this.hs.y - threshold || _loc9_ > this.hs.y + threshold)
         {
            return -1;
         }
         normal.x = transform.c;
         normal.y = transform.g;
         normal.z = transform.k;
         return _loc11_;
      }
   }
}

