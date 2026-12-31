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
      
      private var epsilon:Number = 0.001;
      
      private var vectorToBox:Vector3 = new Vector3();
      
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
      
      override public function getContact(prim1:CollisionPrimitive, prim2:CollisionPrimitive, contact:Contact) : Boolean
      {
         var _loc5_:CollisionRect = null;
         if(!this.haveCollision(prim1,prim2))
         {
            return false;
         }
         var _loc4_:CollisionBox = prim1 as CollisionBox;
         if(_loc4_ == null)
         {
            _loc4_ = prim2 as CollisionBox;
            _loc5_ = prim1 as CollisionRect;
         }
         else
         {
            _loc5_ = prim2 as CollisionRect;
         }
         if(this.bestAxisIndex < 4)
         {
            if(!this.findFaceContactPoints(_loc4_,_loc5_,this.vectorToBox,this.bestAxisIndex,contact))
            {
               return false;
            }
         }
         else
         {
            this.bestAxisIndex -= 4;
            if(!this.findEdgesIntersection(_loc4_,_loc5_,this.vectorToBox,int(this.bestAxisIndex / 2),this.bestAxisIndex % 2,contact))
            {
               return false;
            }
         }
         contact.body1 = _loc4_.body;
         contact.body2 = _loc5_.body;
         if(_loc5_.transform.k > 0.99999)
         {
            contact.normal.x = 0;
            contact.normal.y = 0;
            contact.normal.z = 1;
         }
         return true;
      }
      
      override public function haveCollision(prim1:CollisionPrimitive, prim2:CollisionPrimitive) : Boolean
      {
         var _loc3_:CollisionBox = null;
         var _loc4_:CollisionRect = null;
         var _loc6_:Matrix4 = null;
         this.minOverlap = 10000000000;
         _loc3_ = prim1 as CollisionBox;
         if(_loc3_ == null)
         {
            _loc3_ = prim2 as CollisionBox;
            _loc4_ = prim1 as CollisionRect;
         }
         else
         {
            _loc4_ = prim2 as CollisionRect;
         }
         var _loc5_:Matrix4 = _loc3_.transform;
         _loc6_ = _loc4_.transform;
         this.vectorToBox.x = _loc5_.d - _loc6_.d;
         this.vectorToBox.y = _loc5_.h - _loc6_.h;
         this.vectorToBox.z = _loc5_.l - _loc6_.l;
         _loc6_.getAxis(2,this.axis22);
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis22,0,this.vectorToBox))
         {
            return false;
         }
         _loc5_.getAxis(0,this.axis10);
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis10,1,this.vectorToBox))
         {
            return false;
         }
         _loc5_.getAxis(1,this.axis11);
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis11,2,this.vectorToBox))
         {
            return false;
         }
         _loc5_.getAxis(2,this.axis12);
         if(!this.testMainAxis(_loc3_,_loc4_,this.axis12,3,this.vectorToBox))
         {
            return false;
         }
         _loc6_.getAxis(0,this.axis20);
         _loc6_.getAxis(1,this.axis21);
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis10,this.axis20,4,this.vectorToBox))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis10,this.axis21,5,this.vectorToBox))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis11,this.axis20,6,this.vectorToBox))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis11,this.axis21,7,this.vectorToBox))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis12,this.axis20,8,this.vectorToBox))
         {
            return false;
         }
         if(!this.testDerivedAxis(_loc3_,_loc4_,this.axis12,this.axis21,9,this.vectorToBox))
         {
            return false;
         }
         return true;
      }
      
      private function findFaceContactPoints(box:CollisionBox, rect:CollisionRect, vectorToBox:Vector3, faceAxisIdx:int, contact:Contact) : Boolean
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
         _loc10_ = box.transform;
         _loc11_ = rect.transform;
         _loc12_ = contact.normal;
         if(faceAxisIdx == 0)
         {
            _loc12_.x = _loc11_.c;
            _loc12_.y = _loc11_.g;
            _loc12_.z = _loc11_.k;
            _loc15_ = 0;
            _loc17_ = 0;
            _loc18_ = 0;
            while(_loc18_ < 3)
            {
               _loc10_.getAxis(_loc18_,this.axis);
               _loc19_ = this.axis.x * _loc12_.x + this.axis.y * _loc12_.y + this.axis.z * _loc12_.z;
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
            if((_loc14_ & box.excludedFaces) != 0)
            {
               return false;
            }
            _loc10_.getAxis(_loc15_,this.axis);
            getFaceVertsByAxis(box.hs,_loc15_,_loc13_,this.points1);
            _loc10_.transformPointsN(this.points1,this.points2,4);
            _loc11_.transformPointsTransposedN(this.points2,this.points1,4);
            _loc6_ = this.clipByRect(rect.hs);
            contact.pcount = 0;
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc8_ = this.points1[_loc7_];
               if(_loc8_.z < this.epsilon)
               {
                  _loc9_ = contact.points[contact.pcount++];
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
            faceAxisIdx--;
            _loc10_.getAxis(faceAxisIdx,_loc12_);
            _loc13_ = _loc12_.x * vectorToBox.x + _loc12_.y * vectorToBox.y + _loc12_.z * vectorToBox.z > 0;
            _loc14_ = 1 << (faceAxisIdx << 1);
            if(_loc13_)
            {
               _loc14_ <<= 1;
            }
            if((_loc14_ & box.excludedFaces) != 0)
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
            getFaceVertsByAxis(rect.hs,2,false,this.points1);
            _loc11_.transformPointsN(this.points1,this.points2,4);
            _loc10_.transformPointsTransposedN(this.points2,this.points1,4);
            _loc6_ = this.clipByBox(box.hs,faceAxisIdx);
            contact.pcount = 0;
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc8_ = this.points1[_loc7_];
               _loc22_ = this.getPointBoxPenetration(box.hs,_loc8_,faceAxisIdx,_loc13_);
               if(_loc22_ > -this.epsilon)
               {
                  _loc9_ = contact.points[contact.pcount++];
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
      
      private function getPointBoxPenetration(hs:Vector3, p:Vector3, faceAxisIdx:int, reverse:Boolean) : Number
      {
         switch(faceAxisIdx)
         {
            case 0:
               if(reverse)
               {
                  return p.x + hs.x;
               }
               return hs.x - p.x;
               break;
            case 1:
               if(reverse)
               {
                  return p.y + hs.y;
               }
               return hs.y - p.y;
               break;
            case 2:
               if(reverse)
               {
                  return p.z + hs.z;
               }
               return hs.z - p.z;
               break;
            default:
               return 0;
         }
      }
      
      private function clipByBox(hs:Vector3, faceAxisIdx:int) : int
      {
         var _loc3_:int = 4;
         switch(faceAxisIdx)
         {
            case 0:
               _loc3_ = clipLowZ(-hs.z,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipHighZ(hs.z,_loc3_,this.points2,this.points1,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipLowY(-hs.y,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               return clipHighY(hs.y,_loc3_,this.points2,this.points1,this.epsilon);
               break;
            case 1:
               _loc3_ = clipLowZ(-hs.z,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipHighZ(hs.z,_loc3_,this.points2,this.points1,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipLowX(-hs.x,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               return clipHighX(hs.x,_loc3_,this.points2,this.points1,this.epsilon);
               break;
            case 2:
               _loc3_ = clipLowX(-hs.x,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipHighX(hs.x,_loc3_,this.points2,this.points1,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               _loc3_ = clipLowY(-hs.y,_loc3_,this.points1,this.points2,this.epsilon);
               if(_loc3_ == 0)
               {
                  return 0;
               }
               return clipHighY(hs.y,_loc3_,this.points2,this.points1,this.epsilon);
               break;
            default:
               return 0;
         }
      }
      
      private function clipByRect(hs:Vector3) : int
      {
         var _loc2_:int = 4;
         _loc2_ = clipLowX(-hs.x,_loc2_,this.points1,this.points2,this.epsilon);
         if(_loc2_ == 0)
         {
            return 0;
         }
         _loc2_ = clipHighX(hs.x,_loc2_,this.points2,this.points1,this.epsilon);
         if(_loc2_ == 0)
         {
            return 0;
         }
         _loc2_ = clipLowY(-hs.y,_loc2_,this.points1,this.points2,this.epsilon);
         if(_loc2_ == 0)
         {
            return 0;
         }
         return clipHighY(hs.y,_loc2_,this.points2,this.points1,this.epsilon);
      }
      
      private function findEdgesIntersection(box:CollisionBox, rect:CollisionRect, vectorToBox:Vector3, axisIdx1:int, axisIdx2:int, contact:Contact) : Boolean
      {
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc7_:Matrix4 = box.transform;
         var _loc8_:Matrix4 = rect.transform;
         _loc7_.getAxis(axisIdx1,this.axis10);
         _loc8_.getAxis(axisIdx2,this.axis20);
         var _loc9_:Vector3 = contact.normal;
         _loc9_.x = this.axis10.y * this.axis20.z - this.axis10.z * this.axis20.y;
         _loc9_.y = this.axis10.z * this.axis20.x - this.axis10.x * this.axis20.z;
         _loc9_.z = this.axis10.x * this.axis20.y - this.axis10.y * this.axis20.x;
         var _loc10_:Number = 1 / Math.sqrt(_loc9_.x * _loc9_.x + _loc9_.y * _loc9_.y + _loc9_.z * _loc9_.z);
         _loc9_.x *= _loc10_;
         _loc9_.y *= _loc10_;
         _loc9_.z *= _loc10_;
         if(_loc9_.x * vectorToBox.x + _loc9_.y * vectorToBox.y + _loc9_.z * vectorToBox.z < 0)
         {
            _loc9_.x = -_loc9_.x;
            _loc9_.y = -_loc9_.y;
            _loc9_.z = -_loc9_.z;
         }
         var _loc13_:Number = box.hs.x;
         var _loc14_:Number = box.hs.y;
         var _loc15_:Number = box.hs.z;
         var _loc16_:Number = rect.hs.x;
         var _loc17_:Number = rect.hs.y;
         var _loc18_:Number = rect.hs.z;
         if(axisIdx1 == 0)
         {
            _loc13_ = 0;
            _loc11_ = box.hs.x;
         }
         else if(_loc7_.a * _loc9_.x + _loc7_.e * _loc9_.y + _loc7_.i * _loc9_.z > 0)
         {
            _loc13_ = -_loc13_;
            if((box.excludedFaces & 2) != 0)
            {
               return false;
            }
         }
         else if((box.excludedFaces & 1) != 0)
         {
            return false;
         }
         if(axisIdx2 == 0)
         {
            _loc16_ = 0;
            _loc12_ = rect.hs.x;
         }
         else if(_loc8_.a * _loc9_.x + _loc8_.e * _loc9_.y + _loc8_.i * _loc9_.z < 0)
         {
            _loc16_ = -_loc16_;
         }
         if(axisIdx1 == 1)
         {
            _loc14_ = 0;
            _loc11_ = box.hs.y;
         }
         else if(_loc7_.b * _loc9_.x + _loc7_.f * _loc9_.y + _loc7_.j * _loc9_.z > 0)
         {
            _loc14_ = -_loc14_;
            if((box.excludedFaces & 8) != 0)
            {
               return false;
            }
         }
         else if((box.excludedFaces & 4) != 0)
         {
            return false;
         }
         if(axisIdx2 == 1)
         {
            _loc17_ = 0;
            _loc12_ = rect.hs.y;
         }
         else if(_loc8_.b * _loc9_.x + _loc8_.f * _loc9_.y + _loc8_.j * _loc9_.z < 0)
         {
            _loc17_ = -_loc17_;
         }
         if(axisIdx1 == 2)
         {
            _loc15_ = 0;
            _loc11_ = box.hs.z;
         }
         else if(_loc7_.c * _loc9_.x + _loc7_.g * _loc9_.y + _loc7_.k * _loc9_.z > 0)
         {
            _loc15_ = -_loc15_;
            if((box.excludedFaces & 0x20) != 0)
            {
               return false;
            }
         }
         else if((box.excludedFaces & 0x10) != 0)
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
         contact.pcount = 1;
         var _loc27_:ContactPoint = contact.points[0];
         _loc27_.penetration = this.minOverlap;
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
      
      private function testMainAxis(box:CollisionBox, rect:CollisionRect, axis:Vector3, axisIndex:int, vectorToBox:Vector3) : Boolean
      {
         var _loc6_:Number = this.overlapOnAxis(box,rect,axis,vectorToBox);
         if(_loc6_ < -this.epsilon)
         {
            return false;
         }
         if(_loc6_ + this.epsilon < this.minOverlap)
         {
            this.minOverlap = _loc6_;
            this.bestAxisIndex = axisIndex;
         }
         return true;
      }
      
      private function testDerivedAxis(box:CollisionBox, rect:CollisionRect, axis1:Vector3, axis2:Vector3, axisIndex:int, vectorToBox:Vector3) : Boolean
      {
         this.axis.x = axis1.y * axis2.z - axis1.z * axis2.y;
         this.axis.y = axis1.z * axis2.x - axis1.x * axis2.z;
         this.axis.z = axis1.x * axis2.y - axis1.y * axis2.x;
         var _loc7_:Number = this.axis.x * this.axis.x + this.axis.y * this.axis.y + this.axis.z * this.axis.z;
         if(_loc7_ < 0.0001)
         {
            return true;
         }
         var _loc8_:Number = 1 / Math.sqrt(_loc7_);
         this.axis.x *= _loc8_;
         this.axis.y *= _loc8_;
         this.axis.z *= _loc8_;
         var _loc9_:Number = this.overlapOnAxis(box,rect,this.axis,vectorToBox);
         if(_loc9_ < -this.epsilon)
         {
            return false;
         }
         if(_loc9_ + this.epsilon < this.minOverlap)
         {
            this.minOverlap = _loc9_;
            this.bestAxisIndex = axisIndex;
         }
         return true;
      }
      
      public function overlapOnAxis(box:CollisionBox, rect:CollisionRect, axis:Vector3, vectorToBox:Vector3) : Number
      {
         var _loc5_:Matrix4 = box.transform;
         var _loc6_:Number = (_loc5_.a * axis.x + _loc5_.e * axis.y + _loc5_.i * axis.z) * box.hs.x;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         var _loc7_:Number = _loc6_;
         _loc6_ = (_loc5_.b * axis.x + _loc5_.f * axis.y + _loc5_.j * axis.z) * box.hs.y;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc6_ = (_loc5_.c * axis.x + _loc5_.g * axis.y + _loc5_.k * axis.z) * box.hs.z;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc5_ = rect.transform;
         _loc6_ = (_loc5_.a * axis.x + _loc5_.e * axis.y + _loc5_.i * axis.z) * rect.hs.x;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc6_ = (_loc5_.b * axis.x + _loc5_.f * axis.y + _loc5_.j * axis.z) * rect.hs.y;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         _loc7_ += _loc6_;
         _loc6_ = vectorToBox.x * axis.x + vectorToBox.y * axis.y + vectorToBox.z * axis.z;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         return _loc7_ - _loc6_;
      }
   }
}

