package §_-8r§
{
   import flash.geom.Vector3D;
   
   public class §_-H9§
   {
      
      public static const ZERO:§_-H9§ = new §_-H9§(0,0,0);
      
      public static const X_AXIS:§_-H9§ = new §_-H9§(1,0,0);
      
      public static const Y_AXIS:§_-H9§ = new §_-H9§(0,1,0);
      
      public static const Z_AXIS:§_-H9§ = new §_-H9§(0,0,1);
      
      public static const RIGHT:§_-H9§ = new §_-H9§(1,0,0);
      
      public static const LEFT:§_-H9§ = new §_-H9§(-1,0,0);
      
      public static const §_-34§:§_-H9§ = new §_-H9§(0,1,0);
      
      public static const BACK:§_-H9§ = new §_-H9§(0,-1,0);
      
      public static const UP:§_-H9§ = new §_-H9§(0,0,1);
      
      public static const DOWN:§_-H9§ = new §_-H9§(0,0,-1);
      
      public var x:Number;
      
      public var y:Number;
      
      public var z:Number;
      
      public function §_-H9§(param1:Number = 0, param2:Number = 0, param3:Number = 0)
      {
         super();
         this.x = param1;
         this.y = param2;
         this.z = param3;
      }
      
      public function length() : Number
      {
         return Math.sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
      }
      
      public function §in§() : Number
      {
         return this.x * this.x + this.y * this.y + this.z * this.z;
      }
      
      public function §_-C9§(param1:Number) : §_-H9§
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = this.x * this.x + this.y * this.y + this.z * this.z;
         if(_loc2_ == 0)
         {
            this.x = param1;
         }
         else
         {
            _loc3_ = param1 / Math.sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
            this.x *= _loc3_;
            this.y *= _loc3_;
            this.z *= _loc3_;
         }
         return this;
      }
      
      public function normalize() : §_-H9§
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
      
      public function add(param1:§_-H9§) : §_-H9§
      {
         this.x += param1.x;
         this.y += param1.y;
         this.z += param1.z;
         return this;
      }
      
      public function §_-Ka§(param1:Number, param2:§_-H9§) : §_-H9§
      {
         this.x += param1 * param2.x;
         this.y += param1 * param2.y;
         this.z += param1 * param2.z;
         return this;
      }
      
      public function subtract(param1:§_-H9§) : §_-H9§
      {
         this.x -= param1.x;
         this.y -= param1.y;
         this.z -= param1.z;
         return this;
      }
      
      public function §_-Aa§(param1:§_-H9§, param2:§_-H9§) : §_-H9§
      {
         this.x = param1.x + param2.x;
         this.y = param1.y + param2.y;
         this.z = param1.z + param2.z;
         return this;
      }
      
      public function diff(param1:§_-H9§, param2:§_-H9§) : §_-H9§
      {
         this.x = param1.x - param2.x;
         this.y = param1.y - param2.y;
         this.z = param1.z - param2.z;
         return this;
      }
      
      public function scale(param1:Number) : §_-H9§
      {
         this.x *= param1;
         this.y *= param1;
         this.z *= param1;
         return this;
      }
      
      public function §_-Bp§() : §_-H9§
      {
         this.x = -this.x;
         this.y = -this.y;
         this.z = -this.z;
         return this;
      }
      
      public function §_-MS§(param1:§_-H9§) : Number
      {
         return this.x * param1.x + this.y * param1.y + this.z * param1.z;
      }
      
      public function §_-CH§(param1:§_-H9§) : §_-H9§
      {
         var _loc2_:Number = this.y * param1.z - this.z * param1.y;
         var _loc3_:Number = this.z * param1.x - this.x * param1.z;
         var _loc4_:Number = this.x * param1.y - this.y * param1.x;
         this.x = _loc2_;
         this.y = _loc3_;
         this.z = _loc4_;
         return this;
      }
      
      public function cross2(param1:§_-H9§, param2:§_-H9§) : §_-H9§
      {
         this.x = param1.y * param2.z - param1.z * param2.y;
         this.y = param1.z * param2.x - param1.x * param2.z;
         this.z = param1.x * param2.y - param1.y * param2.x;
         return this;
      }
      
      public function transform3(param1:Matrix3) : §_-H9§
      {
         var _loc2_:Number = this.x;
         var _loc3_:Number = this.y;
         var _loc4_:Number = this.z;
         this.x = param1.a * _loc2_ + param1.b * _loc3_ + param1.c * _loc4_;
         this.y = param1.e * _loc2_ + param1.f * _loc3_ + param1.g * _loc4_;
         this.z = param1.i * _loc2_ + param1.j * _loc3_ + param1.k * _loc4_;
         return this;
      }
      
      public function transformTransposed3(param1:Matrix3) : §_-H9§
      {
         var _loc2_:Number = this.x;
         var _loc3_:Number = this.y;
         var _loc4_:Number = this.z;
         this.x = param1.a * _loc2_ + param1.e * _loc3_ + param1.i * _loc4_;
         this.y = param1.b * _loc2_ + param1.f * _loc3_ + param1.j * _loc4_;
         this.z = param1.c * _loc2_ + param1.g * _loc3_ + param1.k * _loc4_;
         return this;
      }
      
      public function transform4(param1:Matrix4) : §_-H9§
      {
         var _loc2_:Number = this.x;
         var _loc3_:Number = this.y;
         var _loc4_:Number = this.z;
         this.x = param1.a * _loc2_ + param1.b * _loc3_ + param1.c * _loc4_ + param1.d;
         this.y = param1.e * _loc2_ + param1.f * _loc3_ + param1.g * _loc4_ + param1.h;
         this.z = param1.i * _loc2_ + param1.j * _loc3_ + param1.k * _loc4_ + param1.l;
         return this;
      }
      
      public function transformTransposed4(param1:Matrix4) : §_-H9§
      {
         var _loc2_:Number = this.x - param1.d;
         var _loc3_:Number = this.y - param1.h;
         var _loc4_:Number = this.z - param1.l;
         this.x = param1.a * _loc2_ + param1.e * _loc3_ + param1.i * _loc4_;
         this.y = param1.b * _loc2_ + param1.f * _loc3_ + param1.j * _loc4_;
         this.z = param1.c * _loc2_ + param1.g * _loc3_ + param1.k * _loc4_;
         return this;
      }
      
      public function §_-Js§(param1:Matrix4) : §_-H9§
      {
         var _loc2_:Number = this.x;
         var _loc3_:Number = this.y;
         var _loc4_:Number = this.z;
         this.x = param1.a * _loc2_ + param1.b * _loc3_ + param1.c * _loc4_;
         this.y = param1.e * _loc2_ + param1.f * _loc3_ + param1.g * _loc4_;
         this.z = param1.i * _loc2_ + param1.j * _loc3_ + param1.k * _loc4_;
         return this;
      }
      
      public function reset(param1:Number = 0, param2:Number = 0, param3:Number = 0) : §_-H9§
      {
         this.x = param1;
         this.y = param2;
         this.z = param3;
         return this;
      }
      
      public function copy(param1:§_-H9§) : §_-H9§
      {
         this.x = param1.x;
         this.y = param1.y;
         this.z = param1.z;
         return this;
      }
      
      public function clone() : §_-H9§
      {
         return new §_-H9§(this.x,this.y,this.z);
      }
      
      public function §_-1Y§(param1:Vector3D) : Vector3D
      {
         param1.x = this.x;
         param1.y = this.y;
         param1.z = this.z;
         return param1;
      }
      
      public function §_-3l§(param1:Vector3D) : §_-H9§
      {
         this.x = param1.x;
         this.y = param1.y;
         this.z = param1.z;
         return this;
      }
      
      public function §_-JO§(param1:§_-H9§) : Number
      {
         var _loc2_:Number = this.x - param1.x;
         var _loc3_:Number = this.y - param1.y;
         var _loc4_:Number = this.z - param1.z;
         return Math.sqrt(_loc2_ * _loc2_ + _loc3_ * _loc3_ + _loc4_ * _loc4_);
      }
      
      public function toString() : String
      {
         return "Vector3(" + this.x + ", " + this.y + ", " + this.z + ")";
      }
   }
}

