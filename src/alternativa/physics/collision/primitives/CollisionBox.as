package alternativa.physics.collision.primitives
{
   import alternativa.math.Matrix4;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionBox extends CollisionPrimitive
   {
      
      public var hs:Vector3 = new Vector3();
      
      public var excludedFaces:int;
      
      public function CollisionBox(hs:Vector3, collisionGroup:int)
      {
         super(BOX,collisionGroup);
         this.hs.copy(hs);
      }
      
      override public function calculateAABB() : BoundBox
      {
         var _loc1_:Matrix4 = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc1_ = transform;
         _loc2_ = _loc1_.a < 0 ? -_loc1_.a : _loc1_.a;
         _loc3_ = _loc1_.b < 0 ? -_loc1_.b : _loc1_.b;
         _loc4_ = _loc1_.c < 0 ? -_loc1_.c : _loc1_.c;
         aabb.maxX = this.hs.x * _loc2_ + this.hs.y * _loc3_ + this.hs.z * _loc4_;
         aabb.minX = -aabb.maxX;
         _loc2_ = _loc1_.e < 0 ? -_loc1_.e : _loc1_.e;
         _loc3_ = _loc1_.f < 0 ? -_loc1_.f : _loc1_.f;
         _loc4_ = _loc1_.g < 0 ? -_loc1_.g : _loc1_.g;
         aabb.maxY = this.hs.x * _loc2_ + this.hs.y * _loc3_ + this.hs.z * _loc4_;
         aabb.minY = -aabb.maxY;
         _loc2_ = _loc1_.i < 0 ? -_loc1_.i : _loc1_.i;
         _loc3_ = _loc1_.j < 0 ? -_loc1_.j : _loc1_.j;
         _loc4_ = _loc1_.k < 0 ? -_loc1_.k : _loc1_.k;
         aabb.maxZ = this.hs.x * _loc2_ + this.hs.y * _loc3_ + this.hs.z * _loc4_;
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
         var _loc2_:CollisionBox = source as CollisionBox;
         if(_loc2_ == null)
         {
            return this;
         }
         super.copyFrom(_loc2_);
         this.hs.copy(_loc2_.hs);
         return this;
      }
      
      override protected function createPrimitive() : CollisionPrimitive
      {
         return new CollisionBox(this.hs,collisionGroup);
      }
      
      override public function raycast(origin:Vector3, vector:Vector3, epsilon:Number, normal:Vector3) : Number
      {
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc5_:Number = -1;
         var _loc6_:Number = 1e+308;
         _loc9_ = origin.x - transform.d;
         var _loc10_:Number = origin.y - transform.h;
         var _loc11_:Number = origin.z - transform.l;
         var _loc12_:Number = transform.a * _loc9_ + transform.e * _loc10_ + transform.i * _loc11_;
         var _loc13_:Number = transform.b * _loc9_ + transform.f * _loc10_ + transform.j * _loc11_;
         var _loc14_:Number = transform.c * _loc9_ + transform.g * _loc10_ + transform.k * _loc11_;
         _loc9_ = transform.a * vector.x + transform.e * vector.y + transform.i * vector.z;
         _loc10_ = transform.b * vector.x + transform.f * vector.y + transform.j * vector.z;
         _loc11_ = transform.c * vector.x + transform.g * vector.y + transform.k * vector.z;
         if(_loc9_ < epsilon && _loc9_ > -epsilon)
         {
            if(_loc12_ < -this.hs.x || _loc12_ > this.hs.x)
            {
               return -1;
            }
         }
         else
         {
            _loc7_ = (-this.hs.x - _loc12_) / _loc9_;
            _loc8_ = (this.hs.x - _loc12_) / _loc9_;
            if(_loc7_ < _loc8_)
            {
               if(_loc7_ > _loc5_)
               {
                  _loc5_ = _loc7_;
                  normal.x = -1;
                  normal.y = normal.z = 0;
               }
               if(_loc8_ < _loc6_)
               {
                  _loc6_ = _loc8_;
               }
            }
            else
            {
               if(_loc8_ > _loc5_)
               {
                  _loc5_ = _loc8_;
                  normal.x = 1;
                  normal.y = normal.z = 0;
               }
               if(_loc7_ < _loc6_)
               {
                  _loc6_ = _loc7_;
               }
            }
            if(_loc6_ < _loc5_)
            {
               return -1;
            }
         }
         if(_loc10_ < epsilon && _loc10_ > -epsilon)
         {
            if(_loc13_ < -this.hs.y || _loc13_ > this.hs.y)
            {
               return -1;
            }
         }
         else
         {
            _loc7_ = (-this.hs.y - _loc13_) / _loc10_;
            _loc8_ = (this.hs.y - _loc13_) / _loc10_;
            if(_loc7_ < _loc8_)
            {
               if(_loc7_ > _loc5_)
               {
                  _loc5_ = _loc7_;
                  normal.y = -1;
                  normal.x = normal.z = 0;
               }
               if(_loc8_ < _loc6_)
               {
                  _loc6_ = _loc8_;
               }
            }
            else
            {
               if(_loc8_ > _loc5_)
               {
                  _loc5_ = _loc8_;
                  normal.y = 1;
                  normal.x = normal.z = 0;
               }
               if(_loc7_ < _loc6_)
               {
                  _loc6_ = _loc7_;
               }
            }
            if(_loc6_ < _loc5_)
            {
               return -1;
            }
         }
         if(_loc11_ < epsilon && _loc11_ > -epsilon)
         {
            if(_loc14_ < -this.hs.z || _loc14_ > this.hs.z)
            {
               return -1;
            }
         }
         else
         {
            _loc7_ = (-this.hs.z - _loc14_) / _loc11_;
            _loc8_ = (this.hs.z - _loc14_) / _loc11_;
            if(_loc7_ < _loc8_)
            {
               if(_loc7_ > _loc5_)
               {
                  _loc5_ = _loc7_;
                  normal.z = -1;
                  normal.x = normal.y = 0;
               }
               if(_loc8_ < _loc6_)
               {
                  _loc6_ = _loc8_;
               }
            }
            else
            {
               if(_loc8_ > _loc5_)
               {
                  _loc5_ = _loc8_;
                  normal.z = 1;
                  normal.x = normal.y = 0;
               }
               if(_loc7_ < _loc6_)
               {
                  _loc6_ = _loc7_;
               }
            }
            if(_loc6_ < _loc5_)
            {
               return -1;
            }
         }
         _loc9_ = normal.x;
         _loc10_ = normal.y;
         _loc11_ = normal.z;
         normal.x = transform.a * _loc9_ + transform.b * _loc10_ + transform.c * _loc11_;
         normal.y = transform.e * _loc9_ + transform.f * _loc10_ + transform.g * _loc11_;
         normal.z = transform.i * _loc9_ + transform.j * _loc10_ + transform.k * _loc11_;
         return _loc5_;
      }
      
      override public function toString() : String
      {
         return "[CollisionBox hs=" + this.hs + "]";
      }
   }
}

