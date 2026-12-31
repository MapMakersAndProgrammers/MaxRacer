package alternativa.math
{
   import flash.geom.Vector3D;
   
   public class Vector3
   {
      
      public static const ZERO:Vector3 = new Vector3(0,0,0);
      
      public static const X_AXIS:Vector3 = new Vector3(1,0,0);
      
      public static const Y_AXIS:Vector3 = new Vector3(0,1,0);
      
      public static const Z_AXIS:Vector3 = new Vector3(0,0,1);
      
      public static const RIGHT:Vector3 = new Vector3(1,0,0);
      
      public static const LEFT:Vector3 = new Vector3(-1,0,0);
      
      public static const FORWARD:Vector3 = new Vector3(0,1,0);
      
      public static const BACK:Vector3 = new Vector3(0,-1,0);
      
      public static const UP:Vector3 = new Vector3(0,0,1);
      
      public static const DOWN:Vector3 = new Vector3(0,0,-1);
      
      public var x:Number;
      
      public var y:Number;
      
      public var z:Number;
      
      public function Vector3(x:Number = 0, y:Number = 0, z:Number = 0)
      {
         super();
         this.x = x;
         this.y = y;
         this.z = z;
      }
      
      public function length() : Number
      {
         return Math.sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
      }
      
      public function lengthSqr() : Number
      {
         return this.x * this.x + this.y * this.y + this.z * this.z;
      }
      
      public function setLength(length:Number) : Vector3
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = this.x * this.x + this.y * this.y + this.z * this.z;
         if(_loc2_ == 0)
         {
            this.x = length;
         }
         else
         {
            _loc3_ = length / Math.sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
            this.x *= _loc3_;
            this.y *= _loc3_;
            this.z *= _loc3_;
         }
         return this;
      }
      
      public function normalize() : Vector3
      {
         var _loc1_:Number = this.x * this.x + this.y * this.y + this.z * this.z;
         if(_loc1_ == 0)
         {
            this.x = 1;
         }
         else
         {
            _loc1_ = Math.sqrt(_loc1_);
            this.x /= _loc1_;
            this.y /= _loc1_;
            this.z /= _loc1_;
         }
         return this;
      }
      
      public function add(v:Vector3) : Vector3
      {
         this.x += v.x;
         this.y += v.y;
         this.z += v.z;
         return this;
      }
      
      public function addScaled(k:Number, v:Vector3) : Vector3
      {
         this.x += k * v.x;
         this.y += k * v.y;
         this.z += k * v.z;
         return this;
      }
      
      public function subtract(v:Vector3) : Vector3
      {
         this.x -= v.x;
         this.y -= v.y;
         this.z -= v.z;
         return this;
      }
      
      public function sum(a:Vector3, b:Vector3) : Vector3
      {
         this.x = a.x + b.x;
         this.y = a.y + b.y;
         this.z = a.z + b.z;
         return this;
      }
      
      public function diff(a:Vector3, b:Vector3) : Vector3
      {
         this.x = a.x - b.x;
         this.y = a.y - b.y;
         this.z = a.z - b.z;
         return this;
      }
      
      public function scale(k:Number) : Vector3
      {
         this.x *= k;
         this.y *= k;
         this.z *= k;
         return this;
      }
      
      public function reverse() : Vector3
      {
         this.x = -this.x;
         this.y = -this.y;
         this.z = -this.z;
         return this;
      }
      
      public function dot(v:Vector3) : Number
      {
         return this.x * v.x + this.y * v.y + this.z * v.z;
      }
      
      public function cross(v:Vector3) : Vector3
      {
         var _loc2_:Number = this.y * v.z - this.z * v.y;
         var _loc3_:Number = this.z * v.x - this.x * v.z;
         var _loc4_:Number = this.x * v.y - this.y * v.x;
         this.x = _loc2_;
         this.y = _loc3_;
         this.z = _loc4_;
         return this;
      }
      
      public function cross2(a:Vector3, b:Vector3) : Vector3
      {
         this.x = a.y * b.z - a.z * b.y;
         this.y = a.z * b.x - a.x * b.z;
         this.z = a.x * b.y - a.y * b.x;
         return this;
      }
      
      public function transform3(m:Matrix3) : Vector3
      {
         var _loc2_:Number = this.x;
         var _loc3_:Number = this.y;
         var _loc4_:Number = this.z;
         this.x = m.a * _loc2_ + m.b * _loc3_ + m.c * _loc4_;
         this.y = m.e * _loc2_ + m.f * _loc3_ + m.g * _loc4_;
         this.z = m.i * _loc2_ + m.j * _loc3_ + m.k * _loc4_;
         return this;
      }
      
      public function transformTransposed3(m:Matrix3) : Vector3
      {
         var _loc2_:Number = this.x;
         var _loc3_:Number = this.y;
         var _loc4_:Number = this.z;
         this.x = m.a * _loc2_ + m.e * _loc3_ + m.i * _loc4_;
         this.y = m.b * _loc2_ + m.f * _loc3_ + m.j * _loc4_;
         this.z = m.c * _loc2_ + m.g * _loc3_ + m.k * _loc4_;
         return this;
      }
      
      public function transform4(m:Matrix4) : Vector3
      {
         var _loc2_:Number = this.x;
         var _loc3_:Number = this.y;
         var _loc4_:Number = this.z;
         this.x = m.a * _loc2_ + m.b * _loc3_ + m.c * _loc4_ + m.d;
         this.y = m.e * _loc2_ + m.f * _loc3_ + m.g * _loc4_ + m.h;
         this.z = m.i * _loc2_ + m.j * _loc3_ + m.k * _loc4_ + m.l;
         return this;
      }
      
      public function transformTransposed4(m:Matrix4) : Vector3
      {
         var _loc2_:Number = this.x - m.d;
         var _loc3_:Number = this.y - m.h;
         var _loc4_:Number = this.z - m.l;
         this.x = m.a * _loc2_ + m.e * _loc3_ + m.i * _loc4_;
         this.y = m.b * _loc2_ + m.f * _loc3_ + m.j * _loc4_;
         this.z = m.c * _loc2_ + m.g * _loc3_ + m.k * _loc4_;
         return this;
      }
      
      public function transformVector4(m:Matrix4) : Vector3
      {
         var _loc2_:Number = this.x;
         var _loc3_:Number = this.y;
         var _loc4_:Number = this.z;
         this.x = m.a * _loc2_ + m.b * _loc3_ + m.c * _loc4_;
         this.y = m.e * _loc2_ + m.f * _loc3_ + m.g * _loc4_;
         this.z = m.i * _loc2_ + m.j * _loc3_ + m.k * _loc4_;
         return this;
      }
      
      public function reset(x:Number = 0, y:Number = 0, z:Number = 0) : Vector3
      {
         this.x = x;
         this.y = y;
         this.z = z;
         return this;
      }
      
      public function copy(v:Vector3) : Vector3
      {
         this.x = v.x;
         this.y = v.y;
         this.z = v.z;
         return this;
      }
      
      public function clone() : Vector3
      {
         return new Vector3(this.x,this.y,this.z);
      }
      
      public function toVector3D(result:Vector3D) : Vector3D
      {
         result.x = this.x;
         result.y = this.y;
         result.z = this.z;
         return result;
      }
      
      public function copyFromVector3D(source:Vector3D) : Vector3
      {
         this.x = source.x;
         this.y = source.y;
         this.z = source.z;
         return this;
      }
      
      public function distanceTo(v:Vector3) : Number
      {
         var _loc2_:Number = this.x - v.x;
         var _loc3_:Number = this.y - v.y;
         var _loc4_:Number = this.z - v.z;
         return Math.sqrt(_loc2_ * _loc2_ + _loc3_ * _loc3_ + _loc4_ * _loc4_);
      }
      
      public function toString() : String
      {
         return "Vector3(" + this.x + ", " + this.y + ", " + this.z + ")";
      }
   }
}

