package alternativa.physics.collision.colliders
{
   import alternativa.physics.collision.primitives.CollisionBox;
   import alternativa.physics.collision.primitives.CollisionRect;
   import alternativa.physics.Contact;
   import alternativa.physics.ContactPoint;
   import alternativa.math.Matrix4;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class BoxRectCollider extends BoxCollider
   {
      
      private var §_-CV§:Number = 0.001;
      
      private var §_-DM§:Vector3 = new Vector3();
      
      private var §finally§:Vector3 = new Vector3();
      
      private var axis10:Vector3 = new Vector3();
      
      private var axis11:Vector3 = new Vector3();
      
      private var axis12:Vector3 = new Vector3();
      
      private var axis20:Vector3 = new Vector3();
      
      private var axis21:Vector3 = new Vector3();
      
      private var axis22:Vector3 = new Vector3();
      
      private var §_-HA§:int;
      
      private var §_-II§:Number;
      
      private var points1:Vector.<Vector3> = new Vector.<Vector3>(8,true);
      
      private var points2:Vector.<Vector3> = new Vector.<Vector3>(8,true);
      
      public function BoxRectCollider()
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
         var _loc5_:CollisionRect = null;
         if(!this.haveCollision(param1,param2))
         {
            return false;
         }
         var _loc4_:CollisionBox = param1 as CollisionBox;
         if(_loc4_ == null)
         {
            _loc4_ = param2 as CollisionBox;
            _loc5_ = param1 as CollisionRect;
         }
         else
         {
            _loc5_ = param2 as CollisionRect;
         }
         if(this.§_-HA§ < 4)
         {
            if(!this.§_-4k§(_loc4_,_loc5_,this.§_-DM§,this.§_-HA§,param3))
            {
               return false;
            }
         }
         else
         {
            this.§_-HA§ -= 4;
            if(!this.§_-NB§(_loc4_,_loc5_,this.§_-DM§,int(this.§_-HA§ / 2),this.§_-HA§ % 2,param3))
            {
               return false;
            }
         }
         param3.body1 = _loc4_.body;
         param3.body2 = _loc5_.body;
         if(_loc5_.transform.k > 0.99999)
         {
            param3.normal.x = 0;
            param3.normal.y = 0;
            param3.normal.z = 1;
         }
         return true;
      }
      
      override public function haveCollision(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean
      {
         var _loc3_:CollisionBox = null;
         var _loc4_:CollisionRect = null;
         var _loc6_:Matrix4 = null;
         this.§_-II§ = 10000000000;
         _loc3_ = param1 as CollisionBox;
         if(_loc3_ == null)
         {
            _loc3_ = param2 as CollisionBox;
            _loc4_ = param1 as CollisionRect;
         }
         else
         {
            _loc4_ = param2 as CollisionRect;
         }
         var _loc5_:Matrix4 = _loc3_.transform;
         _loc6_ = _loc4_.transform;
         this.§_-DM§.x = _loc5_.d - _loc6_.d;
         this.§_-DM§.y = _loc5_.h - _loc6_.h;
         this.§_-DM§.z = _loc5_.l - _loc6_.l;
         _loc6_.getAxis(2,this.axis22);
         if(!this.§_-7j§(_loc3_,_loc4_,this.axis22,0,this.§_-DM§))
         {
            return false;
         }
         _loc5_.getAxis(0,this.axis10);
         if(!this.§_-7j§(_loc3_,_loc4_,this.axis10,1,this.§_-DM§))
         {
            return false;
         }
         _loc5_.getAxis(1,this.axis11);
         if(!this.§_-7j§(_loc3_,_loc4_,this.axis11,2,this.§_-DM§))
         {
            return false;
         }
         _loc5_.getAxis(2,this.axis12);
         if(!this.§_-7j§(_loc3_,_loc4_,this.axis12,3,this.§_-DM§))
         {
            return false;
         }
         _loc6_.getAxis(0,this.axis20);
         _loc6_.getAxis(1,this.axis21);
         if(!this.§_-4M§(_loc3_,_loc4_,this.axis10,this.axis20,4,this.§_-DM§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc3_,_loc4_,this.axis10,this.axis21,5,this.§_-DM§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc3_,_loc4_,this.axis11,this.axis20,6,this.§_-DM§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc3_,_loc4_,this.axis11,this.axis21,7,this.§_-DM§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc3_,_loc4_,this.axis12,this.axis20,8,this.§_-DM§))
         {
            return false;
         }
         if(!this.§_-4M§(_loc3_,_loc4_,this.axis12,this.axis21,9,this.§_-DM§))
         {
            return false;
         }
         return true;
      }
      
      private function §_-4k§(param1:CollisionBox, param2:CollisionRect, param3:Vector3, param4:int, param5:Contact) : Boolean
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = null;
         var _loc9_:ContactPoint = null;
         var _loc10_:Matrix4 = null;
         var _loc11_:Matrix4 = null;
         var _loc12_:Vector3 = null;
         var _loc13_:Boolean = false;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:int = 0;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Vector3 = null;
         var _loc22_:Number = NaN;
         _loc10_ = param1.transform;
         _loc11_ = param2.transform;
         _loc12_ = param5.normal;
         if(param4 == 0)
         {
            _loc12_.x = _loc11_.c;
            _loc12_.y = _loc11_.g;
            _loc12_.z = _loc11_.k;
            _loc15_ = 0;
            _loc17_ = 0;
            _loc18_ = 0;
            while(_loc18_ < 3)
            {
               _loc10_.getAxis(_loc18_,this.§finally§);
               _loc19_ = this.§finally§.x * _loc12_.x + this.§finally§.y * _loc12_.y + this.§finally§.z * _loc12_.z;
               _loc20_ = _loc19_ < 0 ? -_loc19_ : _loc19_;
               if(_loc20_ > _loc17_)
               {
                  _loc17_ = _loc20_;
                  _loc15_ = _loc18_;
                  _loc16_ = _loc19_;
               }
               _loc18_++;
            }
            _loc13_ = _loc16_ > 0;
            _loc14_ = 1 << (_loc15_ << 1);
            if(_loc13_)
            {
               _loc14_ <<= 1;
            }
            if((_loc14_ & param1.§_-N-§) != 0)
            {
               return false;
            }
            _loc10_.getAxis(_loc15_,this.§finally§);
            §_-L6§(param1.§_-3D§,_loc15_,_loc13_,this.points1);
            _loc10_.transformPointsN(this.points1,this.points2,4);
            _loc11_.transformPointsTransposedN(this.points2,this.points1,4);
            _loc6_ = this.§_-FP§(param2.§_-3D§);
            param5.pcount = 0;
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc8_ = this.points1[_loc7_];
               if(_loc8_.z < this.§_-CV§)
               {
                  _loc9_ = param5.points[param5.pcount++];
                  _loc9_.penetration = -_loc8_.z;
                  _loc21_ = _loc9_.pos;
                  _loc21_.x = _loc11_.a * _loc8_.x + _loc11_.b * _loc8_.y + _loc11_.c * _loc8_.z + _loc11_.d;
                  _loc21_.y = _loc11_.e * _loc8_.x + _loc11_.f * _loc8_.y + _loc11_.g * _loc8_.z + _loc11_.h;
                  _loc21_.z = _loc11_.i * _loc8_.x + _loc11_.j * _loc8_.y + _loc11_.k * _loc8_.z + _loc11_.l;
                  _loc8_ = _loc9_.r1;
                  _loc8_.x = _loc21_.x - _loc10_.d;
                  _loc8_.y = _loc21_.y - _loc10_.h;
                  _loc8_.z = _loc21_.z - _loc10_.l;
                  _loc8_ = _loc9_.r2;
                  _loc8_.x = _loc21_.x - _loc11_.d;
                  _loc8_.y = _loc21_.y - _loc11_.h;
                  _loc8_.z = _loc21_.z - _loc11_.l;
               }
               _loc7_++;
            }
         }
         else
         {
            param4--;
            _loc10_.getAxis(param4,_loc12_);
            _loc13_ = _loc12_.x * param3.x + _loc12_.y * param3.y + _loc12_.z * param3.z > 0;
            _loc14_ = 1 << (param4 << 1);
            if(_loc13_)
            {
               _loc14_ <<= 1;
            }
            if((_loc14_ & param1.§_-N-§) != 0)
            {
               return false;
            }
            if(!_loc13_)
            {
               _loc12_.x = -_loc12_.x;
               _loc12_.y = -_loc12_.y;
               _loc12_.z = -_loc12_.z;
            }
            if(_loc11_.c * _loc12_.x + _loc11_.g * _loc12_.y + _loc11_.k * _loc12_.z < 0)
            {
               return false;
            }
            §_-L6§(param2.§_-3D§,2,false,this.points1);
            _loc11_.transformPointsN(this.points1,this.points2,4);
            _loc10_.transformPointsTransposedN(this.points2,this.points1,4);
            _loc6_ = this.§_-L2§(param1.§_-3D§,param4);
            param5.pcount = 0;
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc8_ = this.points1[_loc7_];
               _loc22_ = this.§_-9Y§(param1.§_-3D§,_loc8_,param4,_loc13_);
               if(_loc22_ > -this.§_-CV§)
               {
                  _loc9_ = param5.points[param5.pcount++];
                  _loc9_.penetration = _loc22_;
                  _loc21_ = _loc9_.pos;
                  _loc21_.x = _loc10_.a * _loc8_.x + _loc10_.b * _loc8_.y + _loc10_.c * _loc8_.z + _loc10_.d;
                  _loc21_.y = _loc10_.e * _loc8_.x + _loc10_.f * _loc8_.y + _loc10_.g * _loc8_.z + _loc10_.h;
                  _loc21_.z = _loc10_.i * _loc8_.x + _loc10_.j * _loc8_.y + _loc10_.k * _loc8_.z + _loc10_.l;
                  _loc8_ = _loc9_.r1;
                  _loc8_.x = _loc21_.x - _loc10_.d;
                  _loc8_.y = _loc21_.y - _loc10_.h;
                  _loc8_.z = _loc21_.z - _loc10_.l;
                  _loc8_ = _loc9_.r2;
                  _loc8_.x = _loc21_.x - _loc11_.d;
                  _loc8_.y = _loc21_.y - _loc11_.h;
                  _loc8_.z = _loc21_.z - _loc11_.l;
               }
               _loc7_++;
            }
         }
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
         var _loc3_:int = 4;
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
      
      private function §_-FP§(param1:Vector3) : int
      {
         var _loc2_:int = 4;
         _loc2_ = §_-CN§(-param1.x,_loc2_,this.points1,this.points2,this.§_-CV§);
         if(_loc2_ == 0)
         {
            return 0;
         }
         _loc2_ = §_-D6§(param1.x,_loc2_,this.points2,this.points1,this.§_-CV§);
         if(_loc2_ == 0)
         {
            return 0;
         }
         _loc2_ = §_-Fn§(-param1.y,_loc2_,this.points1,this.points2,this.§_-CV§);
         if(_loc2_ == 0)
         {
            return 0;
         }
         return §_-Nw§(param1.y,_loc2_,this.points2,this.points1,this.§_-CV§);
      }
      
      private function §_-NB§(param1:CollisionBox, param2:CollisionRect, param3:Vector3, param4:int, param5:int, param6:Contact) : Boolean
      {
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc7_:Matrix4 = param1.transform;
         var _loc8_:Matrix4 = param2.transform;
         _loc7_.getAxis(param4,this.axis10);
         _loc8_.getAxis(param5,this.axis20);
         var _loc9_:Vector3 = param6.normal;
         _loc9_.x = this.axis10.y * this.axis20.z - this.axis10.z * this.axis20.y;
         _loc9_.y = this.axis10.z * this.axis20.x - this.axis10.x * this.axis20.z;
         _loc9_.z = this.axis10.x * this.axis20.y - this.axis10.y * this.axis20.x;
         var _loc10_:Number = 1 / Math.sqrt(_loc9_.x * _loc9_.x + _loc9_.y * _loc9_.y + _loc9_.z * _loc9_.z);
         _loc9_.x *= _loc10_;
         _loc9_.y *= _loc10_;
         _loc9_.z *= _loc10_;
         if(_loc9_.x * param3.x + _loc9_.y * param3.y + _loc9_.z * param3.z < 0)
         {
            _loc9_.x = -_loc9_.x;
            _loc9_.y = -_loc9_.y;
            _loc9_.z = -_loc9_.z;
         }
         var _loc13_:Number = param1.§_-3D§.x;
         var _loc14_:Number = param1.§_-3D§.y;
         var _loc15_:Number = param1.§_-3D§.z;
         var _loc16_:Number = param2.§_-3D§.x;
         var _loc17_:Number = param2.§_-3D§.y;
         var _loc18_:Number = param2.§_-3D§.z;
         if(param4 == 0)
         {
            _loc13_ = 0;
            _loc11_ = param1.§_-3D§.x;
         }
         else if(_loc7_.a * _loc9_.x + _loc7_.e * _loc9_.y + _loc7_.i * _loc9_.z > 0)
         {
            _loc13_ = -_loc13_;
            if((param1.§_-N-§ & 2) != 0)
            {
               return false;
            }
         }
         else if((param1.§_-N-§ & 1) != 0)
         {
            return false;
         }
         if(param5 == 0)
         {
            _loc16_ = 0;
            _loc12_ = param2.§_-3D§.x;
         }
         else if(_loc8_.a * _loc9_.x + _loc8_.e * _loc9_.y + _loc8_.i * _loc9_.z < 0)
         {
            _loc16_ = -_loc16_;
         }
         if(param4 == 1)
         {
            _loc14_ = 0;
            _loc11_ = param1.§_-3D§.y;
         }
         else if(_loc7_.b * _loc9_.x + _loc7_.f * _loc9_.y + _loc7_.j * _loc9_.z > 0)
         {
            _loc14_ = -_loc14_;
            if((param1.§_-N-§ & 8) != 0)
            {
               return false;
            }
         }
         else if((param1.§_-N-§ & 4) != 0)
         {
            return false;
         }
         if(param5 == 1)
         {
            _loc17_ = 0;
            _loc12_ = param2.§_-3D§.y;
         }
         else if(_loc8_.b * _loc9_.x + _loc8_.f * _loc9_.y + _loc8_.j * _loc9_.z < 0)
         {
            _loc17_ = -_loc17_;
         }
         if(param4 == 2)
         {
            _loc15_ = 0;
            _loc11_ = param1.§_-3D§.z;
         }
         else if(_loc7_.c * _loc9_.x + _loc7_.g * _loc9_.y + _loc7_.k * _loc9_.z > 0)
         {
            _loc15_ = -_loc15_;
            if((param1.§_-N-§ & 0x20) != 0)
            {
               return false;
            }
         }
         else if((param1.§_-N-§ & 0x10) != 0)
         {
            return false;
         }
         var _loc19_:Number = _loc7_.a * _loc13_ + _loc7_.b * _loc14_ + _loc7_.c * _loc15_ + _loc7_.d;
         var _loc20_:Number = _loc7_.e * _loc13_ + _loc7_.f * _loc14_ + _loc7_.g * _loc15_ + _loc7_.h;
         var _loc21_:Number = _loc7_.i * _loc13_ + _loc7_.j * _loc14_ + _loc7_.k * _loc15_ + _loc7_.l;
         _loc13_ = _loc16_;
         _loc14_ = _loc17_;
         _loc15_ = _loc18_;
         _loc16_ = _loc8_.a * _loc13_ + _loc8_.b * _loc14_ + _loc8_.c * _loc15_ + _loc8_.d;
         _loc17_ = _loc8_.e * _loc13_ + _loc8_.f * _loc14_ + _loc8_.g * _loc15_ + _loc8_.h;
         _loc18_ = _loc8_.i * _loc13_ + _loc8_.j * _loc14_ + _loc8_.k * _loc15_ + _loc8_.l;
         _loc10_ = this.axis10.x * this.axis20.x + this.axis10.y * this.axis20.y + this.axis10.z * this.axis20.z;
         var _loc22_:Number = _loc10_ * _loc10_ - 1;
         _loc13_ = _loc16_ - _loc19_;
         _loc14_ = _loc17_ - _loc20_;
         _loc15_ = _loc18_ - _loc21_;
         var _loc23_:Number = this.axis10.x * _loc13_ + this.axis10.y * _loc14_ + this.axis10.z * _loc15_;
         var _loc24_:Number = this.axis20.x * _loc13_ + this.axis20.y * _loc14_ + this.axis20.z * _loc15_;
         var _loc25_:Number = (_loc24_ * _loc10_ - _loc23_) / _loc22_;
         var _loc26_:Number = (_loc24_ - _loc23_ * _loc10_) / _loc22_;
         param6.pcount = 1;
         var _loc27_:ContactPoint = param6.points[0];
         _loc27_.penetration = this.§_-II§;
         var _loc28_:Vector3 = _loc27_.pos;
         _loc28_.x = 0.5 * (_loc19_ + this.axis10.x * _loc25_ + _loc16_ + this.axis20.x * _loc26_);
         _loc28_.y = 0.5 * (_loc20_ + this.axis10.y * _loc25_ + _loc17_ + this.axis20.y * _loc26_);
         _loc28_.z = 0.5 * (_loc21_ + this.axis10.z * _loc25_ + _loc18_ + this.axis20.z * _loc26_);
         var _loc29_:Vector3 = _loc27_.r1;
         _loc29_.x = _loc28_.x - _loc7_.d;
         _loc29_.y = _loc28_.y - _loc7_.h;
         _loc29_.z = _loc28_.z - _loc7_.l;
         _loc29_ = _loc27_.r2;
         _loc29_.x = _loc28_.x - _loc8_.d;
         _loc29_.y = _loc28_.y - _loc8_.h;
         _loc29_.z = _loc28_.z - _loc8_.l;
         return true;
      }
      
      private function §_-7j§(param1:CollisionBox, param2:CollisionRect, param3:Vector3, param4:int, param5:Vector3) : Boolean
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
      
      private function §_-4M§(param1:CollisionBox, param2:CollisionRect, param3:Vector3, param4:Vector3, param5:int, param6:Vector3) : Boolean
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
      
      public function §_-NR§(param1:CollisionBox, param2:CollisionRect, param3:Vector3, param4:Vector3) : Number
      {
         var _loc5_:Matrix4 = param1.transform;
         var _loc6_:Number = (_loc5_.a * param3.x + _loc5_.e * param3.y + _loc5_.i * param3.z) * param1.§_-3D§.x;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         var _loc7_:Number = _loc6_;
         _loc6_ = (_loc5_.b * param3.x + _loc5_.f * param3.y + _loc5_.j * param3.z) * param1.§_-3D§.y;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc6_ = (_loc5_.c * param3.x + _loc5_.g * param3.y + _loc5_.k * param3.z) * param1.§_-3D§.z;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc5_ = param2.transform;
         _loc6_ = (_loc5_.a * param3.x + _loc5_.e * param3.y + _loc5_.i * param3.z) * param2.§_-3D§.x;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc6_ = (_loc5_.b * param3.x + _loc5_.f * param3.y + _loc5_.j * param3.z) * param2.§_-3D§.y;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc6_ = param4.x * param3.x + param4.y * param3.y + param4.z * param3.z;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         return _loc7_ - _loc6_;
      }
   }
}

