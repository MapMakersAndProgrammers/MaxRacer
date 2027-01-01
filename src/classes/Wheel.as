package classes
{
   import alternativa.physics.BodyState;
   import alternativa.math.Matrix3;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.types.RayHit;
   
   public class Wheel
   {
      
      private static var groundNormal:Vector3;
      
      private static var sideDirection:Vector3 = new Vector3();
      
      private static var relativeVelocity:Vector3 = new Vector3();
      
      private static var name_9r:Vector3 = new Vector3();
      
      public static var handBrakeSpeedThreshold:Number = 50;
      
      public static var handBrakeFriction:Number = 0.4;
      
      public var wheelSpeed:Number = 0;
      
      public var maxDriveForce:Number = 0;
      
      public var globalMatrix:Matrix3 = new Matrix3();
      
      public var localMatrix:Matrix3 = new Matrix3();
      
      private var name_N1:Number = 0;
      
      private var car:Car;
      
      public var collided:Boolean = false;
      
      public var globalDirection:Vector3 = new Vector3();
      
      public var globalOrigin:Vector3 = new Vector3();
      
      public var hasHandBrake:Boolean = false;
      
      private var lastCompression:Number = 1000;
      
      public var collisionGroup:int = 1;
      
      private var driveForce:Number = 0;
      
      public var next:Wheel;
      
      private var localDirection:Vector3 = new Vector3();
      
      private var rayPredicate:RayPredicate;
      
      private var localOrigin:Vector3 = new Vector3();
      
      public var rayHit:RayHit = new RayHit();
      
      public function Wheel(param1:Car, param2:Vector3, param3:Vector3, param4:Number)
      {
         super();
         this.car = param1;
         this.localOrigin.copy(param2);
         this.localDirection.copy(param3);
         this.maxDriveForce = param4;
         this.rayPredicate = new RayPredicate(param1);
      }
      
      public function setSteeringAngle(param1:Number) : void
      {
         this.updateLocalMatrix(Math.cos(param1),Math.sin(param1));
      }
      
      private function updateLocalMatrix(param1:Number, param2:Number) : void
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
         if(!this.collided)
         {
            return;
         }
         var _loc3_:SuspensionParams = this.car.suspensionParams;
         var _loc4_:Vector3 = this.car.state.rotation;
         var _loc5_:Number = this.car.speed;
         if(_loc5_ > 1)
         {
            _loc5_ = 1;
         }
         if(_loc5_ < -1)
         {
            _loc5_ = -1;
         }
         if(this.hasHandBrake && this.car.handBrake)
         {
            if(Math.abs(this.wheelSpeed) <= handBrakeSpeedThreshold)
            {
               this.driveForce = -this.wheelSpeed * 200;
            }
            else
            {
               this.driveForce = -this.wheelSpeed * 50;
            }
         }
         else if(this.wheelSpeed > 0.5 && _loc5_ < 0 || this.wheelSpeed < -0.5 && _loc5_ > 0)
         {
            this.driveForce = -this.wheelSpeed;
            this.car.tailLights.visible = true;
         }
         else
         {
            this.driveForce = this.maxDriveForce * _loc5_;
            this.car.tailLights.visible = false;
         }
         this.globalMatrix.copy(this.localMatrix).append(this.car.baseMatrix);
         groundNormal = this.rayHit.normal;
         var _loc6_:Number = this.globalMatrix.b;
         var _loc7_:Number = this.globalMatrix.f;
         var _loc8_:Number = this.globalMatrix.j;
         sideDirection.x = _loc7_ * groundNormal.z - _loc8_ * groundNormal.y;
         sideDirection.y = _loc8_ * groundNormal.x - _loc6_ * groundNormal.z;
         sideDirection.z = _loc6_ * groundNormal.y - _loc7_ * groundNormal.x;
         var _loc9_:Number = sideDirection.x * sideDirection.x + sideDirection.y * sideDirection.y + sideDirection.z * sideDirection.z;
         if(_loc9_ == 0)
         {
            sideDirection.x = this.globalMatrix.a;
            sideDirection.y = this.globalMatrix.e;
            sideDirection.z = this.globalMatrix.i;
         }
         else
         {
            _loc9_ = 1 / Math.sqrt(_loc9_);
            sideDirection.x *= _loc9_;
            sideDirection.y *= _loc9_;
            sideDirection.z *= _loc9_;
         }
         var _loc10_:Number = groundNormal.y * sideDirection.z - groundNormal.z * sideDirection.y;
         var _loc11_:Number = groundNormal.z * sideDirection.x - groundNormal.x * sideDirection.z;
         var _loc12_:Number = groundNormal.x * sideDirection.y - groundNormal.y * sideDirection.x;
         var _loc13_:BodyState = this.car.state;
         _loc6_ = this.rayHit.pos.x - _loc13_.pos.x;
         _loc7_ = this.rayHit.pos.y - _loc13_.pos.y;
         _loc8_ = this.rayHit.pos.z - _loc13_.pos.z;
         relativeVelocity.x = _loc4_.y * _loc8_ - _loc4_.z * _loc7_ + _loc13_.velocity.x;
         relativeVelocity.y = _loc4_.z * _loc6_ - _loc4_.x * _loc8_ + _loc13_.velocity.y;
         relativeVelocity.z = _loc4_.x * _loc7_ - _loc4_.y * _loc6_ + _loc13_.velocity.z;
         if(this.rayHit.primitive.body != null)
         {
            _loc13_ = this.rayHit.primitive.body.state;
            _loc6_ = this.rayHit.pos.x - _loc13_.pos.x;
            _loc7_ = this.rayHit.pos.y - _loc13_.pos.y;
            _loc8_ = this.rayHit.pos.z - _loc13_.pos.z;
            _loc4_ = _loc13_.rotation;
            relativeVelocity.x -= _loc4_.y * _loc8_ - _loc4_.z * _loc7_ + _loc13_.velocity.x;
            relativeVelocity.y -= _loc4_.z * _loc6_ - _loc4_.x * _loc8_ + _loc13_.velocity.y;
            relativeVelocity.z -= _loc4_.x * _loc7_ - _loc4_.y * _loc6_ + _loc13_.velocity.z;
         }
         var _loc14_:Number = Math.sqrt(relativeVelocity.x * relativeVelocity.x + relativeVelocity.y * relativeVelocity.y + relativeVelocity.z * relativeVelocity.z);
         var _loc15_:Number = relativeVelocity.x * _loc10_ + relativeVelocity.y * _loc11_ + relativeVelocity.z * _loc12_;
         this.wheelSpeed = _loc15_;
         if(this.driveForce > 0 && _loc15_ < this.car.maxSpeed || this.driveForce < 0 && -_loc15_ < this.car.maxSpeed)
         {
            _loc6_ = this.globalOrigin.x + _loc3_.forceOffset * this.globalDirection.x;
            _loc7_ = this.globalOrigin.y + _loc3_.forceOffset * this.globalDirection.y;
            _loc8_ = this.globalOrigin.z + _loc3_.forceOffset * this.globalDirection.z;
            _loc16_ = this.driveForce * _loc10_;
            _loc17_ = this.driveForce * _loc11_;
            _loc18_ = this.driveForce * _loc12_;
            this.car.addWorldForceXYZ(_loc6_,_loc7_,_loc8_,_loc16_,_loc17_,_loc18_);
         }
         var _loc19_:Number = this.car.baseMatrix.c;
         var _loc20_:Number = this.car.baseMatrix.g;
         var _loc21_:Number = this.car.baseMatrix.k;
         var _loc22_:Number = this.rayHit.t;
         var _loc23_:Number = _loc3_.rayLength - _loc22_;
         var _loc24_:Number = param2 * _loc23_ * (_loc19_ * this.rayHit.normal.x + _loc20_ * this.rayHit.normal.y + _loc21_ * this.rayHit.normal.z);
         var _loc25_:Number = (_loc23_ - this.lastCompression) / param1;
         _loc24_ += _loc25_ * _loc3_.damping;
         if(_loc24_ < 0)
         {
            _loc24_ = 0;
         }
         _loc16_ = -_loc24_ * this.globalDirection.x;
         _loc17_ = -_loc24_ * this.globalDirection.y;
         _loc18_ = -_loc24_ * this.globalDirection.z;
         if(_loc14_ > 0.001)
         {
            _loc26_ = relativeVelocity.x * sideDirection.x + relativeVelocity.y * sideDirection.y + relativeVelocity.z * sideDirection.z;
            _loc27_ = _loc3_.friction * 1.5;
            if(this.hasHandBrake && this.car.handBrake && Math.abs(this.wheelSpeed) > handBrakeSpeedThreshold)
            {
               _loc27_ *= handBrakeFriction;
            }
            _loc28_ = _loc27_ * _loc24_ * _loc26_ / _loc14_;
            if(_loc26_ > -_loc3_.frictionVelocityThreshold && _loc26_ < _loc3_.frictionVelocityThreshold)
            {
               _loc28_ *= _loc26_ / _loc3_.frictionVelocityThreshold;
               if(_loc26_ < 0)
               {
                  _loc28_ = -_loc28_;
               }
            }
            _loc16_ -= _loc28_ * sideDirection.x;
            _loc17_ -= _loc28_ * sideDirection.y;
            _loc18_ -= _loc28_ * sideDirection.z;
            if(_loc15_ * this.driveForce < 0)
            {
               _loc29_ = 0.5 * _loc3_.friction;
            }
            else
            {
               _loc29_ = _loc3_.rollingFriction;
            }
            if(this.hasHandBrake && this.car.handBrake && Math.abs(this.wheelSpeed) > handBrakeSpeedThreshold)
            {
               _loc29_ *= handBrakeFriction;
            }
            _loc28_ = _loc29_ * _loc24_ * _loc15_ / _loc14_;
            if(_loc15_ > -_loc3_.frictionVelocityThreshold && _loc15_ < _loc3_.frictionVelocityThreshold)
            {
               _loc28_ *= _loc15_ / _loc3_.frictionVelocityThreshold;
               if(_loc15_ < 0)
               {
                  _loc28_ = -_loc28_;
               }
            }
            _loc16_ -= _loc28_ * _loc10_;
            _loc17_ -= _loc28_ * _loc11_;
            _loc18_ -= _loc28_ * _loc12_;
         }
         _loc6_ = this.globalOrigin.x + _loc3_.forceOffset * this.globalDirection.x;
         _loc7_ = this.globalOrigin.y + _loc3_.forceOffset * this.globalDirection.y;
         _loc8_ = this.globalOrigin.z + _loc3_.forceOffset * this.globalDirection.z;
         this.car.addWorldForceXYZ(_loc6_,_loc7_,_loc8_,_loc16_,_loc17_,_loc18_);
      }
      
      public function castRay(param1:Number) : Boolean
      {
         this.car.baseMatrix.transformVector(this.localDirection,this.globalDirection);
         this.car.baseMatrix.transformVector(this.localOrigin,this.globalOrigin);
         var _loc2_:Vector3 = this.car.state.pos;
         this.globalOrigin.x += _loc2_.x;
         this.globalOrigin.y += _loc2_.y;
         this.globalOrigin.z += _loc2_.z;
         if(this.collided)
         {
            this.lastCompression = param1 - this.rayHit.t;
         }
         this.collided = this.car.world.collisionDetector.raycast(this.globalOrigin,this.globalDirection,this.collisionGroup,param1,this.rayPredicate,this.rayHit);
         return this.collided;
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
