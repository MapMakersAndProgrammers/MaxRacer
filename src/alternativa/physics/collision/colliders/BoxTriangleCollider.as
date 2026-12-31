package alternativa.physics.collision.colliders
{
   import alternativa.physics.collision.primitives.CollisionBox;
   import alternativa.physics.collision.primitives.CollisionTriangle;
   import alternativa.physics.Contact;
   import alternativa.physics.ContactPoint;
   import alternativa.math.Matrix4;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class BoxTriangleCollider extends BoxCollider
   {
      
      public var §_-CV§:Number = 0.001;
      
      private var §_-HA§:int;
      
      private var §_-II§:Number;
      
      private var §_-Li§:Vector3 = new Vector3();
      
      private var §finally§:Vector3 = new Vector3();
      
      private var §_-12§:Vector3 = new Vector3();
      
      private var axis10:Vector3 = new Vector3();
      
      private var axis11:Vector3 = new Vector3();
      
      private var axis12:Vector3 = new Vector3();
      
      private var axis20:Vector3 = new Vector3();
      
      private var axis21:Vector3 = new Vector3();
      
      private var axis22:Vector3 = new Vector3();
      
      private var point1:Vector3 = new Vector3();
      
      private var point2:Vector3 = new Vector3();
      
      private var §_-i§:Vector3 = new Vector3();
      
      private var points1:Vector.<Vector3> = new Vector.<Vector3>(8,true);
      
      private var points2:Vector.<Vector3> = new Vector.<Vector3>(8,true);
      
      public function BoxTriangleCollider()
      {
         super();
         var _loc1_:int = 0;
         while(_loc1_ < 8)
         {
            this.points1[_loc1_] = new Vector3();
            this.points2[_loc1_] = new Vector3();
            _loc1_++;
         }
      }
      
      override public function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:Contact) : Boolean
      {
         var _loc5_:CollisionBox = null;
         if(!this.haveCollision(param1,param2))
         {
            return false;
         }
         var _loc4_:CollisionTriangle = param1 as CollisionTriangle;
         if(_loc4_ == null)
         {
            _loc5_ = CollisionBox(param1);
            _loc4_ = CollisionTriangle(param2);
         }
         else
         {
            _loc5_ = CollisionBox(param2);
         }
         if(this.§_-HA§ < 4)
         {
            if(!this.§_-4k§(_loc5_,_loc4_,this.§_-Li§,this.§_-HA§,param3))
            {
               return false;
            }
         }
         else
         {
            this.§_-HA§ -= 4;
            if(!this.§_-NB§(_loc5_,_loc4_,this.§_-Li§,this.§_-HA§ % 3,int(this.§_-HA§ / 3),param3))
            {
               return false;
            }
         }
         param3.body1 = _loc5_.body;
         param3.body2 = _loc4_.body;
         if(_loc4_.transform.k > 0.99999)
         {
            param3.normal.x = 0;
            param3.normal.y = 0;
            param3.normal.z = 1;
         }
         return true;
      }
      
      override public function haveCollision(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean
      {
         var _loc3_:CollisionTriangle = null;
         var _loc4_:CollisionBox = null;
         var _loc6_:Matrix4 = null;
         var _loc7_:Vector3 = null;
         _loc3_ = param1 as CollisionTriangle;
         if(_loc3_ == null)
         {
            _loc4_ = CollisionBox(param1);
            _loc3_ = CollisionTriangle(param2);
         }
         else
         {
            _loc4_ = CollisionBox(param2);
         }
         var _loc5_:Matrix4 = _loc4_.transform;
         _loc6_ = _loc3_.transform;
         this.§_-Li§.x = _loc5_.d - _loc6_.d;
         this.§_-Li§.y = _loc5_.h - _loc6_.h;
         this.§_-Li§.z = _loc5_.l - _loc6_.l;
         this.§_-II§ = 1e+308;
         this.§finally§.x = _loc6_.c;
         this.§finally§.y = _loc6_.g;
         this.§finally§.z = _loc6_.k;
         if(!this.§_-7j§(_loc4_,_loc3_,this.§finally§,0,this.§_-Li§))
         {
            return false;
         }
         this.axis10.x = _loc5_.a;
         this.axis10.y = _loc5_.e;
         this.axis10.z = _loc5_.i;
         if(!this.§_-7j§(_loc4_,_loc3_,this.axis10,1,this.§_-Li§))
         {
            return false;
         }
         this.axis11.x = _loc5_.b;
         this.axis11.y = _loc5_.f;
         this.axis11.z = _loc5_.j;
         if(!this.§_-7j§(_loc4_,_loc3_,this.axis11,2,this.§_-Li§))
         {
            return false;
         }
         this.axis12.x = _loc5_.c;
         this.axis12.y = _loc5_.g;
         this.axis12.z = _loc5_.k;
         if(!this.§_-7j§(_loc4_,_loc3_,this.axis12,3,this.§_-Li§))
         {
            return false;
         }
         _loc7_ = _loc3_.e0;
         this.axis20.x = _loc6_.a * _loc7_.x + _loc6_.b * _loc7_.y + _loc6_.c * _loc7_.z;
         this.axis20.y = _loc6_.e * _loc7_.x + _loc6_.f * _loc7_.y + _loc6_.g * _loc7_.z;
         this.axis20.z = _loc6_.i * _loc7_.x + _loc6_.j * _loc7_.y + _loc6_.k * _loc7_.z;
         if(!this.§_-4M§(_loc4_,_loc3_,this.axis10,this.axis20,4,this.§_-Li§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc4_,_loc3_,this.axis11,this.axis20,5,this.§_-Li§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc4_,_loc3_,this.axis12,this.axis20,6,this.§_-Li§))
         {
            return false;
         }
         _loc7_ = _loc3_.e1;
         this.axis21.x = _loc6_.a * _loc7_.x + _loc6_.b * _loc7_.y + _loc6_.c * _loc7_.z;
         this.axis21.y = _loc6_.e * _loc7_.x + _loc6_.f * _loc7_.y + _loc6_.g * _loc7_.z;
         this.axis21.z = _loc6_.i * _loc7_.x + _loc6_.j * _loc7_.y + _loc6_.k * _loc7_.z;
         if(!this.§_-4M§(_loc4_,_loc3_,this.axis10,this.axis21,7,this.§_-Li§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc4_,_loc3_,this.axis11,this.axis21,8,this.§_-Li§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc4_,_loc3_,this.axis12,this.axis21,9,this.§_-Li§))
         {
            return false;
         }
         _loc7_ = _loc3_.e2;
         this.axis22.x = _loc6_.a * _loc7_.x + _loc6_.b * _loc7_.y + _loc6_.c * _loc7_.z;
         this.axis22.y = _loc6_.e * _loc7_.x + _loc6_.f * _loc7_.y + _loc6_.g * _loc7_.z;
         this.axis22.z = _loc6_.i * _loc7_.x + _loc6_.j * _loc7_.y + _loc6_.k * _loc7_.z;
         if(!this.§_-4M§(_loc4_,_loc3_,this.axis10,this.axis22,10,this.§_-Li§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc4_,_loc3_,this.axis11,this.axis22,11,this.§_-Li§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc4_,_loc3_,this.axis12,this.axis22,12,this.§_-Li§))
         {
            return false;
         }
         return true;
      }
      
      private function §_-7j§(param1:CollisionBox, param2:CollisionTriangle, param3:Vector3, param4:int, param5:Vector3) : Boolean
      {
         var _loc6_:Number = this.§_-NR§(param1,param2,param3,param5);
         if(_loc6_ < -this.§_-CV§)
         {
            return false;
         }
         if(_loc6_ + this.§_-CV§ < this.§_-II§)
         {
            this.§_-II§ = _loc6_;
            this.§_-HA§ = param4;
         }
         return true;
      }
      
      private function §_-4M§(param1:CollisionBox, param2:CollisionTriangle, param3:Vector3, param4:Vector3, param5:int, param6:Vector3) : Boolean
      {
         this.§finally§.x = param3.y * param4.z - param3.z * param4.y;
         this.§finally§.y = param3.z * param4.x - param3.x * param4.z;
         this.§finally§.z = param3.x * param4.y - param3.y * param4.x;
         var _loc7_:Number = this.§finally§.x * this.§finally§.x + this.§finally§.y * this.§finally§.y + this.§finally§.z * this.§finally§.z;
         if(_loc7_ < 0.0001)
         {
            return true;
         }
         var _loc8_:Number = 1 / Math.sqrt(_loc7_);
         this.§finally§.x *= _loc8_;
         this.§finally§.y *= _loc8_;
         this.§finally§.z *= _loc8_;
         var _loc9_:Number = this.§_-NR§(param1,param2,this.§finally§,param6);
         if(_loc9_ < -this.§_-CV§)
         {
            return false;
         }
         if(_loc9_ + this.§_-CV§ < this.§_-II§)
         {
            this.§_-II§ = _loc9_;
            this.§_-HA§ = param5;
         }
         return true;
      }
      
      private function §_-NR§(param1:CollisionBox, param2:CollisionTriangle, param3:Vector3, param4:Vector3) : Number
      {
         var _loc5_:Matrix4 = param1.transform;
         var _loc6_:Number = (_loc5_.a * param3.x + _loc5_.e * param3.y + _loc5_.i * param3.z) * param1.§_-3D§.x;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         var _loc7_:Number = (_loc5_.b * param3.x + _loc5_.f * param3.y + _loc5_.j * param3.z) * param1.§_-3D§.y;
         _loc6_ += _loc7_ < 0 ? -_loc7_ : _loc7_;
         _loc7_ = (_loc5_.c * param3.x + _loc5_.g * param3.y + _loc5_.k * param3.z) * param1.§_-3D§.z;
         _loc6_ += _loc7_ < 0 ? -_loc7_ : _loc7_;
         var _loc8_:Number = param4.x * param3.x + param4.y * param3.y + param4.z * param3.z;
         _loc5_ = param2.transform;
         var _loc9_:Number = _loc5_.a * param3.x + _loc5_.e * param3.y + _loc5_.i * param3.z;
         var _loc10_:Number = _loc5_.b * param3.x + _loc5_.f * param3.y + _loc5_.j * param3.z;
         var _loc11_:Number = _loc5_.c * param3.x + _loc5_.g * param3.y + _loc5_.k * param3.z;
         var _loc12_:Number = 0;
         if(_loc8_ < 0)
         {
            _loc8_ = -_loc8_;
            _loc7_ = param2.v0.x * _loc9_ + param2.v0.y * _loc10_ + param2.v0.z * _loc11_;
            if(_loc7_ < _loc12_)
            {
               _loc12_ = _loc7_;
            }
            _loc7_ = param2.v1.x * _loc9_ + param2.v1.y * _loc10_ + param2.v1.z * _loc11_;
            if(_loc7_ < _loc12_)
            {
               _loc12_ = _loc7_;
            }
            _loc7_ = param2.v2.x * _loc9_ + param2.v2.y * _loc10_ + param2.v2.z * _loc11_;
            if(_loc7_ < _loc12_)
            {
               _loc12_ = _loc7_;
            }
            _loc12_ = -_loc12_;
         }
         else
         {
            _loc7_ = param2.v0.x * _loc9_ + param2.v0.y * _loc10_ + param2.v0.z * _loc11_;
            if(_loc7_ > _loc12_)
            {
               _loc12_ = _loc7_;
            }
            _loc7_ = param2.v1.x * _loc9_ + param2.v1.y * _loc10_ + param2.v1.z * _loc11_;
            if(_loc7_ > _loc12_)
            {
               _loc12_ = _loc7_;
            }
            _loc7_ = param2.v2.x * _loc9_ + param2.v2.y * _loc10_ + param2.v2.z * _loc11_;
            if(_loc7_ > _loc12_)
            {
               _loc12_ = _loc7_;
            }
         }
         return _loc6_ + _loc12_ - _loc8_;
      }
      
      private function §_-4k§(param1:CollisionBox, param2:CollisionTriangle, param3:Vector3, param4:int, param5:Contact) : Boolean
      {
         if(param4 == 0)
         {
            return this.§_-8§(param1,param2,param3,param5);
         }
         return this.§_-Ny§(param1,param2,param3,param4,param5);
      }
      
      private function §_-8§(param1:CollisionBox, param2:CollisionTriangle, param3:Vector3, param4:Contact) : Boolean
      {
         var _loc15_:ContactPoint = null;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Vector3 = null;
         var _loc20_:Vector3 = null;
         var _loc21_:Vector3 = null;
         var _loc5_:Matrix4 = param1.transform;
         var _loc6_:Matrix4 = param2.transform;
         this.§_-12§.x = _loc6_.c;
         this.§_-12§.y = _loc6_.g;
         this.§_-12§.z = _loc6_.k;
         var _loc7_:Boolean = param3.x * this.§_-12§.x + param3.y * this.§_-12§.y + param3.z * this.§_-12§.z > 0;
         if(!_loc7_)
         {
            this.§_-12§.x = -this.§_-12§.x;
            this.§_-12§.y = -this.§_-12§.y;
            this.§_-12§.z = -this.§_-12§.z;
         }
         var _loc8_:int = 0;
         var _loc9_:Number = 0;
         var _loc10_:Number = 0;
         var _loc11_:int = 0;
         while(_loc11_ < 3)
         {
            _loc5_.getAxis(_loc11_,this.§finally§);
            _loc17_ = this.§finally§.x * this.§_-12§.x + this.§finally§.y * this.§_-12§.y + this.§finally§.z * this.§_-12§.z;
            _loc18_ = _loc17_ < 0 ? -_loc17_ : _loc17_;
            if(_loc18_ > _loc10_)
            {
               _loc10_ = _loc18_;
               _loc9_ = _loc17_;
               _loc8_ = _loc11_;
            }
            _loc11_++;
         }
         var _loc12_:Boolean = _loc9_ > 0;
         var _loc13_:int = 1 << (_loc8_ << 1);
         if(_loc12_)
         {
            _loc13_ <<= 1;
         }
         if((_loc13_ & param1.§_-N-§) != 0)
         {
            return false;
         }
         §_-L6§(param1.§_-3D§,_loc8_,_loc12_,this.points1);
         _loc5_.transformPointsN(this.points1,this.points2,4);
         _loc6_.transformPointsTransposedN(this.points2,this.points1,4);
         var _loc14_:int = this.§_-L4§(param2);
         param4.pcount = 0;
         var _loc16_:int = 0;
         while(_loc16_ < _loc14_)
         {
            _loc19_ = this.points2[_loc16_];
            if(_loc7_ && _loc19_.z < 0 || !_loc7_ && _loc19_.z > 0)
            {
               _loc15_ = param4.points[param4.pcount++];
               _loc20_ = _loc15_.pos;
               _loc20_.x = _loc6_.a * _loc19_.x + _loc6_.b * _loc19_.y + _loc6_.c * _loc19_.z + _loc6_.d;
               _loc20_.y = _loc6_.e * _loc19_.x + _loc6_.f * _loc19_.y + _loc6_.g * _loc19_.z + _loc6_.h;
               _loc20_.z = _loc6_.i * _loc19_.x + _loc6_.j * _loc19_.y + _loc6_.k * _loc19_.z + _loc6_.l;
               _loc21_ = _loc15_.r1;
               _loc21_.x = _loc20_.x - _loc5_.d;
               _loc21_.y = _loc20_.y - _loc5_.h;
               _loc21_.z = _loc20_.z - _loc5_.l;
               _loc21_ = _loc15_.r2;
               _loc21_.x = _loc20_.x - _loc6_.d;
               _loc21_.y = _loc20_.y - _loc6_.h;
               _loc21_.z = _loc20_.z - _loc6_.l;
               _loc15_.penetration = _loc7_ ? -_loc19_.z : _loc19_.z;
            }
            _loc16_++;
         }
         param4.normal.x = this.§_-12§.x;
         param4.normal.y = this.§_-12§.y;
         param4.normal.z = this.§_-12§.z;
         return true;
      }
      
      private function §_-Ny§(param1:CollisionBox, param2:CollisionTriangle, param3:Vector3, param4:int, param5:Contact) : Boolean
      {
         var _loc12_:Number = NaN;
         var _loc14_:ContactPoint = null;
         var _loc15_:Vector3 = null;
         var _loc16_:Vector3 = null;
         param4--;
         var _loc6_:Matrix4 = param1.transform;
         var _loc7_:Matrix4 = param2.transform;
         _loc6_.getAxis(param4,this.§_-12§);
         var _loc8_:Boolean = param3.x * this.§_-12§.x + param3.y * this.§_-12§.y + param3.z * this.§_-12§.z > 0;
         var _loc9_:int = 1 << (param4 << 1);
         if(_loc8_)
         {
            _loc9_ <<= 1;
         }
         if((_loc9_ & param1.§_-N-§) != 0)
         {
            return false;
         }
         if(!_loc8_)
         {
            this.§_-12§.x = -this.§_-12§.x;
            this.§_-12§.y = -this.§_-12§.y;
            this.§_-12§.z = -this.§_-12§.z;
         }
         var _loc10_:Vector3 = this.points1[0];
         _loc10_.x = param2.v0.x;
         _loc10_.y = param2.v0.y;
         _loc10_.z = param2.v0.z;
         _loc10_ = this.points1[1];
         _loc10_.x = param2.v1.x;
         _loc10_.y = param2.v1.y;
         _loc10_.z = param2.v1.z;
         _loc10_ = this.points1[2];
         _loc10_.x = param2.v2.x;
         _loc10_.y = param2.v2.y;
         _loc10_.z = param2.v2.z;
         _loc7_.transformPointsN(this.points1,this.points2,3);
         _loc6_.transformPointsTransposedN(this.points2,this.points1,3);
         var _loc11_:int = this.§_-L2§(param1.§_-3D§,param4);
         param5.pcount = 0;
         var _loc13_:int = 0;
         while(_loc13_ < _loc11_)
         {
            _loc10_ = this.points1[_loc13_];
            _loc12_ = this.§_-9Y§(param1.§_-3D§,_loc10_,param4,_loc8_);
            if(_loc12_ > -this.§_-CV§)
            {
               _loc14_ = param5.points[param5.pcount++];
               _loc15_ = _loc14_.pos;
               _loc15_.x = _loc6_.a * _loc10_.x + _loc6_.b * _loc10_.y + _loc6_.c * _loc10_.z + _loc6_.d;
               _loc15_.y = _loc6_.e * _loc10_.x + _loc6_.f * _loc10_.y + _loc6_.g * _loc10_.z + _loc6_.h;
               _loc15_.z = _loc6_.i * _loc10_.x + _loc6_.j * _loc10_.y + _loc6_.k * _loc10_.z + _loc6_.l;
               _loc16_ = _loc14_.r1;
               _loc16_.x = _loc15_.x - _loc6_.d;
               _loc16_.y = _loc15_.y - _loc6_.h;
               _loc16_.z = _loc15_.z - _loc6_.l;
               _loc16_ = _loc14_.r2;
               _loc16_.x = _loc15_.x - _loc7_.d;
               _loc16_.y = _loc15_.y - _loc7_.h;
               _loc16_.z = _loc15_.z - _loc7_.l;
               _loc14_.penetration = _loc12_;
            }
            _loc13_++;
         }
         param5.normal.x = this.§_-12§.x;
         param5.normal.y = this.§_-12§.y;
         param5.normal.z = this.§_-12§.z;
         return true;
      }
      
      private function §_-9Y§(param1:Vector3, param2:Vector3, param3:int, param4:Boolean) : Number
      {
         switch(param3)
         {
            case 0:
               if(param4)
               {
                  return param2.x + param1.x;
               }
               return param1.x - param2.x;
               break;
            case 1:
               if(param4)
               {
                  return param2.y + param1.y;
               }
               return param1.y - param2.y;
               break;
            case 2:
               if(param4)
               {
                  return param2.z + param1.z;
               }
               return param1.z - param2.z;
               break;
            default:
               return 0;
         }
      }
      
      private function §_-L2§(param1:Vector3, param2:int) : int
      {
         var _loc3_:int = 3;
         switch(param2)
         {
            case 0:
               _loc3_ = §_-89§(-param1.z,_loc3_,this.points1,this.points2,this.§_-CV§);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = §_-IF§(param1.z,_loc3_,this.points2,this.points1,this.§_-CV§);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = §_-Fn§(-param1.y,_loc3_,this.points1,this.points2,this.§_-CV§);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               return §_-Nw§(param1.y,_loc3_,this.points2,this.points1,this.§_-CV§);
               break;
            case 1:
               _loc3_ = §_-89§(-param1.z,_loc3_,this.points1,this.points2,this.§_-CV§);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = §_-IF§(param1.z,_loc3_,this.points2,this.points1,this.§_-CV§);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = §_-CN§(-param1.x,_loc3_,this.points1,this.points2,this.§_-CV§);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               return §_-D6§(param1.x,_loc3_,this.points2,this.points1,this.§_-CV§);
               break;
            case 2:
               _loc3_ = §_-CN§(-param1.x,_loc3_,this.points1,this.points2,this.§_-CV§);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = §_-D6§(param1.x,_loc3_,this.points2,this.points1,this.§_-CV§);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = §_-Fn§(-param1.y,_loc3_,this.points1,this.points2,this.§_-CV§);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               return §_-Nw§(param1.y,_loc3_,this.points2,this.points1,this.§_-CV§);
               break;
            default:
               return 0;
         }
      }
      
      private function §_-L4§(param1:CollisionTriangle) : int
      {
         var _loc2_:int = 4;
         _loc2_ = this.§_-C-§(param1.v0,param1.e0,this.points1,_loc2_,this.points2);
         if(_loc2_ == 0)
         {
            return 0;
         }
         _loc2_ = this.§_-C-§(param1.v1,param1.e1,this.points2,_loc2_,this.points1);
         if(_loc2_ == 0)
         {
            return 0;
         }
         return this.§_-C-§(param1.v2,param1.e2,this.points1,_loc2_,this.points2);
      }
      
      private function §_-C-§(param1:Vector3, param2:Vector3, param3:Vector.<Vector3>, param4:int, param5:Vector.<Vector3>) : int
      {
         var _loc11_:Number = NaN;
         var _loc12_:Vector3 = null;
         var _loc15_:Vector3 = null;
         var _loc16_:Number = NaN;
         var _loc6_:Number = -param2.y;
         var _loc7_:Number = param2.x;
         var _loc8_:Number = param1.x * _loc6_ + param1.y * _loc7_;
         var _loc9_:Vector3 = param3[int(param4 - 1)];
         var _loc10_:Number = _loc9_.x * _loc6_ + _loc9_.y * _loc7_;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         while(_loc14_ < param4)
         {
            _loc15_ = param3[_loc14_];
            _loc16_ = _loc15_.x * _loc6_ + _loc15_.y * _loc7_;
            if(_loc10_ < _loc8_)
            {
               if(_loc16_ > _loc8_)
               {
                  _loc11_ = (_loc8_ - _loc10_) / (_loc16_ - _loc10_);
                  _loc12_ = param5[_loc13_];
                  _loc12_.x = _loc9_.x + _loc11_ * (_loc15_.x - _loc9_.x);
                  _loc12_.y = _loc9_.y + _loc11_ * (_loc15_.y - _loc9_.y);
                  _loc12_.z = _loc9_.z + _loc11_ * (_loc15_.z - _loc9_.z);
                  _loc13_++;
               }
            }
            else
            {
               _loc12_ = param5[_loc13_];
               _loc12_.x = _loc9_.x;
               _loc12_.y = _loc9_.y;
               _loc12_.z = _loc9_.z;
               _loc13_++;
               if(_loc16_ < _loc8_)
               {
                  _loc11_ = (_loc8_ - _loc10_) / (_loc16_ - _loc10_);
                  _loc12_ = param5[_loc13_];
                  _loc12_.x = _loc9_.x + _loc11_ * (_loc15_.x - _loc9_.x);
                  _loc12_.y = _loc9_.y + _loc11_ * (_loc15_.y - _loc9_.y);
                  _loc12_.z = _loc9_.z + _loc11_ * (_loc15_.z - _loc9_.z);
                  _loc13_++;
               }
            }
            _loc9_ = _loc15_;
            _loc10_ = _loc16_;
            _loc14_++;
         }
         return _loc13_;
      }
      
      private function §_-NB§(param1:CollisionBox, param2:CollisionTriangle, param3:Vector3, param4:int, param5:int, param6:Contact) : Boolean
      {
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc23_:Number = NaN;
         switch(param5)
         {
            case 0:
               _loc7_ = param2.e0.x;
               _loc8_ = param2.e0.y;
               _loc9_ = param2.e0.z;
               _loc10_ = param2.v0.x;
               _loc11_ = param2.v0.y;
               _loc12_ = param2.v0.z;
               break;
            case 1:
               _loc7_ = param2.e1.x;
               _loc8_ = param2.e1.y;
               _loc9_ = param2.e1.z;
               _loc10_ = param2.v1.x;
               _loc11_ = param2.v1.y;
               _loc12_ = param2.v1.z;
               break;
            case 2:
               _loc7_ = param2.e2.x;
               _loc8_ = param2.e2.y;
               _loc9_ = param2.e2.z;
               _loc10_ = param2.v2.x;
               _loc11_ = param2.v2.y;
               _loc12_ = param2.v2.z;
         }
         var _loc13_:Matrix4 = param2.transform;
         this.axis20.x = _loc13_.a * _loc7_ + _loc13_.b * _loc8_ + _loc13_.c * _loc9_;
         this.axis20.y = _loc13_.e * _loc7_ + _loc13_.f * _loc8_ + _loc13_.g * _loc9_;
         this.axis20.z = _loc13_.i * _loc7_ + _loc13_.j * _loc8_ + _loc13_.k * _loc9_;
         var _loc14_:Number = _loc13_.a * _loc10_ + _loc13_.b * _loc11_ + _loc13_.c * _loc12_ + _loc13_.d;
         var _loc15_:Number = _loc13_.e * _loc10_ + _loc13_.f * _loc11_ + _loc13_.g * _loc12_ + _loc13_.h;
         var _loc16_:Number = _loc13_.i * _loc10_ + _loc13_.j * _loc11_ + _loc13_.k * _loc12_ + _loc13_.l;
         var _loc17_:Matrix4 = param1.transform;
         _loc17_.getAxis(param4,this.axis10);
         var _loc18_:Vector3 = param6.normal;
         _loc18_.x = this.axis10.y * this.axis20.z - this.axis10.z * this.axis20.y;
         _loc18_.y = this.axis10.z * this.axis20.x - this.axis10.x * this.axis20.z;
         _loc18_.z = this.axis10.x * this.axis20.y - this.axis10.y * this.axis20.x;
         _loc23_ = 1 / Math.sqrt(_loc18_.x * _loc18_.x + _loc18_.y * _loc18_.y + _loc18_.z * _loc18_.z);
         _loc18_.x *= _loc23_;
         _loc18_.y *= _loc23_;
         _loc18_.z *= _loc23_;
         if(_loc18_.x * param3.x + _loc18_.y * param3.y + _loc18_.z * param3.z < 0)
         {
            _loc18_.x = -_loc18_.x;
            _loc18_.y = -_loc18_.y;
            _loc18_.z = -_loc18_.z;
         }
         _loc7_ = param1.§_-3D§.x;
         _loc8_ = param1.§_-3D§.y;
         _loc9_ = param1.§_-3D§.z;
         if(param4 == 0)
         {
            _loc7_ = 0;
            _loc19_ = param1.§_-3D§.x;
         }
         else if(_loc17_.a * _loc18_.x + _loc17_.e * _loc18_.y + _loc17_.i * _loc18_.z > 0)
         {
            _loc7_ = -_loc7_;
            if((param1.§_-N-§ & 2) != 0)
            {
               return false;
            }
         }
         else if((param1.§_-N-§ & 1) != 0)
         {
            return false;
         }
         if(param4 == 1)
         {
            _loc8_ = 0;
            _loc19_ = param1.§_-3D§.y;
         }
         else if(_loc17_.b * _loc18_.x + _loc17_.f * _loc18_.y + _loc17_.j * _loc18_.z > 0)
         {
            _loc8_ = -_loc8_;
            if((param1.§_-N-§ & 8) != 0)
            {
               return false;
            }
         }
         else if((param1.§_-N-§ & 4) != 0)
         {
            return false;
         }
         if(param4 == 2)
         {
            _loc9_ = 0;
            _loc19_ = param1.§_-3D§.z;
         }
         else if(_loc17_.c * _loc18_.x + _loc17_.g * _loc18_.y + _loc17_.k * _loc18_.z > 0)
         {
            _loc9_ = -_loc9_;
            if((param1.§_-N-§ & 0x20) != 0)
            {
               return false;
            }
         }
         else if((param1.§_-N-§ & 0x10) != 0)
         {
            return false;
         }
         var _loc20_:Number = _loc17_.a * _loc7_ + _loc17_.b * _loc8_ + _loc17_.c * _loc9_ + _loc17_.d;
         var _loc21_:Number = _loc17_.e * _loc7_ + _loc17_.f * _loc8_ + _loc17_.g * _loc9_ + _loc17_.h;
         var _loc22_:Number = _loc17_.i * _loc7_ + _loc17_.j * _loc8_ + _loc17_.k * _loc9_ + _loc17_.l;
         _loc23_ = this.axis10.x * this.axis20.x + this.axis10.y * this.axis20.y + this.axis10.z * this.axis20.z;
         var _loc24_:Number = _loc23_ * _loc23_ - 1;
         var _loc25_:Number = _loc14_ - _loc20_;
         var _loc26_:Number = _loc15_ - _loc21_;
         var _loc27_:Number = _loc16_ - _loc22_;
         var _loc28_:Number = this.axis10.x * _loc25_ + this.axis10.y * _loc26_ + this.axis10.z * _loc27_;
         var _loc29_:Number = this.axis20.x * _loc25_ + this.axis20.y * _loc26_ + this.axis20.z * _loc27_;
         var _loc30_:Number = (_loc29_ * _loc23_ - _loc28_) / _loc24_;
         var _loc31_:Number = (_loc29_ - _loc28_ * _loc23_) / _loc24_;
         param6.pcount = 1;
         var _loc32_:ContactPoint = param6.points[0];
         _loc32_.penetration = this.§_-II§;
         _loc18_ = _loc32_.pos;
         _loc18_.x = 0.5 * (_loc20_ + this.axis10.x * _loc30_ + _loc14_ + this.axis20.x * _loc31_);
         _loc18_.y = 0.5 * (_loc21_ + this.axis10.y * _loc30_ + _loc15_ + this.axis20.y * _loc31_);
         _loc18_.z = 0.5 * (_loc22_ + this.axis10.z * _loc30_ + _loc16_ + this.axis20.z * _loc31_);
         var _loc33_:Vector3 = _loc32_.r1;
         _loc33_.x = _loc18_.x - _loc17_.d;
         _loc33_.y = _loc18_.y - _loc17_.h;
         _loc33_.z = _loc18_.z - _loc17_.l;
         _loc33_ = _loc32_.r2;
         _loc33_.x = _loc18_.x - _loc13_.d;
         _loc33_.y = _loc18_.y - _loc13_.h;
         _loc33_.z = _loc18_.z - _loc13_.l;
         return true;
      }
   }
}

