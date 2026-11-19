package alternativa.physics.collision.primitives
{
   import alternativa.math.Matrix4;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionBox extends CollisionPrimitive
   {
      
      public var §_-3D§:Vector3 = new Vector3();
      
      public var §_-N-§:int;
      
      public function CollisionBox(param1:Vector3, param2:int)
      {
         super(§_-9U§,param2);
         this.§_-3D§.copy(param1);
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
         §_-H7§.maxX = this.§_-3D§.x * _loc2_ + this.§_-3D§.y * _loc3_ + this.§_-3D§.z * _loc4_;
         §_-H7§.minX = -§_-H7§.maxX;
         _loc2_ = _loc1_.e < 0 ? -_loc1_.e : _loc1_.e;
         _loc3_ = _loc1_.f < 0 ? -_loc1_.f : _loc1_.f;
         _loc4_ = _loc1_.g < 0 ? -_loc1_.g : _loc1_.g;
         §_-H7§.maxY = this.§_-3D§.x * _loc2_ + this.§_-3D§.y * _loc3_ + this.§_-3D§.z * _loc4_;
         §_-H7§.minY = -§_-H7§.maxY;
         _loc2_ = _loc1_.i < 0 ? -_loc1_.i : _loc1_.i;
         _loc3_ = _loc1_.j < 0 ? -_loc1_.j : _loc1_.j;
         _loc4_ = _loc1_.k < 0 ? -_loc1_.k : _loc1_.k;
         §_-H7§.maxZ = this.§_-3D§.x * _loc2_ + this.§_-3D§.y * _loc3_ + this.§_-3D§.z * _loc4_;
         §_-H7§.minZ = -§_-H7§.maxZ;
         §_-H7§.minX += _loc1_.d;
         §_-H7§.maxX += _loc1_.d;
         §_-H7§.minY += _loc1_.h;
         §_-H7§.maxY += _loc1_.h;
         §_-H7§.minZ += _loc1_.l;
         §_-H7§.maxZ += _loc1_.l;
         return §_-H7§;
      }
      
      override public function copyFrom(param1:CollisionPrimitive) : CollisionPrimitive
      {
         var _loc2_:CollisionBox = param1 as CollisionBox;
         if(_loc2_ == null)
         {
            return this;
         }
         super.copyFrom(_loc2_);
         this.§_-3D§.copy(_loc2_.§_-3D§);
         return this;
      }
      
      override protected function createPrimitive() : CollisionPrimitive
      {
         return new CollisionBox(this.§_-3D§,§_-5J§);
      }
      
      override public function raycast(param1:Vector3, param2:Vector3, param3:Number, param4:Vector3) : Number
      {
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc5_:Number = -1;
         var _loc6_:Number = 1e+308;
         _loc9_ = param1.x - transform.d;
         var _loc10_:Number = param1.y - transform.h;
         var _loc11_:Number = param1.z - transform.l;
         var _loc12_:Number = transform.a * _loc9_ + transform.e * _loc10_ + transform.i * _loc11_;
         var _loc13_:Number = transform.b * _loc9_ + transform.f * _loc10_ + transform.j * _loc11_;
         var _loc14_:Number = transform.c * _loc9_ + transform.g * _loc10_ + transform.k * _loc11_;
         _loc9_ = transform.a * param2.x + transform.e * param2.y + transform.i * param2.z;
         _loc10_ = transform.b * param2.x + transform.f * param2.y + transform.j * param2.z;
         _loc11_ = transform.c * param2.x + transform.g * param2.y + transform.k * param2.z;
         if(_loc9_ < param3 && _loc9_ > -param3)
         {
            if(_loc12_ < -this.§_-3D§.x || _loc12_ > this.§_-3D§.x)
            {
               return -1;
            }
         }
         else
         {
            _loc7_ = (-this.§_-3D§.x - _loc12_) / _loc9_;
            _loc8_ = (this.§_-3D§.x - _loc12_) / _loc9_;
            if(_loc7_ < _loc8_)
            {
               if(_loc7_ > _loc5_)
               {
                  _loc5_ = _loc7_;
                  param4.x = -1;
                  param4.y = param4.z = 0;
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
                  param4.x = 1;
                  param4.y = param4.z = 0;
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
         if(_loc10_ < param3 && _loc10_ > -param3)
         {
            if(_loc13_ < -this.§_-3D§.y || _loc13_ > this.§_-3D§.y)
            {
               return -1;
            }
         }
         else
         {
            _loc7_ = (-this.§_-3D§.y - _loc13_) / _loc10_;
            _loc8_ = (this.§_-3D§.y - _loc13_) / _loc10_;
            if(_loc7_ < _loc8_)
            {
               if(_loc7_ > _loc5_)
               {
                  _loc5_ = _loc7_;
                  param4.y = -1;
                  param4.x = param4.z = 0;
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
                  param4.y = 1;
                  param4.x = param4.z = 0;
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
         if(_loc11_ < param3 && _loc11_ > -param3)
         {
            if(_loc14_ < -this.§_-3D§.z || _loc14_ > this.§_-3D§.z)
            {
               return -1;
            }
         }
         else
         {
            _loc7_ = (-this.§_-3D§.z - _loc14_) / _loc11_;
            _loc8_ = (this.§_-3D§.z - _loc14_) / _loc11_;
            if(_loc7_ < _loc8_)
            {
               if(_loc7_ > _loc5_)
               {
                  _loc5_ = _loc7_;
                  param4.z = -1;
                  param4.x = param4.y = 0;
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
                  param4.z = 1;
                  param4.x = param4.y = 0;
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
         _loc9_ = param4.x;
         _loc10_ = param4.y;
         _loc11_ = param4.z;
         param4.x = transform.a * _loc9_ + transform.b * _loc10_ + transform.c * _loc11_;
         param4.y = transform.e * _loc9_ + transform.f * _loc10_ + transform.g * _loc11_;
         param4.z = transform.i * _loc9_ + transform.j * _loc10_ + transform.k * _loc11_;
         return _loc5_;
      }
      
      override public function toString() : String
      {
         return "[CollisionBox hs=" + this.§_-3D§ + "]";
      }
   }
}

