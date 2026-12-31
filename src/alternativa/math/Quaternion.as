package alternativa.math
{
   import flash.geom.Vector3D;
   
   public class Quaternion
   {
      
      public static const IDENTITY:Quaternion = new Quaternion();
      
      private static var _q:Quaternion = new Quaternion();
      
      public var w:Number;
      
      public var x:Number;
      
      public var y:Number;
      
      public var z:Number;
      
      public function Quaternion(w:Number = 1, x:Number = 0, y:Number = 0, z:Number = 0)
      {
         super();
         this.w = w;
         this.x = x;
         this.y = y;
         this.z = z;
      }
      
      public static function multiply(q1:Quaternion, q2:Quaternion, result:Quaternion) : void
      {
         result.w = q1.w * q2.w - q1.x * q2.x - q1.y * q2.y - q1.z * q2.z;
         result.x = q1.w * q2.x + q1.x * q2.w + q1.y * q2.z - q1.z * q2.y;
         result.y = q1.w * q2.y + q1.y * q2.w + q1.z * q2.x - q1.x * q2.z;
         result.z = q1.w * q2.z + q1.z * q2.w + q1.x * q2.y - q1.y * q2.x;
      }
      
      public static function createFromAxisAngle(axis:Vector3, angle:Number) : Quaternion
      {
         var _loc3_:Quaternion = new Quaternion();
         _loc3_.setFromAxisAngle(axis,angle);
         return _loc3_;
      }
      
      public static function createFromAxisAngleComponents(x:Number, y:Number, z:Number, angle:Number) : Quaternion
      {
         var _loc5_:Quaternion = new Quaternion();
         _loc5_.setFromAxisAngleComponents(x,y,z,angle);
         return _loc5_;
      }
      
      public static function createFromEulerAnglesXYZ(x:Number, y:Number, z:Number) : Quaternion
      {
         var _loc4_:Quaternion = new Quaternion();
         _loc4_.setFromAxisAngleComponents(1,0,0,x);
         _q.setFromAxisAngleComponents(0,1,0,y);
         _loc4_.append(_q);
         _loc4_.normalize();
         _q.setFromAxisAngleComponents(0,0,1,z);
         _loc4_.append(_q);
         _loc4_.normalize();
         return _loc4_;
      }
      
      public function reset(w:Number = 1, x:Number = 0, y:Number = 0, z:Number = 0) : Quaternion
      {
         this.w = w;
         this.x = x;
         this.y = y;
         this.z = z;
         return this;
      }
      
      public function normalize() : Quaternion
      {
         var _loc1_:Number = this.w * this.w + this.x * this.x + this.y * this.y + this.z * this.z;
         if(_loc1_ == 0)
         {
            this.w = 1;
         }
         else
         {
            _loc1_ = 1 / Math.sqrt(_loc1_);
            this.w *= _loc1_;
            this.x *= _loc1_;
            this.y *= _loc1_;
            this.z *= _loc1_;
         }
         return this;
      }
      
      public function prepend(q:Quaternion) : Quaternion
      {
         var _loc2_:Number = this.w * q.w - this.x * q.x - this.y * q.y - this.z * q.z;
         var _loc3_:Number = this.w * q.x + this.x * q.w + this.y * q.z - this.z * q.y;
         var _loc4_:Number = this.w * q.y + this.y * q.w + this.z * q.x - this.x * q.z;
         var _loc5_:Number = this.w * q.z + this.z * q.w + this.x * q.y - this.y * q.x;
         this.w = _loc2_;
         this.x = _loc3_;
         this.y = _loc4_;
         this.z = _loc5_;
         return this;
      }
      
      public function append(q:Quaternion) : Quaternion
      {
         var _loc2_:Number = q.w * this.w - q.x * this.x - q.y * this.y - q.z * this.z;
         var _loc3_:Number = q.w * this.x + q.x * this.w + q.y * this.z - q.z * this.y;
         var _loc4_:Number = q.w * this.y + q.y * this.w + q.z * this.x - q.x * this.z;
         var _loc5_:Number = q.w * this.z + q.z * this.w + q.x * this.y - q.y * this.x;
         this.w = _loc2_;
         this.x = _loc3_;
         this.y = _loc4_;
         this.z = _loc5_;
         return this;
      }
      
      public function rotateByVector(v:Vector3) : Quaternion
      {
         var _loc2_:Number = -v.x * this.x - v.y * this.y - v.z * this.z;
         var _loc3_:Number = v.x * this.w + v.y * this.z - v.z * this.y;
         var _loc4_:Number = v.y * this.w + v.z * this.x - v.x * this.z;
         var _loc5_:Number = v.z * this.w + v.x * this.y - v.y * this.x;
         this.w = _loc2_;
         this.x = _loc3_;
         this.y = _loc4_;
         this.z = _loc5_;
         return this;
      }
      
      public function addScaledVector(v:Vector3, scale:Number) : Quaternion
      {
         var _loc3_:Number = v.x * scale;
         var _loc4_:Number = v.y * scale;
         var _loc5_:Number = v.z * scale;
         var _loc6_:Number = -this.x * _loc3_ - this.y * _loc4_ - this.z * _loc5_;
         var _loc7_:Number = _loc3_ * this.w + _loc4_ * this.z - _loc5_ * this.y;
         var _loc8_:Number = _loc4_ * this.w + _loc5_ * this.x - _loc3_ * this.z;
         var _loc9_:Number = _loc5_ * this.w + _loc3_ * this.y - _loc4_ * this.x;
         this.w += 0.5 * _loc6_;
         this.x += 0.5 * _loc7_;
         this.y += 0.5 * _loc8_;
         this.z += 0.5 * _loc9_;
         var _loc10_:Number = this.w * this.w + this.x * this.x + this.y * this.y + this.z * this.z;
         if(_loc10_ == 0)
         {
            this.w = 1;
         }
         else
         {
            _loc10_ = 1 / Math.sqrt(_loc10_);
            this.w *= _loc10_;
            this.x *= _loc10_;
            this.y *= _loc10_;
            this.z *= _loc10_;
         }
         return this;
      }
      
      public function toMatrix3(m:Matrix3) : Quaternion
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         _loc2_ = 2 * this.x * this.x;
         _loc3_ = 2 * this.y * this.y;
         _loc4_ = 2 * this.z * this.z;
         var _loc5_:Number = 2 * this.x * this.y;
         _loc6_ = 2 * this.y * this.z;
         _loc7_ = 2 * this.z * this.x;
         _loc8_ = 2 * this.w * this.x;
         var _loc9_:Number = 2 * this.w * this.y;
         var _loc10_:Number = 2 * this.w * this.z;
         m.a = 1 - _loc3_ - _loc4_;
         m.b = _loc5_ - _loc10_;
         m.c = _loc7_ + _loc9_;
         m.e = _loc5_ + _loc10_;
         m.f = 1 - _loc2_ - _loc4_;
         m.g = _loc6_ - _loc8_;
         m.i = _loc7_ - _loc9_;
         m.j = _loc6_ + _loc8_;
         m.k = 1 - _loc2_ - _loc3_;
         return this;
      }
      
      public function toMatrix4(m:Matrix4) : Quaternion
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc2_:Number = 2 * this.x * this.x;
         var _loc3_:Number = 2 * this.y * this.y;
         _loc4_ = 2 * this.z * this.z;
         _loc5_ = 2 * this.x * this.y;
         _loc6_ = 2 * this.y * this.z;
         var _loc7_:Number = 2 * this.z * this.x;
         _loc8_ = 2 * this.w * this.x;
         _loc9_ = 2 * this.w * this.y;
         var _loc10_:Number = 2 * this.w * this.z;
         m.a = 1 - _loc3_ - _loc4_;
         m.b = _loc5_ - _loc10_;
         m.c = _loc7_ + _loc9_;
         m.e = _loc5_ + _loc10_;
         m.f = 1 - _loc2_ - _loc4_;
         m.g = _loc6_ - _loc8_;
         m.i = _loc7_ - _loc9_;
         m.j = _loc6_ + _loc8_;
         m.k = 1 - _loc2_ - _loc3_;
         return this;
      }
      
      public function length() : Number
      {
         return Math.sqrt(this.w * this.w + this.x * this.x + this.y * this.y + this.z * this.z);
      }
      
      public function lengthSqr() : Number
      {
         return this.w * this.w + this.x * this.x + this.y * this.y + this.z * this.z;
      }
      
      public function setFromAxisAngle(axis:Vector3, angle:Number) : Quaternion
      {
         this.w = Math.cos(0.5 * angle);
         var _loc3_:Number = Math.sin(0.5 * angle) / Math.sqrt(axis.x * axis.x + axis.y * axis.y + axis.z * axis.z);
         this.x = axis.x * _loc3_;
         this.y = axis.y * _loc3_;
         this.z = axis.z * _loc3_;
         return this;
      }
      
      public function setFromAxisAngleComponents(x:Number, y:Number, z:Number, angle:Number) : Quaternion
      {
         this.w = Math.cos(0.5 * angle);
         var _loc5_:Number = Math.sin(0.5 * angle) / Math.sqrt(x * x + y * y + z * z);
         this.x = x * _loc5_;
         this.y = y * _loc5_;
         this.z = z * _loc5_;
         return this;
      }
      
      public function toAxisVector(v:Vector3 = null) : Vector3
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(this.w < -1 || this.w > 1)
         {
            this.normalize();
         }
         if(v == null)
         {
            v = new Vector3();
         }
         if(this.w > -1 && this.w < 1)
         {
            if(this.w == 0)
            {
               v.x = this.x;
               v.y = this.y;
               v.z = this.z;
            }
            else
            {
               _loc2_ = 2 * Math.acos(this.w);
               _loc3_ = 1 / Math.sqrt(1 - this.w * this.w);
               v.x = this.x * _loc3_ * _loc2_;
               v.y = this.y * _loc3_ * _loc2_;
               v.z = this.z * _loc3_ * _loc2_;
            }
         }
         else
         {
            v.x = 0;
            v.y = 0;
            v.z = 0;
         }
         return v;
      }
      
      public function getEulerAngles(angles:Vector3) : Vector3
      {
         var _loc2_:Number = 2 * this.x * this.x;
         var _loc3_:Number = 2 * this.y * this.y;
         var _loc4_:Number = 2 * this.z * this.z;
         var _loc5_:Number = 2 * this.x * this.y;
         var _loc6_:Number = 2 * this.y * this.z;
         var _loc7_:Number = 2 * this.z * this.x;
         var _loc8_:Number = 2 * this.w * this.x;
         var _loc9_:Number = 2 * this.w * this.y;
         var _loc10_:Number = 2 * this.w * this.z;
         var _loc11_:Number = 1 - _loc3_ - _loc4_;
         var _loc12_:Number = _loc5_ - _loc10_;
         var _loc13_:Number = _loc5_ + _loc10_;
         var _loc14_:Number = 1 - _loc2_ - _loc4_;
         var _loc15_:Number = _loc7_ - _loc9_;
         var _loc16_:Number = _loc6_ + _loc8_;
         var _loc17_:Number = 1 - _loc2_ - _loc3_;
         if(-1 < _loc15_ && _loc15_ < 1)
         {
            if(angles == null)
            {
               angles = new Vector3(Math.atan2(_loc16_,_loc17_),-Math.asin(_loc15_),Math.atan2(_loc13_,_loc11_));
            }
            else
            {
               angles.x = Math.atan2(_loc16_,_loc17_);
               angles.y = -Math.asin(_loc15_);
               angles.z = Math.atan2(_loc13_,_loc11_);
            }
         }
         else if(angles == null)
         {
            angles = new Vector3(0,0.5 * (_loc15_ <= -1 ? Math.PI : -Math.PI),Math.atan2(-_loc12_,_loc14_));
         }
         else
         {
            angles.x = 0;
            angles.y = _loc15_ <= -1 ? Math.PI : -Math.PI;
            angles.y *= 0.5;
            angles.z = Math.atan2(-_loc12_,_loc14_);
         }
         return angles;
      }
      
      public function setFromEulerAnglesXYZ(x:Number, y:Number, z:Number) : void
      {
         this.setFromAxisAngleComponents(1,0,0,x);
         _q.setFromAxisAngleComponents(0,1,0,y);
         this.append(_q);
         this.normalize();
         _q.setFromAxisAngleComponents(0,0,1,z);
         this.append(_q);
         this.normalize();
      }
      
      public function conjugate() : void
      {
         this.x = -this.x;
         this.y = -this.y;
         this.z = -this.z;
      }
      
      public function nlerp(q1:Quaternion, q2:Quaternion, t:Number) : Quaternion
      {
         var _loc4_:Number = 1 - t;
         this.w = q1.w * _loc4_ + q2.w * t;
         this.x = q1.x * _loc4_ + q2.x * t;
         this.y = q1.y * _loc4_ + q2.y * t;
         this.z = q1.z * _loc4_ + q2.z * t;
         _loc4_ = this.w * this.w + this.x * this.x + this.y * this.y + this.z * this.z;
         if(_loc4_ == 0)
         {
            this.w = 1;
         }
         else
         {
            _loc4_ = 1 / Math.sqrt(_loc4_);
            this.w *= _loc4_;
            this.x *= _loc4_;
            this.y *= _loc4_;
            this.z *= _loc4_;
         }
         return this;
      }
      
      public function subtract(q:Quaternion) : Quaternion
      {
         this.w -= q.w;
         this.x -= q.x;
         this.y -= q.y;
         this.z -= q.z;
         return this;
      }
      
      public function diff(q1:Quaternion, q2:Quaternion) : Quaternion
      {
         this.w = q2.w - q1.w;
         this.x = q2.x - q1.x;
         this.y = q2.y - q1.y;
         this.z = q2.z - q1.z;
         return this;
      }
      
      public function copy(q:Quaternion) : Quaternion
      {
         this.w = q.w;
         this.x = q.x;
         this.y = q.y;
         this.z = q.z;
         return this;
      }
      
      public function toVector3D(result:Vector3D) : Vector3D
      {
         result.x = this.x;
         result.y = this.y;
         result.z = this.z;
         result.w = this.w;
         return result;
      }
      
      public function clone() : Quaternion
      {
         return new Quaternion(this.w,this.x,this.y,this.z);
      }
      
      public function toString() : String
      {
         return "[" + this.w + ", " + this.x + ", " + this.y + ", " + this.z + "]";
      }
      
      public function slerp(a:Quaternion, b:Quaternion, t:Number) : Quaternion
      {
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc4_:Number = 1;
         var _loc5_:Number = a.w * b.w + a.x * b.x + a.y * b.y + a.z * b.z;
         if(_loc5_ < 0)
         {
            _loc5_ = -_loc5_;
            _loc4_ = -1;
         }
         if(1 - _loc5_ < 0.001)
         {
            _loc6_ = 1 - t;
            _loc7_ = t * _loc4_;
            this.w = a.w * _loc6_ + b.w * _loc7_;
            this.x = a.x * _loc6_ + b.x * _loc7_;
            this.y = a.y * _loc6_ + b.y * _loc7_;
            this.z = a.z * _loc6_ + b.z * _loc7_;
            this.normalize();
         }
         else
         {
            _loc8_ = Math.acos(_loc5_);
            _loc9_ = Math.sin(_loc8_);
            _loc10_ = Math.sin((1 - t) * _loc8_) / _loc9_;
            _loc11_ = Math.sin(t * _loc8_) / _loc9_ * _loc4_;
            this.w = a.w * _loc10_ + b.w * _loc11_;
            this.x = a.x * _loc10_ + b.x * _loc11_;
            this.y = a.y * _loc10_ + b.y * _loc11_;
            this.z = a.z * _loc10_ + b.z * _loc11_;
         }
         return this;
      }
   }
}

