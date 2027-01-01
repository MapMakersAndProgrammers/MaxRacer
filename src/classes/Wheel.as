package classes
{
   import alternativa.physics.BodyState;
   import alternativa.math.Matrix3;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.types.RayHit;
   
   public class Wheel
   {
      
      private static var §_-LS§:Vector3;
      
      private static var §_-2x§:Vector3 = new Vector3();
      
      private static var §_-Ak§:Vector3 = new Vector3();
      
      private static var §_-9r§:Vector3 = new Vector3();
      
      public static var §_-Ow§:Number = 50;
      
      public static var §_-u§:Number = 0.4;
      
      public var §_-63§:Number = 0;
      
      public var §_-9e§:Number = 0;
      
      public var globalMatrix:Matrix3 = new Matrix3();
      
      public var localMatrix:Matrix3 = new Matrix3();
      
      private var §_-N1§:Number = 0;
      
      private var §_-6e§:Car;
      
      public var §_-IY§:Boolean = false;
      
      public var §_-2n§:Vector3 = new Vector3();
      
      public var §_-GV§:Vector3 = new Vector3();
      
      public var §_-Er§:Boolean = false;
      
      private var §_-Lt§:Number = 1000;
      
      public var collisionGroup:int = 1;
      
      private var §_-8B§:Number = 0;
      
      public var next:Wheel;
      
      private var §_-9§:Vector3 = new Vector3();
      
      private var §_-BC§:RayPredicate;
      
      private var §_-Fv§:Vector3 = new Vector3();
      
      public var §_-MT§:RayHit = new RayHit();
      
      public function Wheel(param1:Car, param2:Vector3, param3:Vector3, param4:Number)
      {
         super();
         this.§_-6e§ = param1;
         this.§_-Fv§.copy(param2);
         this.§_-9§.copy(param3);
         this.§_-9e§ = param4;
         this.§_-BC§ = new RayPredicate(param1);
      }
      
      public function §_-K8§(param1:Number) : void
      {
         this.§_-JA§(Math.cos(param1),Math.sin(param1));
      }
      
      private function §_-JA§(param1:Number, param2:Number) : void
      {
         if(param2 == 0)
         {
            this.localMatrix.a = 1;
            this.localMatrix.b = 0;
            this.localMatrix.e = 0;
            this.localMatrix.f = 1;
         }
         else
         {
            this.localMatrix.a = param1;
            this.localMatrix.b = -param2;
            this.localMatrix.e = param2;
            this.localMatrix.f = param1;
         }
      }
      
      public function addForce(param1:Number, param2:Number) : void
      {
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:Number = NaN;
         var _loc29_:Number = NaN;
         if(!this.§_-IY§)
         {
            return;
         }
         var _loc3_:SuspensionParams = this.§_-6e§.§_-CI§;
         var _loc4_:Vector3 = this.§_-6e§.state.rotation;
         var _loc5_:Number = this.§_-6e§.speed;
         if(_loc5_ > 1)
         {
            _loc5_ = 1;
         }
         if(_loc5_ < -1)
         {
            _loc5_ = -1;
         }
         if(this.§_-Er§ && this.§_-6e§.§_-N2§)
         {
            if(Math.abs(this.§_-63§) <= §_-Ow§)
            {
               this.§_-8B§ = -this.§_-63§ * 200;
            }
            else
            {
               this.§_-8B§ = -this.§_-63§ * 50;
            }
         }
         else if(this.§_-63§ > 0.5 && _loc5_ < 0 || this.§_-63§ < -0.5 && _loc5_ > 0)
         {
            this.§_-8B§ = -this.§_-63§;
            this.§_-6e§.§_-9a§.visible = true;
         }
         else
         {
            this.§_-8B§ = this.§_-9e§ * _loc5_;
            this.§_-6e§.§_-9a§.visible = false;
         }
         this.globalMatrix.copy(this.localMatrix).append(this.§_-6e§.baseMatrix);
         §_-LS§ = this.§_-MT§.normal;
         var _loc6_:Number = this.globalMatrix.b;
         var _loc7_:Number = this.globalMatrix.f;
         var _loc8_:Number = this.globalMatrix.j;
         §_-2x§.x = _loc7_ * §_-LS§.z - _loc8_ * §_-LS§.y;
         §_-2x§.y = _loc8_ * §_-LS§.x - _loc6_ * §_-LS§.z;
         §_-2x§.z = _loc6_ * §_-LS§.y - _loc7_ * §_-LS§.x;
         var _loc9_:Number = §_-2x§.x * §_-2x§.x + §_-2x§.y * §_-2x§.y + §_-2x§.z * §_-2x§.z;
         if(_loc9_ == 0)
         {
            §_-2x§.x = this.globalMatrix.a;
            §_-2x§.y = this.globalMatrix.e;
            §_-2x§.z = this.globalMatrix.i;
         }
         else
         {
            _loc9_ = 1 / Math.sqrt(_loc9_);
            §_-2x§.x *= _loc9_;
            §_-2x§.y *= _loc9_;
            §_-2x§.z *= _loc9_;
         }
         var _loc10_:Number = §_-LS§.y * §_-2x§.z - §_-LS§.z * §_-2x§.y;
         var _loc11_:Number = §_-LS§.z * §_-2x§.x - §_-LS§.x * §_-2x§.z;
         var _loc12_:Number = §_-LS§.x * §_-2x§.y - §_-LS§.y * §_-2x§.x;
         var _loc13_:BodyState = this.§_-6e§.state;
         _loc6_ = this.§_-MT§.pos.x - _loc13_.pos.x;
         _loc7_ = this.§_-MT§.pos.y - _loc13_.pos.y;
         _loc8_ = this.§_-MT§.pos.z - _loc13_.pos.z;
         §_-Ak§.x = _loc4_.y * _loc8_ - _loc4_.z * _loc7_ + _loc13_.velocity.x;
         §_-Ak§.y = _loc4_.z * _loc6_ - _loc4_.x * _loc8_ + _loc13_.velocity.y;
         §_-Ak§.z = _loc4_.x * _loc7_ - _loc4_.y * _loc6_ + _loc13_.velocity.z;
         if(this.§_-MT§.primitive.body != null)
         {
            _loc13_ = this.§_-MT§.primitive.body.state;
            _loc6_ = this.§_-MT§.pos.x - _loc13_.pos.x;
            _loc7_ = this.§_-MT§.pos.y - _loc13_.pos.y;
            _loc8_ = this.§_-MT§.pos.z - _loc13_.pos.z;
            _loc4_ = _loc13_.rotation;
            §_-Ak§.x -= _loc4_.y * _loc8_ - _loc4_.z * _loc7_ + _loc13_.velocity.x;
            §_-Ak§.y -= _loc4_.z * _loc6_ - _loc4_.x * _loc8_ + _loc13_.velocity.y;
            §_-Ak§.z -= _loc4_.x * _loc7_ - _loc4_.y * _loc6_ + _loc13_.velocity.z;
         }
         var _loc14_:Number = Math.sqrt(§_-Ak§.x * §_-Ak§.x + §_-Ak§.y * §_-Ak§.y + §_-Ak§.z * §_-Ak§.z);
         var _loc15_:Number = §_-Ak§.x * _loc10_ + §_-Ak§.y * _loc11_ + §_-Ak§.z * _loc12_;
         this.§_-63§ = _loc15_;
         if(this.§_-8B§ > 0 && _loc15_ < this.§_-6e§.§_-9o§ || this.§_-8B§ < 0 && -_loc15_ < this.§_-6e§.§_-9o§)
         {
            _loc6_ = this.§_-GV§.x + _loc3_.§_-1g§ * this.§_-2n§.x;
            _loc7_ = this.§_-GV§.y + _loc3_.§_-1g§ * this.§_-2n§.y;
            _loc8_ = this.§_-GV§.z + _loc3_.§_-1g§ * this.§_-2n§.z;
            _loc16_ = this.§_-8B§ * _loc10_;
            _loc17_ = this.§_-8B§ * _loc11_;
            _loc18_ = this.§_-8B§ * _loc12_;
            this.§_-6e§.addWorldForceXYZ(_loc6_,_loc7_,_loc8_,_loc16_,_loc17_,_loc18_);
         }
         var _loc19_:Number = this.§_-6e§.baseMatrix.c;
         var _loc20_:Number = this.§_-6e§.baseMatrix.g;
         var _loc21_:Number = this.§_-6e§.baseMatrix.k;
         var _loc22_:Number = this.§_-MT§.t;
         var _loc23_:Number = _loc3_.§_-AW§ - _loc22_;
         var _loc24_:Number = param2 * _loc23_ * (_loc19_ * this.§_-MT§.normal.x + _loc20_ * this.§_-MT§.normal.y + _loc21_ * this.§_-MT§.normal.z);
         var _loc25_:Number = (_loc23_ - this.§_-Lt§) / param1;
         _loc24_ += _loc25_ * _loc3_.§_-5E§;
         if(_loc24_ < 0)
         {
            _loc24_ = 0;
         }
         _loc16_ = -_loc24_ * this.§_-2n§.x;
         _loc17_ = -_loc24_ * this.§_-2n§.y;
         _loc18_ = -_loc24_ * this.§_-2n§.z;
         if(_loc14_ > 0.001)
         {
            _loc26_ = §_-Ak§.x * §_-2x§.x + §_-Ak§.y * §_-2x§.y + §_-Ak§.z * §_-2x§.z;
            _loc27_ = _loc3_.§_-A4§ * 1.5;
            if(this.§_-Er§ && this.§_-6e§.§_-N2§ && Math.abs(this.§_-63§) > §_-Ow§)
            {
               _loc27_ *= §_-u§;
            }
            _loc28_ = _loc27_ * _loc24_ * _loc26_ / _loc14_;
            if(_loc26_ > -_loc3_.§_-I9§ && _loc26_ < _loc3_.§_-I9§)
            {
               _loc28_ *= _loc26_ / _loc3_.§_-I9§;
               if(_loc26_ < 0)
               {
                  _loc28_ = -_loc28_;
               }
            }
            _loc16_ -= _loc28_ * §_-2x§.x;
            _loc17_ -= _loc28_ * §_-2x§.y;
            _loc18_ -= _loc28_ * §_-2x§.z;
            if(_loc15_ * this.§_-8B§ < 0)
            {
               _loc29_ = 0.5 * _loc3_.§_-A4§;
            }
            else
            {
               _loc29_ = _loc3_.§_-Ga§;
            }
            if(this.§_-Er§ && this.§_-6e§.§_-N2§ && Math.abs(this.§_-63§) > §_-Ow§)
            {
               _loc29_ *= §_-u§;
            }
            _loc28_ = _loc29_ * _loc24_ * _loc15_ / _loc14_;
            if(_loc15_ > -_loc3_.§_-I9§ && _loc15_ < _loc3_.§_-I9§)
            {
               _loc28_ *= _loc15_ / _loc3_.§_-I9§;
               if(_loc15_ < 0)
               {
                  _loc28_ = -_loc28_;
               }
            }
            _loc16_ -= _loc28_ * _loc10_;
            _loc17_ -= _loc28_ * _loc11_;
            _loc18_ -= _loc28_ * _loc12_;
         }
         _loc6_ = this.§_-GV§.x + _loc3_.§_-1g§ * this.§_-2n§.x;
         _loc7_ = this.§_-GV§.y + _loc3_.§_-1g§ * this.§_-2n§.y;
         _loc8_ = this.§_-GV§.z + _loc3_.§_-1g§ * this.§_-2n§.z;
         this.§_-6e§.addWorldForceXYZ(_loc6_,_loc7_,_loc8_,_loc16_,_loc17_,_loc18_);
      }
      
      public function §_-Hj§(param1:Number) : Boolean
      {
         this.§_-6e§.baseMatrix.transformVector(this.§_-9§,this.§_-2n§);
         this.§_-6e§.baseMatrix.transformVector(this.§_-Fv§,this.§_-GV§);
         var _loc2_:Vector3 = this.§_-6e§.state.pos;
         this.§_-GV§.x += _loc2_.x;
         this.§_-GV§.y += _loc2_.y;
         this.§_-GV§.z += _loc2_.z;
         if(this.§_-IY§)
         {
            this.§_-Lt§ = param1 - this.§_-MT§.t;
         }
         this.§_-IY§ = this.§_-6e§.world.collisionDetector.raycast(this.§_-GV§,this.§_-2n§,this.collisionGroup,param1,this.§_-BC§,this.§_-MT§);
         return this.§_-IY§;
      }
   }
}

import alternativa.physics.Body;
import alternativa.physics.collision.IRayCollisionPredicate;

class RayPredicate implements IRayCollisionPredicate
{
   
   private var body:Body;
   
   public function RayPredicate(param1:Body)
   {
      super();
      this.body = param1;
   }
   
   public function considerBody(param1:Body) : Boolean
   {
      return this.body != param1;
   }
}
