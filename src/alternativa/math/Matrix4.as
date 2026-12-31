package alternativa.math
{
   public class Matrix4
   {
      
      public static const IDENTITY:Matrix4 = new Matrix4();
      
      public var a:Number;
      
      public var b:Number;
      
      public var c:Number;
      
      public var d:Number;
      
      public var e:Number;
      
      public var f:Number;
      
      public var g:Number;
      
      public var h:Number;
      
      public var i:Number;
      
      public var j:Number;
      
      public var k:Number;
      
      public var l:Number;
      
      public function Matrix4(a:Number = 1, b:Number = 0, c:Number = 0, d:Number = 0, e:Number = 0, f:Number = 1, g:Number = 0, h:Number = 0, i:Number = 0, j:Number = 0, k:Number = 1, l:Number = 0)
      {
         super();
         this.a = a;
         this.b = b;
         this.c = c;
         this.d = d;
         this.e = e;
         this.f = f;
         this.g = g;
         this.h = h;
         this.i = i;
         this.j = j;
         this.k = k;
         this.l = l;
      }
      
      public function toIdentity() : Matrix4
      {
         this.a = this.f = this.k = 1;
         this.b = this.c = this.e = this.g = this.i = this.j = this.d = this.h = this.l = 0;
         return this;
      }
      
      public function invert() : Matrix4
      {
         var _loc1_:Number = this.a;
         var _loc2_:Number = this.b;
         var _loc3_:Number = this.c;
         var _loc4_:Number = this.d;
         var _loc5_:Number = this.e;
         var _loc6_:Number = this.f;
         var _loc7_:Number = this.g;
         var _loc8_:Number = this.h;
         var _loc9_:Number = this.i;
         var _loc10_:Number = this.j;
         var _loc11_:Number = this.k;
         var _loc12_:Number = this.l;
         var _loc13_:Number = -_loc3_ * _loc6_ * _loc9_ + _loc2_ * _loc7_ * _loc9_ + _loc3_ * _loc5_ * _loc10_ - _loc1_ * _loc7_ * _loc10_ - _loc2_ * _loc5_ * _loc11_ + _loc1_ * _loc6_ * _loc11_;
         this.a = (-_loc7_ * _loc10_ + _loc6_ * _loc11_) / _loc13_;
         this.b = (_loc3_ * _loc10_ - _loc2_ * _loc11_) / _loc13_;
         this.c = (-_loc3_ * _loc6_ + _loc2_ * _loc7_) / _loc13_;
         this.d = (_loc4_ * _loc7_ * _loc10_ - _loc3_ * _loc8_ * _loc10_ - _loc4_ * _loc6_ * _loc11_ + _loc2_ * _loc8_ * _loc11_ + _loc3_ * _loc6_ * _loc12_ - _loc2_ * _loc7_ * _loc12_) / _loc13_;
         this.e = (_loc7_ * _loc9_ - _loc5_ * _loc11_) / _loc13_;
         this.f = (-_loc3_ * _loc9_ + _loc1_ * _loc11_) / _loc13_;
         this.g = (_loc3_ * _loc5_ - _loc1_ * _loc7_) / _loc13_;
         this.h = (_loc3_ * _loc8_ * _loc9_ - _loc4_ * _loc7_ * _loc9_ + _loc4_ * _loc5_ * _loc11_ - _loc1_ * _loc8_ * _loc11_ - _loc3_ * _loc5_ * _loc12_ + _loc1_ * _loc7_ * _loc12_) / _loc13_;
         this.i = (-_loc6_ * _loc9_ + _loc5_ * _loc10_) / _loc13_;
         this.j = (_loc2_ * _loc9_ - _loc1_ * _loc10_) / _loc13_;
         this.k = (-_loc2_ * _loc5_ + _loc1_ * _loc6_) / _loc13_;
         this.l = (_loc4_ * _loc6_ * _loc9_ - _loc2_ * _loc8_ * _loc9_ - _loc4_ * _loc5_ * _loc10_ + _loc1_ * _loc8_ * _loc10_ + _loc2_ * _loc5_ * _loc12_ - _loc1_ * _loc6_ * _loc12_) / _loc13_;
         return this;
      }
      
      public function append(m:Matrix4) : Matrix4
      {
         var _loc2_:Number = this.a;
         var _loc3_:Number = this.b;
         var _loc4_:Number = this.c;
         var _loc5_:Number = this.d;
         var _loc6_:Number = this.e;
         var _loc7_:Number = this.f;
         var _loc8_:Number = this.g;
         var _loc9_:Number = this.h;
         var _loc10_:Number = this.i;
         var _loc11_:Number = this.j;
         var _loc12_:Number = this.k;
         var _loc13_:Number = this.l;
         this.a = m.a * _loc2_ + m.b * _loc6_ + m.c * _loc10_;
         this.b = m.a * _loc3_ + m.b * _loc7_ + m.c * _loc11_;
         this.c = m.a * _loc4_ + m.b * _loc8_ + m.c * _loc12_;
         this.d = m.a * _loc5_ + m.b * _loc9_ + m.c * _loc13_ + m.d;
         this.e = m.e * _loc2_ + m.f * _loc6_ + m.g * _loc10_;
         this.f = m.e * _loc3_ + m.f * _loc7_ + m.g * _loc11_;
         this.g = m.e * _loc4_ + m.f * _loc8_ + m.g * _loc12_;
         this.h = m.e * _loc5_ + m.f * _loc9_ + m.g * _loc13_ + m.h;
         this.i = m.i * _loc2_ + m.j * _loc6_ + m.k * _loc10_;
         this.j = m.i * _loc3_ + m.j * _loc7_ + m.k * _loc11_;
         this.k = m.i * _loc4_ + m.j * _loc8_ + m.k * _loc12_;
         this.l = m.i * _loc5_ + m.j * _loc9_ + m.k * _loc13_ + m.l;
         return this;
      }
      
      public function prepend(m:Matrix4) : Matrix4
      {
         var _loc2_:Number = this.a;
         var _loc3_:Number = this.b;
         var _loc4_:Number = this.c;
         var _loc5_:Number = this.d;
         var _loc6_:Number = this.e;
         var _loc7_:Number = this.f;
         var _loc8_:Number = this.g;
         var _loc9_:Number = this.h;
         var _loc10_:Number = this.i;
         var _loc11_:Number = this.j;
         var _loc12_:Number = this.k;
         var _loc13_:Number = this.l;
         this.a = _loc2_ * m.a + _loc3_ * m.e + _loc4_ * m.i;
         this.b = _loc2_ * m.b + _loc3_ * m.f + _loc4_ * m.j;
         this.c = _loc2_ * m.c + _loc3_ * m.g + _loc4_ * m.k;
         this.d = _loc2_ * m.d + _loc3_ * m.h + _loc4_ * m.l + _loc5_;
         this.e = _loc6_ * m.a + _loc7_ * m.e + _loc8_ * m.i;
         this.f = _loc6_ * m.b + _loc7_ * m.f + _loc8_ * m.j;
         this.g = _loc6_ * m.c + _loc7_ * m.g + _loc8_ * m.k;
         this.h = _loc6_ * m.d + _loc7_ * m.h + _loc8_ * m.l + _loc9_;
         this.i = _loc10_ * m.a + _loc11_ * m.e + _loc12_ * m.i;
         this.j = _loc10_ * m.b + _loc11_ * m.f + _loc12_ * m.j;
         this.k = _loc10_ * m.c + _loc11_ * m.g + _loc12_ * m.k;
         this.l = _loc10_ * m.d + _loc11_ * m.h + _loc12_ * m.l + _loc13_;
         return this;
      }
      
      public function add(m:Matrix4) : Matrix4
      {
         this.a += m.a;
         this.b += m.b;
         this.c += m.c;
         this.d += m.d;
         this.e += m.e;
         this.f += m.f;
         this.g += m.g;
         this.h += m.h;
         this.i += m.i;
         this.j += m.j;
         this.k += m.k;
         this.l += m.l;
         return this;
      }
      
      public function subtract(m:Matrix4) : Matrix4
      {
         this.a -= m.a;
         this.b -= m.b;
         this.c -= m.c;
         this.d -= m.d;
         this.e -= m.e;
         this.f -= m.f;
         this.g -= m.g;
         this.h -= m.h;
         this.i -= m.i;
         this.j -= m.j;
         this.k -= m.k;
         this.l -= m.l;
         return this;
      }
      
      public function transformPoint(vin:Vector3, vout:Vector3) : void
      {
         vout.x = this.a * vin.x + this.b * vin.y + this.c * vin.z + this.d;
         vout.y = this.e * vin.x + this.f * vin.y + this.g * vin.z + this.h;
         vout.z = this.i * vin.x + this.j * vin.y + this.k * vin.z + this.l;
      }
      
      public function transformPointTransposed(vin:Vector3, vout:Vector3) : void
      {
         var _loc3_:Number = vin.x - this.d;
         var _loc4_:Number = vin.y - this.h;
         var _loc5_:Number = vin.z - this.l;
         vout.x = this.a * _loc3_ + this.e * _loc4_ + this.i * _loc5_;
         vout.y = this.b * _loc3_ + this.f * _loc4_ + this.j * _loc5_;
         vout.z = this.c * _loc3_ + this.g * _loc4_ + this.k * _loc5_;
      }
      
      public function transformPoints(arrin:Vector.<Vector3>, arrout:Vector.<Vector3>) : void
      {
         var _loc4_:Vector3 = null;
         var _loc5_:Vector3 = null;
         var _loc3_:int = int(arrin.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = arrin[_loc6_];
            _loc5_ = arrout[_loc6_];
            _loc5_.x = this.a * _loc4_.x + this.b * _loc4_.y + this.c * _loc4_.z + this.d;
            _loc5_.y = this.e * _loc4_.x + this.f * _loc4_.y + this.g * _loc4_.z + this.h;
            _loc5_.z = this.i * _loc4_.x + this.j * _loc4_.y + this.k * _loc4_.z + this.l;
            _loc6_++;
         }
      }
      
      public function transformPointsN(arrin:Vector.<Vector3>, arrout:Vector.<Vector3>, len:int) : void
      {
         var _loc4_:Vector3 = null;
         var _loc5_:Vector3 = null;
         var _loc6_:int = 0;
         while(_loc6_ < len)
         {
            _loc4_ = arrin[_loc6_];
            _loc5_ = arrout[_loc6_];
            _loc5_.x = this.a * _loc4_.x + this.b * _loc4_.y + this.c * _loc4_.z + this.d;
            _loc5_.y = this.e * _loc4_.x + this.f * _loc4_.y + this.g * _loc4_.z + this.h;
            _loc5_.z = this.i * _loc4_.x + this.j * _loc4_.y + this.k * _loc4_.z + this.l;
            _loc6_++;
         }
      }
      
      public function transformPointsTransposed(arrin:Vector.<Vector3>, arrout:Vector.<Vector3>) : void
      {
         var _loc4_:Vector3 = null;
         var _loc5_:Vector3 = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc3_:int = int(arrin.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = arrin[_loc6_];
            _loc5_ = arrout[_loc6_];
            _loc7_ = _loc4_.x - this.d;
            _loc8_ = _loc4_.y - this.h;
            _loc9_ = _loc4_.z - this.l;
            _loc5_.x = this.a * _loc7_ + this.e * _loc8_ + this.i * _loc9_;
            _loc5_.y = this.b * _loc7_ + this.f * _loc8_ + this.j * _loc9_;
            _loc5_.z = this.c * _loc7_ + this.g * _loc8_ + this.k * _loc9_;
            _loc6_++;
         }
      }
      
      public function transformPointsTransposedN(arrin:Vector.<Vector3>, arrout:Vector.<Vector3>, len:int) : void
      {
         var _loc4_:Vector3 = null;
         var _loc5_:Vector3 = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc6_:int = 0;
         while(_loc6_ < len)
         {
            _loc4_ = arrin[_loc6_];
            _loc5_ = arrout[_loc6_];
            _loc7_ = _loc4_.x - this.d;
            _loc8_ = _loc4_.y - this.h;
            _loc9_ = _loc4_.z - this.l;
            _loc5_.x = this.a * _loc7_ + this.e * _loc8_ + this.i * _loc9_;
            _loc5_.y = this.b * _loc7_ + this.f * _loc8_ + this.j * _loc9_;
            _loc5_.z = this.c * _loc7_ + this.g * _loc8_ + this.k * _loc9_;
            _loc6_++;
         }
      }
      
      public function getAxis(idx:int, axis:Vector3) : void
      {
         switch(idx)
         {
            case 0:
               axis.x = this.a;
               axis.y = this.e;
               axis.z = this.i;
               return;
            case 1:
               axis.x = this.b;
               axis.y = this.f;
               axis.z = this.j;
               return;
            case 2:
               axis.x = this.c;
               axis.y = this.g;
               axis.z = this.k;
               return;
            case 3:
               axis.x = this.d;
               axis.y = this.h;
               axis.z = this.l;
               return;
            default:
               return;
         }
      }
      
      public function setAxes(xAxis:Vector3, yAxis:Vector3, zAxis:Vector3, pos:Vector3) : void
      {
         this.a = xAxis.x;
         this.e = xAxis.y;
         this.i = xAxis.z;
         this.b = yAxis.x;
         this.f = yAxis.y;
         this.j = yAxis.z;
         this.c = zAxis.x;
         this.g = zAxis.y;
         this.k = zAxis.z;
         this.d = pos.x;
         this.h = pos.y;
         this.l = pos.z;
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
      
      public function copy(m:Matrix4) : Matrix4
      {
         this.a = m.a;
         this.b = m.b;
         this.c = m.c;
         this.d = m.d;
         this.e = m.e;
         this.f = m.f;
         this.g = m.g;
         this.h = m.h;
         this.i = m.i;
         this.j = m.j;
         this.k = m.k;
         this.l = m.l;
         return this;
      }
      
      public function setFromMatrix3(m:Matrix3, offset:Vector3) : Matrix4
      {
         this.a = m.a;
         this.b = m.b;
         this.c = m.c;
         this.d = offset.x;
         this.e = m.e;
         this.f = m.f;
         this.g = m.g;
         this.h = offset.y;
         this.i = m.i;
         this.j = m.j;
         this.k = m.k;
         this.l = offset.z;
         return this;
      }
      
      public function setOrientationFromMatrix3(m:Matrix3) : Matrix4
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
      
      public function setPosition(pos:Vector3) : void
      {
         this.d = pos.x;
         this.h = pos.y;
         this.l = pos.z;
      }
      
      public function setPositionXYZ(x:Number, y:Number, z:Number) : void
      {
         this.d = x;
         this.h = y;
         this.l = z;
      }
      
      public function clone() : Matrix4
      {
         return new Matrix4(this.a,this.b,this.c,this.d,this.e,this.f,this.g,this.h,this.i,this.j,this.k,this.l);
      }
      
      public function toString() : String
      {
         return "[Matrix4 [" + this.a.toFixed(3) + " " + this.b.toFixed(3) + " " + this.c.toFixed(3) + " " + this.d.toFixed(3) + "] [" + this.e.toFixed(3) + " " + this.f.toFixed(3) + " " + this.g.toFixed(3) + " " + this.h.toFixed(3) + "] [" + this.i.toFixed(3) + " " + this.j.toFixed(3) + " " + this.k.toFixed(3) + " " + this.l.toFixed(3) + "]]";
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
   }
}

