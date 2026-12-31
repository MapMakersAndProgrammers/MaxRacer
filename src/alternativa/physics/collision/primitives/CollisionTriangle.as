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
      
      public function CollisionTriangle(v0:Vector3, v1:Vector3, v2:Vector3, collisionGroup:int)
      {
         super(TRIANGLE,collisionGroup);
         this.initVertices(v0,v1,v2);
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
      
      override public function raycast(origin:Vector3, vector:Vector3, epsilon:Number, normal:Vector3) : Number
      {
         var _loc10_:Number = NaN;
         var _loc5_:Number = vector.x * transform.c + vector.y * transform.g + vector.z * transform.k;
         if(_loc5_ < epsilon && _loc5_ > -epsilon)
         {
            return -1;
         }
         var _loc6_:Number = origin.x - transform.d;
         var _loc7_:Number = origin.y - transform.h;
         var _loc8_:Number = origin.z - transform.l;
         var _loc9_:Number = _loc6_ * transform.c + _loc7_ * transform.g + _loc8_ * transform.k;
         _loc10_ = -_loc9_ / _loc5_;
         if(_loc10_ < 0)
         {
            return -1;
         }
         var _loc11_:Number = _loc6_ * transform.a + _loc7_ * transform.e + _loc8_ * transform.i;
         var _loc12_:Number = _loc6_ * transform.b + _loc7_ * transform.f + _loc8_ * transform.j;
         _loc6_ = _loc11_ + _loc10_ * (vector.x * transform.a + vector.y * transform.e + vector.z * transform.i);
         _loc7_ = _loc12_ + _loc10_ * (vector.x * transform.b + vector.y * transform.f + vector.z * transform.j);
         _loc8_ = _loc9_ + _loc10_ * _loc5_;
         if(this.e0.x * (_loc7_ - this.v0.y) - this.e0.y * (_loc6_ - this.v0.x) < 0 || this.e1.x * (_loc7_ - this.v1.y) - this.e1.y * (_loc6_ - this.v1.x) < 0 || this.e2.x * (_loc7_ - this.v2.y) - this.e2.y * (_loc6_ - this.v2.x) < 0)
         {
            return -1;
         }
         normal.x = transform.c;
         normal.y = transform.g;
         normal.z = transform.k;
         return _loc10_;
      }
      
      override public function copyFrom(source:CollisionPrimitive) : CollisionPrimitive
      {
         super.copyFrom(source);
         var _loc2_:CollisionTriangle = source as CollisionTriangle;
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
      
      private function initVertices(v0:Vector3, v1:Vector3, v2:Vector3) : void
      {
         this.v0.copy(v0);
         this.v1.copy(v1);
         this.v2.copy(v2);
         this.e0.diff(v1,v0);
         this.e0.normalize();
         this.e1.diff(v2,v1);
         this.e1.normalize();
         this.e2.diff(v0,v2);
         this.e2.normalize();
      }
   }
}

