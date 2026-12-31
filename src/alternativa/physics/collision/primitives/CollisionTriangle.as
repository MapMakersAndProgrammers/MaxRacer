package alternativa.physics.collision.primitives
{
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionTriangle extends CollisionPrimitive
   {
      
      public var v0:Vector3 = new Vector3();
      
      public var v1:Vector3 = new Vector3();
      
      public var v2:Vector3 = new Vector3();
      
      public var e0:Vector3 = new Vector3();
      
      public var e1:Vector3 = new Vector3();
      
      public var e2:Vector3 = new Vector3();
      
      public function CollisionTriangle(param1:Vector3, param2:Vector3, param3:Vector3, param4:int)
      {
         super(TRIANGLE,param4);
         this.initVertices(param1,param2,param3);
      }
      
      override public function calculateAABB() : BoundBox
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc7_:int = 0;
         var _loc4_:Number = 0.005 * transform.c;
         var _loc5_:Number = 0.005 * transform.g;
         var _loc6_:Number = 0.005 * transform.k;
         _loc2_ = this.v0.x * transform.a + this.v0.y * transform.b;
         aabb.minX = aabb.maxX = _loc2_ + _loc4_;
         _loc3_ = _loc2_ - _loc4_;
         if(_loc3_ > aabb.maxX)
         {
            aabb.maxX = _loc3_;
         }
         else if(_loc3_ < aabb.minX)
         {
            aabb.minX = _loc3_;
         }
         _loc2_ = this.v0.x * transform.e + this.v0.y * transform.f;
         aabb.minY = aabb.maxY = _loc2_ + _loc5_;
         _loc3_ = _loc2_ - _loc5_;
         if(_loc3_ > aabb.maxY)
         {
            aabb.maxY = _loc3_;
         }
         else if(_loc3_ < aabb.minY)
         {
            aabb.minY = _loc3_;
         }
         _loc2_ = this.v0.x * transform.i + this.v0.y * transform.j;
         aabb.minZ = aabb.maxZ = _loc2_ + _loc6_;
         _loc3_ = _loc2_ - _loc6_;
         if(_loc3_ > aabb.maxZ)
         {
            aabb.maxZ = _loc3_;
         }
         else if(_loc3_ < aabb.minZ)
         {
            aabb.minZ = _loc3_;
         }
         _loc2_ = this.v1.x * transform.a + this.v1.y * transform.b;
         _loc3_ = _loc2_ + _loc4_;
         if(_loc3_ > aabb.maxX)
         {
            aabb.maxX = _loc3_;
         }
         else if(_loc3_ < aabb.minX)
         {
            aabb.minX = _loc3_;
         }
         _loc3_ = _loc2_ - _loc4_;
         if(_loc3_ > aabb.maxX)
         {
            aabb.maxX = _loc3_;
         }
         else if(_loc3_ < aabb.minX)
         {
            aabb.minX = _loc3_;
         }
         _loc2_ = this.v1.x * transform.e + this.v1.y * transform.f;
         _loc3_ = _loc2_ + _loc5_;
         if(_loc3_ > aabb.maxY)
         {
            aabb.maxY = _loc3_;
         }
         else if(_loc3_ < aabb.minY)
         {
            aabb.minY = _loc3_;
         }
         _loc3_ = _loc2_ - _loc5_;
         if(_loc3_ > aabb.maxY)
         {
            aabb.maxY = _loc3_;
         }
         else if(_loc3_ < aabb.minY)
         {
            aabb.minY = _loc3_;
         }
         _loc2_ = this.v1.x * transform.i + this.v1.y * transform.j;
         _loc3_ = _loc2_ + _loc6_;
         if(_loc3_ > aabb.maxZ)
         {
            aabb.maxZ = _loc3_;
         }
         else if(_loc3_ < aabb.minZ)
         {
            aabb.minZ = _loc3_;
         }
         _loc3_ = _loc2_ - _loc6_;
         if(_loc3_ > aabb.maxZ)
         {
            aabb.maxZ = _loc3_;
         }
         else if(_loc3_ < aabb.minZ)
         {
            aabb.minZ = _loc3_;
         }
         _loc2_ = this.v2.x * transform.a + this.v2.y * transform.b;
         _loc3_ = _loc2_ + _loc4_;
         if(_loc3_ > aabb.maxX)
         {
            aabb.maxX = _loc3_;
         }
         else if(_loc3_ < aabb.minX)
         {
            aabb.minX = _loc3_;
         }
         _loc3_ = _loc2_ - _loc4_;
         if(_loc3_ > aabb.maxX)
         {
            aabb.maxX = _loc3_;
         }
         else if(_loc3_ < aabb.minX)
         {
            aabb.minX = _loc3_;
         }
         _loc2_ = this.v2.x * transform.e + this.v2.y * transform.f;
         _loc3_ = _loc2_ + _loc5_;
         if(_loc3_ > aabb.maxY)
         {
            aabb.maxY = _loc3_;
         }
         else if(_loc3_ < aabb.minY)
         {
            aabb.minY = _loc3_;
         }
         _loc3_ = _loc2_ - _loc5_;
         if(_loc3_ > aabb.maxY)
         {
            aabb.maxY = _loc3_;
         }
         else if(_loc3_ < aabb.minY)
         {
            aabb.minY = _loc3_;
         }
         _loc2_ = this.v2.x * transform.i + this.v2.y * transform.j;
         _loc3_ = _loc2_ + _loc6_;
         if(_loc3_ > aabb.maxZ)
         {
            aabb.maxZ = _loc3_;
         }
         else if(_loc3_ < aabb.minZ)
         {
            aabb.minZ = _loc3_;
         }
         _loc3_ = _loc2_ - _loc6_;
         if(_loc3_ > aabb.maxZ)
         {
            aabb.maxZ = _loc3_;
         }
         else if(_loc3_ < aabb.minZ)
         {
            aabb.minZ = _loc3_;
         }
         aabb.minX += transform.d;
         aabb.maxX += transform.d;
         aabb.minY += transform.h;
         aabb.maxY += transform.h;
         aabb.minZ += transform.l;
         aabb.maxZ += transform.l;
         if(isNaN(aabb.minX) || isNaN(aabb.minY) || isNaN(aabb.minZ) || isNaN(aabb.maxX) || isNaN(aabb.maxY) || isNaN(aabb.maxZ))
         {
            _loc7_ = 1;
            trace(aabb);
         }
         return aabb;
      }
      
      override public function raycast(param1:Vector3, param2:Vector3, param3:Number, param4:Vector3) : Number
      {
         var _loc10_:Number = NaN;
         var _loc5_:Number = param2.x * transform.c + param2.y * transform.g + param2.z * transform.k;
         if(_loc5_ < param3 && _loc5_ > -param3)
         {
            return -1;
         }
         var _loc6_:Number = param1.x - transform.d;
         var _loc7_:Number = param1.y - transform.h;
         var _loc8_:Number = param1.z - transform.l;
         var _loc9_:Number = _loc6_ * transform.c + _loc7_ * transform.g + _loc8_ * transform.k;
         _loc10_ = -_loc9_ / _loc5_;
         if(_loc10_ < 0)
         {
            return -1;
         }
         var _loc11_:Number = _loc6_ * transform.a + _loc7_ * transform.e + _loc8_ * transform.i;
         var _loc12_:Number = _loc6_ * transform.b + _loc7_ * transform.f + _loc8_ * transform.j;
         _loc6_ = _loc11_ + _loc10_ * (param2.x * transform.a + param2.y * transform.e + param2.z * transform.i);
         _loc7_ = _loc12_ + _loc10_ * (param2.x * transform.b + param2.y * transform.f + param2.z * transform.j);
         _loc8_ = _loc9_ + _loc10_ * _loc5_;
         if(this.e0.x * (_loc7_ - this.v0.y) - this.e0.y * (_loc6_ - this.v0.x) < 0 || this.e1.x * (_loc7_ - this.v1.y) - this.e1.y * (_loc6_ - this.v1.x) < 0 || this.e2.x * (_loc7_ - this.v2.y) - this.e2.y * (_loc6_ - this.v2.x) < 0)
         {
            return -1;
         }
         param4.x = transform.c;
         param4.y = transform.g;
         param4.z = transform.k;
         return _loc10_;
      }
      
      override public function copyFrom(param1:CollisionPrimitive) : CollisionPrimitive
      {
         super.copyFrom(param1);
         var _loc2_:CollisionTriangle = param1 as CollisionTriangle;
         if(_loc2_ != null)
         {
            this.v0.copy(_loc2_.v0);
            this.v1.copy(_loc2_.v1);
            this.v2.copy(_loc2_.v2);
            this.e0.copy(_loc2_.e0);
            this.e1.copy(_loc2_.e1);
            this.e2.copy(_loc2_.e2);
         }
         return this;
      }
      
      override public function toString() : String
      {
         return "[CollisionTriangle v0=" + this.v0 + ", v1=" + this.v1 + ", v2=" + this.v2 + "]";
      }
      
      override protected function createPrimitive() : CollisionPrimitive
      {
         return new CollisionTriangle(this.v0,this.v1,this.v2,collisionGroup);
      }
      
      private function initVertices(param1:Vector3, param2:Vector3, param3:Vector3) : void
      {
         this.v0.copy(param1);
         this.v1.copy(param2);
         this.v2.copy(param3);
         this.e0.diff(param2,param1);
         this.e0.normalize();
         this.e1.diff(param3,param2);
         this.e1.normalize();
         this.e2.diff(param1,param3);
         this.e2.normalize();
      }
   }
}

