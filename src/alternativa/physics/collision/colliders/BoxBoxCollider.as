package alternativa.physics.collision.colliders
{
   import alternativa.physics.collision.primitives.CollisionBox;
   import alternativa.physics.Contact;
   import alternativa.physics.ContactPoint;
   import alternativa.math.Matrix4;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class BoxBoxCollider extends BoxCollider
   {
      
      private var epsilon:Number = 0.001;
      
      private var vectorToBox1:Vector3 = new Vector3();
      
      private var axis:Vector3 = new Vector3();
      
      private var axis10:Vector3 = new Vector3();
      
      private var axis11:Vector3 = new Vector3();
      
      private var axis12:Vector3 = new Vector3();
      
      private var axis20:Vector3 = new Vector3();
      
      private var axis21:Vector3 = new Vector3();
      
      private var axis22:Vector3 = new Vector3();
      
      private var bestAxisIndex:int;
      
      private var minOverlap:Number;
      
      private var points1:Vector.<Vector3> = new Vector.<Vector3>(8,true);
      
      private var points2:Vector.<Vector3> = new Vector.<Vector3>(8,true);
      
      private var tmpPoints:Vector.<ContactPoint> = new Vector.<ContactPoint>(8,true);
      
      private var pcount:int;
      
      public function BoxBoxCollider()
      {
         super();
         var _loc1_:int = 0;
         while(_loc1_ < 8)
         {
            this.tmpPoints[_loc1_] = new ContactPoint();
            this.points1[_loc1_] = new Vector3();
            this.points2[_loc1_] = new Vector3();
            _loc1_++;
         }
      }
      
      override public function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:Contact) : Boolean
      {
         var _loc4_:CollisionBox = null;
         var _loc5_:CollisionBox = null;
         if(!this.haveCollision(param1,param2))
         {
            return false;
         }
         if(param1.body != null)
         {
            _loc4_ = param1 as CollisionBox;
            _loc5_ = param2 as CollisionBox;
         }
         else
         {
            _loc4_ = param2 as CollisionBox;
            _loc5_ = param1 as CollisionBox;
         }
         if(this.bestAxisIndex < 6)
         {
            if(!this.findFaceContactPoints(_loc4_,_loc5_,this.vectorToBox1,this.bestAxisIndex,param3))
            {
               return false;
            }
         }
         else
         {
            this.bestAxisIndex -= 6;
            this.findEdgesIntersection(_loc4_,_loc5_,this.vectorToBox1,int(this.bestAxisIndex / 3),this.bestAxisIndex % 3,param3);
         }
         param3.body1 = _loc4_.body;
         param3.body2 = _loc5_.body;
         return true;
      }
      
      override public function haveCollision(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean
      {
         var _loc3_:CollisionBox = null;
         var _loc4_:CollisionBox = null;
         var _loc5_:Matrix4 = null;
         var _loc6_:Matrix4 = null;
         this.minOverlap = 10000000000;
         if(param1.body != null)
         {
            _loc3_ = param1 as CollisionBox;
            _loc4_ = param2 as CollisionBox;
         }
         else
         {
            _loc3_ = param2 as CollisionBox;
            _loc4_ = param1 as CollisionBox;
         }
         _loc5_ = _loc3_.transform;
         _loc6_ = _loc4_.transform;
         this.vectorToBox1.x = _loc5_.d - _loc6_.d;
         this.vectorToBox1.y = _loc5_.h - _loc6_.h;
         this.vectorToBox1.z = _loc5_.l - _loc6_.l;
         this.axis10.x = _loc5_.a;
         this.axis10.y = _loc5_.e;
         this.axis10.z = _loc5_.i;
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis10,0,this.vectorToBox1))
         {
            return false;
         }
         this.axis11.x = _loc5_.b;
         this.axis11.y = _loc5_.f;
         this.axis11.z = _loc5_.j;
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis11,1,this.vectorToBox1))
         {
            return false;
         }
         this.axis12.x = _loc5_.c;
         this.axis12.y = _loc5_.g;
         this.axis12.z = _loc5_.k;
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis12,2,this.vectorToBox1))
         {
            return false;
         }
         this.axis20.x = _loc6_.a;
         this.axis20.y = _loc6_.e;
         this.axis20.z = _loc6_.i;
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis20,3,this.vectorToBox1))
         {
            return false;
         }
         this.axis21.x = _loc6_.b;
         this.axis21.y = _loc6_.f;
         this.axis21.z = _loc6_.j;
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis21,4,this.vectorToBox1))
         {
            return false;
         }
         this.axis22.x = _loc6_.c;
         this.axis22.y = _loc6_.g;
         this.axis22.z = _loc6_.k;
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis22,5,this.vectorToBox1))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis10,this.axis20,6,this.vectorToBox1))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis10,this.axis21,7,this.vectorToBox1))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis10,this.axis22,8,this.vectorToBox1))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis11,this.axis20,9,this.vectorToBox1))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis11,this.axis21,10,this.vectorToBox1))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis11,this.axis22,11,this.vectorToBox1))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis12,this.axis20,12,this.vectorToBox1))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis12,this.axis21,13,this.vectorToBox1))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis12,this.axis22,14,this.vectorToBox1))
         {
            return false;
         }
         return true;
      }
      
      private function findFaceContactPoints(param1:CollisionBox, param2:CollisionBox, param3:Vector3, param4:int, param5:Contact) : Boolean
      {
         var _loc8_:Matrix4 = null;
         var _loc9_:Vector3 = null;
         var _loc13_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc19_:CollisionBox = null;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Vector3 = null;
         var _loc23_:ContactPoint = null;
         var _loc24_:Vector3 = null;
         var _loc25_:Vector3 = null;
         var _loc6_:Boolean = false;
         if(param4 > 2)
         {
            _loc19_ = param1;
            param1 = param2;
            param2 = _loc19_;
            param3.x = -param3.x;
            param3.y = -param3.y;
            param3.z = -param3.z;
            param4 -= 3;
            _loc6_ = true;
         }
         var _loc7_:Matrix4 = param1.transform;
         _loc8_ = param2.transform;
         _loc9_ = param5.normal;
         _loc7_.getAxis(param4,_loc9_);
         var _loc10_:Boolean = _loc9_.x * param3.x + _loc9_.y * param3.y + _loc9_.z * param3.z > 0;
         var _loc11_:int = 1 << (param4 << 1);
         if(_loc10_)
         {
            _loc11_ <<= 1;
         }
         if((_loc11_ & param1.excludedFaces) != 0)
         {
            return false;
         }
         if(!_loc10_)
         {
            _loc9_.x = -_loc9_.x;
            _loc9_.y = -_loc9_.y;
            _loc9_.z = -_loc9_.z;
         }
         var _loc12_:int = 0;
         var _loc14_:Number = 0;
         var _loc15_:int = 0;
         while(_loc15_ < 3)
         {
            _loc8_.getAxis(_loc15_,this.axis);
            _loc20_ = this.axis.x * _loc9_.x + this.axis.y * _loc9_.y + this.axis.z * _loc9_.z;
            _loc21_ = _loc20_ < 0 ? -_loc20_ : _loc20_;
            if(_loc21_ > _loc14_)
            {
               _loc14_ = _loc21_;
               _loc13_ = _loc20_;
               _loc12_ = _loc15_;
            }
            _loc15_++;
         }
         _loc8_.getAxis(_loc12_,this.axis);
         getFaceVertsByAxis(param2.hs,_loc12_,_loc13_ < 0,this.points1);
         _loc8_.transformPointsN(this.points1,this.points2,4);
         _loc7_.transformPointsTransposedN(this.points2,this.points1,4);
         var _loc16_:int = this.clip(param1.hs,param4);
         this.pcount = 0;
         var _loc18_:int = 0;
         while(_loc18_ < _loc16_)
         {
            _loc22_ = this.points1[_loc18_];
            _loc17_ = this.getPointBoxPenetration(param1.hs,_loc22_,param4,_loc10_);
            if(_loc17_ > -this.epsilon)
            {
               _loc23_ = this.tmpPoints[this.pcount++];
               _loc24_ = _loc23_.pos;
               _loc24_.x = _loc7_.a * _loc22_.x + _loc7_.b * _loc22_.y + _loc7_.c * _loc22_.z + _loc7_.d;
               _loc24_.y = _loc7_.e * _loc22_.x + _loc7_.f * _loc22_.y + _loc7_.g * _loc22_.z + _loc7_.h;
               _loc24_.z = _loc7_.i * _loc22_.x + _loc7_.j * _loc22_.y + _loc7_.k * _loc22_.z + _loc7_.l;
               _loc25_ = _loc23_.r1;
               _loc25_.x = _loc24_.x - _loc7_.d;
               _loc25_.y = _loc24_.y - _loc7_.h;
               _loc25_.z = _loc24_.z - _loc7_.l;
               _loc25_ = _loc23_.r2;
               _loc25_.x = _loc24_.x - _loc8_.d;
               _loc25_.y = _loc24_.y - _loc8_.h;
               _loc25_.z = _loc24_.z - _loc8_.l;
               _loc23_.penetration = _loc17_;
            }
            _loc18_++;
         }
         if(_loc6_)
         {
            _loc9_.x = -_loc9_.x;
            _loc9_.y = -_loc9_.y;
            _loc9_.z = -_loc9_.z;
         }
         if(this.pcount > 4)
         {
            this.reducePoints();
         }
         _loc18_ = 0;
         while(_loc18_ < this.pcount)
         {
            _loc23_ = param5.points[_loc18_];
            _loc23_.copyFrom(this.tmpPoints[_loc18_]);
            _loc18_++;
         }
         param5.pcount = this.pcount;
         return true;
      }
      
      private function reducePoints() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:ContactPoint = null;
         var _loc4_:ContactPoint = null;
         var _loc5_:Number = NaN;
         var _loc6_:Vector3 = null;
         var _loc7_:Vector3 = null;
         var _loc8_:int = 0;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         while(this.pcount > 4)
         {
            _loc5_ = 10000000000;
            _loc6_ = (this.tmpPoints[int(this.pcount - 1)] as ContactPoint).pos;
            _loc1_ = 0;
            while(_loc1_ < this.pcount)
            {
               _loc7_ = (this.tmpPoints[_loc1_] as ContactPoint).pos;
               _loc9_ = _loc7_.x - _loc6_.x;
               _loc10_ = _loc7_.y - _loc6_.y;
               _loc11_ = _loc7_.z - _loc6_.z;
               _loc12_ = _loc9_ * _loc9_ + _loc10_ * _loc10_ + _loc11_ * _loc11_;
               if(_loc12_ < _loc5_)
               {
                  _loc5_ = _loc12_;
                  _loc2_ = _loc1_;
               }
               _loc6_ = _loc7_;
               _loc1_++;
            }
            _loc8_ = _loc2_ == 0 ? int(this.pcount - 1) : int(_loc2_ - 1);
            _loc3_ = this.tmpPoints[_loc8_];
            _loc4_ = this.tmpPoints[_loc2_];
            _loc6_ = _loc3_.pos;
            _loc7_ = _loc4_.pos;
            _loc7_.x = 0.5 * (_loc6_.x + _loc7_.x);
            _loc7_.y = 0.5 * (_loc6_.y + _loc7_.y);
            _loc7_.z = 0.5 * (_loc6_.z + _loc7_.z);
            _loc4_.penetration = 0.5 * (_loc3_.penetration + _loc4_.penetration);
            if(_loc2_ > 0)
            {
               _loc1_ = _loc2_;
               while(_loc1_ < this.pcount)
               {
                  this.tmpPoints[int(_loc1_ - 1)] = this.tmpPoints[_loc1_];
                  _loc1_++;
               }
               this.tmpPoints[int(this.pcount - 1)] = _loc3_;
            }
            --this.pcount;
         }
      }
      
      private function getPointBoxPenetration(param1:Vector3, param2:Vector3, param3:int, param4:Boolean) : Number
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
      
      private function clip(param1:Vector3, param2:int) : int
      {
         var _loc3_:int = 4;
         switch(param2)
         {
            case 0:
               _loc3_ = clipLowZ(-param1.z,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipHighZ(param1.z,_loc3_,this.points2,this.points1,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipLowY(-param1.y,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               return clipHighY(param1.y,_loc3_,this.points2,this.points1,this.epsilon);
               break;
            case 1:
               _loc3_ = clipLowZ(-param1.z,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipHighZ(param1.z,_loc3_,this.points2,this.points1,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipLowX(-param1.x,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               return clipHighX(param1.x,_loc3_,this.points2,this.points1,this.epsilon);
               break;
            case 2:
               _loc3_ = clipLowX(-param1.x,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipHighX(param1.x,_loc3_,this.points2,this.points1,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipLowY(-param1.y,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               return clipHighY(param1.y,_loc3_,this.points2,this.points1,this.epsilon);
               break;
            default:
               return 0;
         }
      }
      
      private function findEdgesIntersection(param1:CollisionBox, param2:CollisionBox, param3:Vector3, param4:int, param5:int, param6:Contact) : void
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
         var _loc13_:Number = param1.hs.x;
         var _loc14_:Number = param1.hs.y;
         var _loc15_:Number = param1.hs.z;
         var _loc16_:Number = param2.hs.x;
         var _loc17_:Number = param2.hs.y;
         var _loc18_:Number = param2.hs.z;
         if(param4 == 0)
         {
            _loc13_ = 0;
            _loc11_ = param1.hs.x;
         }
         else if(_loc9_.x * _loc7_.a + _loc9_.y * _loc7_.e + _loc9_.z * _loc7_.i > 0)
         {
            _loc13_ = -_loc13_;
         }
         if(param5 == 0)
         {
            _loc16_ = 0;
            _loc12_ = param2.hs.x;
         }
         else if(_loc9_.x * _loc8_.a + _loc9_.y * _loc8_.e + _loc9_.z * _loc8_.i < 0)
         {
            _loc16_ = -_loc16_;
         }
         if(param4 == 1)
         {
            _loc14_ = 0;
            _loc11_ = param1.hs.y;
         }
         else if(_loc9_.x * _loc7_.b + _loc9_.y * _loc7_.f + _loc9_.z * _loc7_.j > 0)
         {
            _loc14_ = -_loc14_;
         }
         if(param5 == 1)
         {
            _loc17_ = 0;
            _loc12_ = param2.hs.y;
         }
         else if(_loc9_.x * _loc8_.b + _loc9_.y * _loc8_.f + _loc9_.z * _loc8_.j < 0)
         {
            _loc17_ = -_loc17_;
         }
         if(param4 == 2)
         {
            _loc15_ = 0;
            _loc11_ = param1.hs.z;
         }
         else if(_loc9_.x * _loc7_.c + _loc9_.y * _loc7_.g + _loc9_.z * _loc7_.k > 0)
         {
            _loc15_ = -_loc15_;
         }
         if(param5 == 2)
         {
            _loc18_ = 0;
            _loc12_ = param2.hs.z;
         }
         else if(_loc9_.x * _loc8_.c + _loc9_.y * _loc8_.g + _loc9_.z * _loc8_.k < 0)
         {
            _loc18_ = -_loc18_;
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
         var _loc28_:Vector3 = _loc27_.pos;
         _loc27_.pos.x = 0.5 * (_loc19_ + this.axis10.x * _loc25_ + _loc16_ + this.axis20.x * _loc26_);
         _loc27_.pos.y = 0.5 * (_loc20_ + this.axis10.y * _loc25_ + _loc17_ + this.axis20.y * _loc26_);
         _loc27_.pos.z = 0.5 * (_loc21_ + this.axis10.z * _loc25_ + _loc18_ + this.axis20.z * _loc26_);
         var _loc29_:Vector3 = _loc27_.r1;
         _loc29_.x = _loc28_.x - _loc7_.d;
         _loc29_.y = _loc28_.y - _loc7_.h;
         _loc29_.z = _loc28_.z - _loc7_.l;
         _loc29_ = _loc27_.r2;
         _loc29_.x = _loc28_.x - _loc8_.d;
         _loc29_.y = _loc28_.y - _loc8_.h;
         _loc29_.z = _loc28_.z - _loc8_.l;
         _loc27_.penetration = this.minOverlap;
      }
      
      private function testMainAxis(param1:CollisionBox, param2:CollisionBox, param3:Vector3, param4:int, param5:Vector3) : Boolean
      {
         var _loc6_:Number = this.overlapOnAxis(param1,param2,param3,param5);
         if(_loc6_ < -this.epsilon)
         {
            return false;
         }
         if(_loc6_ + this.epsilon < this.minOverlap)
         {
            this.minOverlap = _loc6_;
            this.bestAxisIndex = param4;
         }
         return true;
      }
      
      private function testDerivedAxis(param1:CollisionBox, param2:CollisionBox, param3:Vector3, param4:Vector3, param5:int, param6:Vector3) : Boolean
      {
         this.axis.x = param3.y * param4.z - param3.z * param4.y;
         this.axis.y = param3.z * param4.x - param3.x * param4.z;
         this.axis.z = param3.x * param4.y - param3.y * param4.x;
         var _loc7_:Number = this.axis.x * this.axis.x + this.axis.y * this.axis.y + this.axis.z * this.axis.z;
         if(_loc7_ < 0.0001)
         {
            return true;
         }
         var _loc8_:Number = 1 / Math.sqrt(_loc7_);
         this.axis.x *= _loc8_;
         this.axis.y *= _loc8_;
         this.axis.z *= _loc8_;
         var _loc9_:Number = this.overlapOnAxis(param1,param2,this.axis,param6);
         if(_loc9_ < -this.epsilon)
         {
            return false;
         }
         if(_loc9_ + this.epsilon < this.minOverlap)
         {
            this.minOverlap = _loc9_;
            this.bestAxisIndex = param5;
         }
         return true;
      }
      
      public function overlapOnAxis(param1:CollisionBox, param2:CollisionBox, param3:Vector3, param4:Vector3) : Number
      {
         var _loc5_:Matrix4 = param1.transform;
         var _loc6_:Number = (_loc5_.a * param3.x + _loc5_.e * param3.y + _loc5_.i * param3.z) * param1.hs.x;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         var _loc7_:Number = _loc6_;
         _loc6_ = (_loc5_.b * param3.x + _loc5_.f * param3.y + _loc5_.j * param3.z) * param1.hs.y;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc6_ = (_loc5_.c * param3.x + _loc5_.g * param3.y + _loc5_.k * param3.z) * param1.hs.z;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc5_ = param2.transform;
         _loc6_ = (_loc5_.a * param3.x + _loc5_.e * param3.y + _loc5_.i * param3.z) * param2.hs.x;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc6_ = (_loc5_.b * param3.x + _loc5_.f * param3.y + _loc5_.j * param3.z) * param2.hs.y;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc6_ = (_loc5_.c * param3.x + _loc5_.g * param3.y + _loc5_.k * param3.z) * param2.hs.z;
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

import alternativa.math.Vector3;

class CollisionPointTmp
{
   
   public var pos:Vector3 = new Vector3();
   
   public var penetration:Number;
   
   public var feature1:int;
   
   public var feature2:int;
   
   public function CollisionPointTmp()
   {
      super();
   }
}
