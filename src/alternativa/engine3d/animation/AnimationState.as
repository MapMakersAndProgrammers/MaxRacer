package alternativa.engine3d.animation
{
   import alternativa.engine3d.animation.keys.TransformKey;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Vector3D;
   
   use namespace alternativa3d;
   
   public class AnimationState
   {
      
      public var transformWeightSum:Number = 0;
      
      public var useCount:int = 0;
      
      public var numberWeightSums:Object = new Object();
      
      public var numbers:Object = new Object();
      
      public var transform:TransformKey = new TransformKey();
      
      public function AnimationState()
      {
         super();
      }
      
      public function addWeightedNumber(property:String, value:Number, weight:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:Number = Number(this.numberWeightSums[property]);
         if(_loc4_ == _loc4_)
         {
            _loc4_ += weight;
            weight /= _loc4_;
            _loc5_ = Number(this.numbers[property]);
            this.numbers[property] = (1 - weight) * _loc5_ + weight * value;
            this.numberWeightSums[property] = _loc4_;
         }
         else
         {
            this.numbers[property] = value;
            this.numberWeightSums[property] = weight;
         }
      }
      
      private function setEulerAnglesObject(quat:Vector3D, object:Object) : void
      {
         var _loc3_:Number = 2 * quat.x * quat.x;
         var _loc4_:Number = 2 * quat.y * quat.y;
         var _loc5_:Number = 2 * quat.z * quat.z;
         var _loc6_:Number = 2 * quat.x * quat.y;
         var _loc7_:Number = 2 * quat.y * quat.z;
         var _loc8_:Number = 2 * quat.z * quat.x;
         var _loc9_:Number = 2 * quat.w * quat.x;
         var _loc10_:Number = 2 * quat.w * quat.y;
         var _loc11_:Number = 2 * quat.w * quat.z;
         var _loc12_:Number = 1 - _loc4_ - _loc5_;
         var _loc13_:Number = _loc6_ - _loc11_;
         var _loc14_:Number = _loc6_ + _loc11_;
         var _loc15_:Number = 1 - _loc3_ - _loc5_;
         var _loc16_:Number = _loc8_ - _loc10_;
         var _loc17_:Number = _loc7_ + _loc9_;
         var _loc18_:Number = 1 - _loc3_ - _loc4_;
         if(-1 < _loc16_ && _loc16_ < 1)
         {
            object.rotationX = Math.atan2(_loc17_,_loc18_);
            object.rotationY = -Math.asin(_loc16_);
            object.rotationZ = Math.atan2(_loc14_,_loc12_);
         }
         else
         {
            object.rotationX = 0;
            object.rotationY = _loc16_ <= -1 ? Math.PI : -Math.PI;
            object.rotationY *= 0.5;
            object.rotationZ = Math.atan2(-_loc13_,_loc15_);
         }
      }
      
      public function applyObject(object:Object) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:String = null;
         if(this.transformWeightSum > 0)
         {
            object.x = this.transform.x;
            object.y = this.transform.y;
            object.z = this.transform.z;
            this.setEulerAnglesObject(this.transform.rotation,object);
            object.scaleX = this.transform.scaleX;
            object.scaleY = this.transform.scaleY;
            object.scaleZ = this.transform.scaleZ;
         }
         for(_loc4_ in this.numbers)
         {
            switch(_loc4_)
            {
               case "x":
                  _loc2_ = Number(this.numberWeightSums["x"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.x = (1 - _loc3_) * object.x + _loc3_ * this.numbers["x"];
                  break;
               case "y":
                  _loc2_ = Number(this.numberWeightSums["y"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.y = (1 - _loc3_) * object.y + _loc3_ * this.numbers["y"];
                  break;
               case "z":
                  _loc2_ = Number(this.numberWeightSums["z"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.z = (1 - _loc3_) * object.z + _loc3_ * this.numbers["z"];
                  break;
               case "rotationX":
                  _loc2_ = Number(this.numberWeightSums["rotationX"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.rotationX = (1 - _loc3_) * object.rotationX + _loc3_ * this.numbers["rotationX"];
                  break;
               case "rotationY":
                  _loc2_ = Number(this.numberWeightSums["rotationY"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.rotationY = (1 - _loc3_) * object.rotationY + _loc3_ * this.numbers["rotationY"];
                  break;
               case "rotationZ":
                  _loc2_ = Number(this.numberWeightSums["rotationZ"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.rotationZ = (1 - _loc3_) * object.rotationZ + _loc3_ * this.numbers["rotationZ"];
                  break;
               case "scaleX":
                  _loc2_ = Number(this.numberWeightSums["scaleX"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.scaleX = (1 - _loc3_) * object.scaleX + _loc3_ * this.numbers["scaleX"];
                  break;
               case "scaleY":
                  _loc2_ = Number(this.numberWeightSums["scaleY"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.scaleY = (1 - _loc3_) * object.scaleY + _loc3_ * this.numbers["scaleY"];
                  break;
               case "scaleZ":
                  _loc2_ = Number(this.numberWeightSums["scaleZ"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.scaleZ = (1 - _loc3_) * object.scaleZ + _loc3_ * this.numbers["scaleZ"];
                  break;
               default:
                  object[_loc4_] = this.numbers[_loc4_];
            }
         }
      }
      
      public function reset() : void
      {
         var _loc1_:String = null;
         this.transformWeightSum = 0;
         for(_loc1_ in this.numbers)
         {
            delete this.numbers[_loc1_];
            delete this.numberWeightSums[_loc1_];
         }
      }
      
      public function apply(object:Object3D) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:String = null;
         if(this.transformWeightSum > 0)
         {
            object.x = this.transform.x;
            object.y = this.transform.y;
            object.z = this.transform.z;
            this.setEulerAngles(this.transform.rotation,object);
            object.scaleX = this.transform.scaleX;
            object.scaleY = this.transform.scaleY;
            object.scaleZ = this.transform.scaleZ;
         }
         for(_loc4_ in this.numbers)
         {
            switch(_loc4_)
            {
               case "x":
                  _loc2_ = Number(this.numberWeightSums["x"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.x = (1 - _loc3_) * object.x + _loc3_ * this.numbers["x"];
                  break;
               case "y":
                  _loc2_ = Number(this.numberWeightSums["y"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.y = (1 - _loc3_) * object.y + _loc3_ * this.numbers["y"];
                  break;
               case "z":
                  _loc2_ = Number(this.numberWeightSums["z"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.z = (1 - _loc3_) * object.z + _loc3_ * this.numbers["z"];
                  break;
               case "rotationX":
                  _loc2_ = Number(this.numberWeightSums["rotationX"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.rotationX = (1 - _loc3_) * object.rotationX + _loc3_ * this.numbers["rotationX"];
                  break;
               case "rotationY":
                  _loc2_ = Number(this.numberWeightSums["rotationY"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.rotationY = (1 - _loc3_) * object.rotationY + _loc3_ * this.numbers["rotationY"];
                  break;
               case "rotationZ":
                  _loc2_ = Number(this.numberWeightSums["rotationZ"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.rotationZ = (1 - _loc3_) * object.rotationZ + _loc3_ * this.numbers["rotationZ"];
                  break;
               case "scaleX":
                  _loc2_ = Number(this.numberWeightSums["scaleX"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.scaleX = (1 - _loc3_) * object.scaleX + _loc3_ * this.numbers["scaleX"];
                  break;
               case "scaleY":
                  _loc2_ = Number(this.numberWeightSums["scaleY"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.scaleY = (1 - _loc3_) * object.scaleY + _loc3_ * this.numbers["scaleY"];
                  break;
               case "scaleZ":
                  _loc2_ = Number(this.numberWeightSums["scaleZ"]);
                  _loc3_ = _loc2_ / (_loc2_ + this.transformWeightSum);
                  object.scaleZ = (1 - _loc3_) * object.scaleZ + _loc3_ * this.numbers["scaleZ"];
                  break;
               default:
                  object[_loc4_] = this.numbers[_loc4_];
            }
         }
      }
      
      private function setEulerAngles(quat:Vector3D, object:Object3D) : void
      {
         var _loc3_:Number = 2 * quat.x * quat.x;
         var _loc4_:Number = 2 * quat.y * quat.y;
         var _loc5_:Number = 2 * quat.z * quat.z;
         var _loc6_:Number = 2 * quat.x * quat.y;
         var _loc7_:Number = 2 * quat.y * quat.z;
         var _loc8_:Number = 2 * quat.z * quat.x;
         var _loc9_:Number = 2 * quat.w * quat.x;
         var _loc10_:Number = 2 * quat.w * quat.y;
         var _loc11_:Number = 2 * quat.w * quat.z;
         var _loc12_:Number = 1 - _loc4_ - _loc5_;
         var _loc13_:Number = _loc6_ - _loc11_;
         var _loc14_:Number = _loc6_ + _loc11_;
         var _loc15_:Number = 1 - _loc3_ - _loc5_;
         var _loc16_:Number = _loc8_ - _loc10_;
         var _loc17_:Number = _loc7_ + _loc9_;
         var _loc18_:Number = 1 - _loc3_ - _loc4_;
         if(-1 < _loc16_ && _loc16_ < 1)
         {
            object.rotationX = Math.atan2(_loc17_,_loc18_);
            object.rotationY = -Math.asin(_loc16_);
            object.rotationZ = Math.atan2(_loc14_,_loc12_);
         }
         else
         {
            object.rotationX = 0;
            object.rotationY = _loc16_ <= -1 ? Math.PI : -Math.PI;
            object.rotationY *= 0.5;
            object.rotationZ = Math.atan2(-_loc13_,_loc15_);
         }
      }
      
      public function addWeightedTransform(key:TransformKey, weight:Number) : void
      {
         this.transformWeightSum += weight;
         this.transform.interpolate(this.transform,key,weight / this.transformWeightSum);
      }
   }
}

