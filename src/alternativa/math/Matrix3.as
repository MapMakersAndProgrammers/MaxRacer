package alternativa.math
{
   import flash.geom.Vector3D;
   
   public class Matrix3
   {
      
      public static const ZERO:Matrix3 = new Matrix3(0,0,0,0,0,0,0,0,0);
      
      public static const IDENTITY:Matrix3 = new Matrix3();
      
      public var a:Number;
      
      public var b:Number;
      
      public var c:Number;
      
      public var e:Number;
      
      public var f:Number;
      
      public var g:Number;
      
      public var i:Number;
      
      public var j:Number;
      
      public var k:Number;
      
      public function Matrix3(a:Number = 1, b:Number = 0, c:Number = 0, e:Number = 0, f:Number = 1, g:Number = 0, i:Number = 0, j:Number = 0, k:Number = 1)
      {
         super();
         this.a = a;
         this.b = b;
         this.c = c;
         this.e = e;
         this.f = f;
         this.g = g;
         this.i = i;
         this.j = j;
         this.k = k;
      }
      
      public function toIdentity() : Matrix3
      {
         this.a = this.f = this.k = 1;
         this.b = this.c = this.e = this.g = this.i = this.j = 0;
         return this;
      }
      
      public function invert() : Matrix3
      {
         var _loc1_:Number = this.a;
         var _loc2_:Number = this.b;
         var _loc3_:Number = this.c;
         var _loc4_:Number = this.e;
         var _loc5_:Number = this.f;
         var _loc6_:Number = this.g;
         var _loc7_:Number = this.i;
         var _loc8_:Number = this.j;
         var _loc9_:Number = this.k;
         var _loc10_:Number = 1 / (-_loc3_ * _loc5_ * _loc7_ + _loc2_ * _loc6_ * _loc7_ + _loc3_ * _loc4_ * _loc8_ - _loc1_ * _loc6_ * _loc8_ - _loc2_ * _loc4_ * _loc9_ + _loc1_ * _loc5_ * _loc9_);
         this.a = (_loc5_ * _loc9_ - _loc6_ * _loc8_) * _loc10_;
         this.b = (_loc3_ * _loc8_ - _loc2_ * _loc9_) * _loc10_;
         this.c = (_loc2_ * _loc6_ - _loc3_ * _loc5_) * _loc10_;
         this.e = (_loc6_ * _loc7_ - _loc4_ * _loc9_) * _loc10_;
         this.f = (_loc1_ * _loc9_ - _loc3_ * _loc7_) * _loc10_;
         this.g = (_loc3_ * _loc4_ - _loc1_ * _loc6_) * _loc10_;
         this.i = (_loc4_ * _loc8_ - _loc5_ * _loc7_) * _loc10_;
         this.j = (_loc2_ * _loc7_ - _loc1_ * _loc8_) * _loc10_;
         this.k = (_loc1_ * _loc5_ - _loc2_ * _loc4_) * _loc10_;
         return this;
      }
      
      public function append(m:Matrix3) : Matrix3
      {
         var _loc2_:Number = this.a;
         var _loc3_:Number = this.b;
         var _loc4_:Number = this.c;
         var _loc5_:Number = this.e;
         var _loc6_:Number = this.f;
         var _loc7_:Number = this.g;
         var _loc8_:Number = this.i;
         var _loc9_:Number = this.j;
         var _loc10_:Number = this.k;
         this.a = m.a * _loc2_ + m.b * _loc5_ + m.c * _loc8_;
         this.b = m.a * _loc3_ + m.b * _loc6_ + m.c * _loc9_;
         this.c = m.a * _loc4_ + m.b * _loc7_ + m.c * _loc10_;
         this.e = m.e * _loc2_ + m.f * _loc5_ + m.g * _loc8_;
         this.f = m.e * _loc3_ + m.f * _loc6_ + m.g * _loc9_;
         this.g = m.e * _loc4_ + m.f * _loc7_ + m.g * _loc10_;
         this.i = m.i * _loc2_ + m.j * _loc5_ + m.k * _loc8_;
         this.j = m.i * _loc3_ + m.j * _loc6_ + m.k * _loc9_;
         this.k = m.i * _loc4_ + m.j * _loc7_ + m.k * _loc10_;
         return this;
      }
      
      public function prepend(m:Matrix3) : Matrix3
      {
         var _loc2_:Number = this.a;
         var _loc3_:Number = this.b;
         var _loc4_:Number = this.c;
         var _loc5_:Number = this.e;
         var _loc6_:Number = this.f;
         var _loc7_:Number = this.g;
         var _loc8_:Number = this.i;
         var _loc9_:Number = this.j;
         var _loc10_:Number = this.k;
         this.a = _loc2_ * m.a + _loc3_ * m.e + _loc4_ * m.i;
         this.b = _loc2_ * m.b + _loc3_ * m.f + _loc4_ * m.j;
         this.c = _loc2_ * m.c + _loc3_ * m.g + _loc4_ * m.k;
         this.e = _loc5_ * m.a + _loc6_ * m.e + _loc7_ * m.i;
         this.f = _loc5_ * m.b + _loc6_ * m.f + _loc7_ * m.j;
         this.g = _loc5_ * m.c + _loc6_ * m.g + _loc7_ * m.k;
         this.i = _loc8_ * m.a + _loc9_ * m.e + _loc10_ * m.i;
         this.j = _loc8_ * m.b + _loc9_ * m.f + _loc10_ * m.j;
         this.k = _loc8_ * m.c + _loc9_ * m.g + _loc10_ * m.k;
         return this;
      }
      
      public function prependTransposed(m:Matrix3) : Matrix3
      {
         var _loc2_:Number = this.a;
         var _loc3_:Number = this.b;
         var _loc4_:Number = this.c;
         var _loc5_:Number = this.e;
         var _loc6_:Number = this.f;
         var _loc7_:Number = this.g;
         var _loc8_:Number = this.i;
         var _loc9_:Number = this.j;
         var _loc10_:Number = this.k;
         this.a = _loc2_ * m.a + _loc3_ * m.b + _loc4_ * m.c;
         this.b = _loc2_ * m.e + _loc3_ * m.f + _loc4_ * m.g;
         this.c = _loc2_ * m.i + _loc3_ * m.j + _loc4_ * m.k;
         this.e = _loc5_ * m.a + _loc6_ * m.b + _loc7_ * m.c;
         this.f = _loc5_ * m.e + _loc6_ * m.f + _loc7_ * m.g;
         this.g = _loc5_ * m.i + _loc6_ * m.j + _loc7_ * m.k;
         this.i = _loc8_ * m.a + _loc9_ * m.b + _loc10_ * m.c;
         this.j = _loc8_ * m.e + _loc9_ * m.f + _loc10_ * m.g;
         this.k = _loc8_ * m.i + _loc9_ * m.j + _loc10_ * m.k;
         return this;
      }
      
      public function add(m:Matrix3) : Matrix3
      {
         this.a += m.a;
         this.b += m.b;
         this.c += m.c;
         this.e += m.e;
         this.f += m.f;
         this.g += m.g;
         this.i += m.i;
         this.j += m.j;
         this.k += m.k;
         return this;
      }
      
      public function subtract(m:Matrix3) : Matrix3
      {
         this.a -= m.a;
         this.b -= m.b;
         this.c -= m.c;
         this.e -= m.e;
         this.f -= m.f;
         this.g -= m.g;
         this.i -= m.i;
         this.j -= m.j;
         this.k -= m.k;
         return this;
      }
      
      public function transpose() : Matrix3
      {
         var _loc1_:Number = this.b;
         this.b = this.e;
         this.e = _loc1_;
         _loc1_ = this.c;
         this.c = this.i;
         this.i = _loc1_;
         _loc1_ = this.g;
         this.g = this.j;
         this.j = _loc1_;
         return this;
      }
      
      public function transformVector(vin:Vector3, vout:Vector3) : void
      {
         vout.x = this.a * vin.x + this.b * vin.y + this.c * vin.z;
         vout.y = this.e * vin.x + this.f * vin.y + this.g * vin.z;
         vout.z = this.i * vin.x + this.j * vin.y + this.k * vin.z;
      }
      
      public function transformVectorTransposed(vin:Vector3, vout:Vector3) : void
      {
         vout.x = this.a * vin.x + this.e * vin.y + this.i * vin.z;
         vout.y = this.b * vin.x + this.f * vin.y + this.j * vin.z;
         vout.z = this.c * vin.x + this.g * vin.y + this.k * vin.z;
      }
      
      public function transformVector3To3D(vin:Vector3, vout:Vector3D) : void
      {
         vout.x = this.a * vin.x + this.b * vin.y + this.c * vin.z;
         vout.y = this.e * vin.x + this.f * vin.y + this.g * vin.z;
         vout.z = this.i * vin.x + this.j * vin.y + this.k * vin.z;
      }
      
      public function createSkewSymmetric(v:Vector3) : Matrix3
      {
         this.a = this.f = this.k = 0;
         this.b = -v.z;
         this.c = v.y;
         this.e = v.z;
         this.g = -v.x;
         this.i = -v.y;
         this.j = v.x;
         return this;
      }
      
      public function copy(m:Matrix3) : Matrix3
      {
         this.a = m.a;
         this.b = m.b;
         this.c = m.c;
         this.e = m.e;
         this.f = m.f;
         this.g = m.g;
         this.i = m.i;
         this.j = m.j;
         this.k = m.k;
         return this;
      }
      
      public function setRotationMatrix(rx:Number, ry:Number, rz:Number) : void
      {
         var _loc4_:Number = Math.cos(rx);
         var _loc5_:Number = Math.sin(rx);
         var _loc6_:Number = Math.cos(ry);
         var _loc7_:Number = Math.sin(ry);
         var _loc8_:Number = Math.cos(rz);
         var _loc9_:Number = Math.sin(rz);
         var _loc10_:Number = _loc8_ * _loc7_;
         var _loc11_:Number = _loc9_ * _loc7_;
         this.a = _loc8_ * _loc6_;
         this.b = _loc10_ * _loc5_ - _loc9_ * _loc4_;
         this.c = _loc10_ * _loc4_ + _loc9_ * _loc5_;
         this.e = _loc9_ * _loc6_;
         this.f = _loc11_ * _loc5_ + _loc8_ * _loc4_;
         this.g = _loc11_ * _loc4_ - _loc8_ * _loc5_;
         this.i = -_loc7_;
         this.j = _loc6_ * _loc5_;
         this.k = _loc6_ * _loc4_;
      }
      
      public function fromAxisAngle(axis:Vector3, angle:Number) : void
      {
         var _loc3_:Number = Math.cos(angle);
         var _loc4_:Number = Math.sin(angle);
         var _loc5_:Number = 1 - _loc3_;
         var _loc6_:Number = axis.x;
         var _loc7_:Number = axis.y;
         var _loc8_:Number = axis.z;
         this.a = _loc5_ * _loc6_ * _loc6_ + _loc3_;
         this.b = _loc5_ * _loc6_ * _loc7_ - _loc8_ * _loc4_;
         this.c = _loc5_ * _loc6_ * _loc8_ + _loc7_ * _loc4_;
         this.e = _loc5_ * _loc6_ * _loc7_ + _loc8_ * _loc4_;
         this.f = _loc5_ * _loc7_ * _loc7_ + _loc3_;
         this.g = _loc5_ * _loc7_ * _loc8_ - _loc6_ * _loc4_;
         this.i = _loc5_ * _loc6_ * _loc8_ - _loc7_ * _loc4_;
         this.j = _loc5_ * _loc7_ * _loc8_ + _loc6_ * _loc4_;
         this.k = _loc5_ * _loc8_ * _loc8_ + _loc3_;
      }
      
      public function clone() : Matrix3
      {
         return new Matrix3(this.a,this.b,this.c,this.e,this.f,this.g,this.i,this.j,this.k);
      }
      
      public function toString() : String
      {
         return "[Matrix3 (" + this.a + ", " + this.b + ", " + this.c + "), (" + this.e + ", " + this.f + ", " + this.g + "), (" + this.i + ", " + this.j + ", " + this.k + ")]";
      }
      
      public function getEulerAngles(angles:Vector3) : void
      {
         if(-1 < this.i && this.i < 1)
         {
            angles.x = Math.atan2(this.j,this.k);
            angles.y = -Math.asin(this.i);
            angles.z = Math.atan2(this.e,this.a);
         }
         else
         {
            angles.x = 0;
            angles.y = this.i <= -1 ? Math.PI : -Math.PI;
            angles.y *= 0.5;
            angles.z = Math.atan2(-this.b,this.f);
         }
      }
   }
}

