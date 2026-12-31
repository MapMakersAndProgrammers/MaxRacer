package alternativa.engine3d.animation.keys
{
   import alternativa.engine3d.animation.AnimationState;
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Matrix3D;
   import flash.geom.Orientation3D;
   import flash.geom.Vector3D;
   
   use namespace alternativa3d;
   
   public class TransformTrack extends Track
   {
      
      private static var tempQuat:Vector3D = new Vector3D();
      
      private static var temp:TransformKey = new TransformKey();
      
      private var keyList:TransformKey;
      
      public function TransformTrack(object:String)
      {
         super();
         this.object = object;
      }
      
      override alternativa3d function get keyFramesList() : Keyframe
      {
         return this.keyList;
      }
      
      private function normalizeQuat(quat:Vector3D) : void
      {
         var _loc2_:Number = quat.w * quat.w + quat.x * quat.x + quat.y * quat.y + quat.z * quat.z;
         if(_loc2_ == 0)
         {
            quat.w = 1;
         }
         else
         {
            _loc2_ = 1 / Math.sqrt(_loc2_);
            quat.w *= _loc2_;
            quat.x *= _loc2_;
            quat.y *= _loc2_;
            quat.z *= _loc2_;
         }
      }
      
      override alternativa3d function set keyFramesList(value:Keyframe) : void
      {
         this.keyList = TransformKey(value);
      }
      
      override alternativa3d function createKeyFrame() : Keyframe
      {
         return new TransformKey();
      }
      
      private function createQuatFromEuler(x:Number, y:Number, z:Number) : Vector3D
      {
         var _loc4_:Vector3D = new Vector3D();
         this.setQuatFromAxisAngle(_loc4_,1,0,0,x);
         this.setQuatFromAxisAngle(tempQuat,0,1,0,y);
         this.appendQuat(_loc4_,tempQuat);
         this.normalizeQuat(_loc4_);
         this.setQuatFromAxisAngle(tempQuat,0,0,1,z);
         this.appendQuat(_loc4_,tempQuat);
         this.normalizeQuat(_loc4_);
         return _loc4_;
      }
      
      private function setQuatFromAxisAngle(quat:Vector3D, x:Number, y:Number, z:Number, angle:Number) : void
      {
         quat.w = Math.cos(0.5 * angle);
         var _loc6_:Number = Math.sin(0.5 * angle) / Math.sqrt(x * x + y * y + z * z);
         quat.x = x * _loc6_;
         quat.y = y * _loc6_;
         quat.z = z * _loc6_;
      }
      
      private function appendQuat(quat:Vector3D, additive:Vector3D) : void
      {
         var _loc3_:Number = additive.w * quat.w - additive.x * quat.x - additive.y * quat.y - additive.z * quat.z;
         var _loc4_:Number = additive.w * quat.x + additive.x * quat.w + additive.y * quat.z - additive.z * quat.y;
         var _loc5_:Number = additive.w * quat.y + additive.y * quat.w + additive.z * quat.x - additive.x * quat.z;
         var _loc6_:Number = additive.w * quat.z + additive.z * quat.w + additive.x * quat.y - additive.y * quat.x;
         quat.w = _loc3_;
         quat.x = _loc4_;
         quat.y = _loc5_;
         quat.z = _loc6_;
      }
      
      override public function slice(start:Number, end:Number = 1.7976931348623157e+308) : Track
      {
         var _loc3_:TransformTrack = new TransformTrack(object);
         sliceImplementation(_loc3_,start,end);
         return _loc3_;
      }
      
      public function addKeyComponents(time:Number, x:Number = 0, y:Number = 0, z:Number = 0, rotationX:Number = 0, rotationY:Number = 0, rotationZ:Number = 0, scaleX:Number = 1, scaleY:Number = 1, scaleZ:Number = 1) : TransformKey
      {
         var _loc11_:TransformKey = new TransformKey();
         _loc11_._time = time;
         _loc11_.x = x;
         _loc11_.y = y;
         _loc11_.z = z;
         _loc11_.rotation = this.createQuatFromEuler(rotationX,rotationY,rotationZ);
         _loc11_.scaleX = scaleX;
         _loc11_.scaleY = scaleY;
         _loc11_.scaleZ = scaleZ;
         addKeyToList(_loc11_);
         return _loc11_;
      }
      
      override alternativa3d function interpolateKeyFrame(dest:Keyframe, a:Keyframe, b:Keyframe, value:Number) : void
      {
         TransformKey(dest).interpolate(TransformKey(a),TransformKey(b),value);
      }
      
      override alternativa3d function blend(time:Number, weight:Number, state:AnimationState) : void
      {
         var _loc4_:TransformKey = null;
         var _loc5_:TransformKey = this.keyList;
         while(_loc5_ != null && _loc5_._time < time)
         {
            _loc4_ = _loc5_;
            _loc5_ = _loc5_.next;
         }
         if(_loc4_ != null)
         {
            if(_loc5_ != null)
            {
               temp.interpolate(_loc4_,_loc5_,(time - _loc4_._time) / (_loc5_._time - _loc4_._time));
               state.addWeightedTransform(temp,weight);
            }
            else
            {
               state.addWeightedTransform(_loc4_,weight);
            }
         }
         else if(_loc5_ != null)
         {
            state.addWeightedTransform(_loc5_,weight);
         }
      }
      
      public function addKey(time:Number, matrix:Matrix3D) : TransformKey
      {
         var _loc3_:TransformKey = null;
         _loc3_ = new TransformKey();
         _loc3_._time = time;
         var _loc4_:Vector.<Vector3D> = matrix.decompose(Orientation3D.QUATERNION);
         _loc3_.x = _loc4_[0].x;
         _loc3_.y = _loc4_[0].y;
         _loc3_.z = _loc4_[0].z;
         _loc3_.rotation = _loc4_[1];
         _loc3_.scaleX = _loc4_[2].x;
         _loc3_.scaleY = _loc4_[2].y;
         _loc3_.scaleZ = _loc4_[2].z;
         addKeyToList(_loc3_);
         return _loc3_;
      }
   }
}

