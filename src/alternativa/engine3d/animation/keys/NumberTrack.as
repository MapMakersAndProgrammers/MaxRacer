package alternativa.engine3d.animation.keys
{
   import alternativa.engine3d.animation.AnimationState;
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class NumberTrack extends Track
   {
      
      private static var temp:NumberKey = new NumberKey();
      
      public var property:String;
      
      alternativa3d var keyList:NumberKey;
      
      public function NumberTrack(param1:String, param2:String)
      {
         super();
         this.property = param2;
         this.object = param1;
      }
      
      override alternativa3d function get keyFramesList() : Keyframe
      {
         return this.keyList;
      }
      
      override public function slice(param1:Number, param2:Number = 1.7976931348623157e+308) : Track
      {
         var _loc3_:NumberTrack = new NumberTrack(object,this.property);
         sliceImplementation(_loc3_,param1,param2);
         return _loc3_;
      }
      
      override alternativa3d function set keyFramesList(param1:Keyframe) : void
      {
         this.keyList = NumberKey(param1);
      }
      
      override alternativa3d function blend(param1:Number, param2:Number, param3:AnimationState) : void
      {
         var _loc4_:NumberKey = null;
         if(this.property == null)
         {
            return;
         }
         var _loc5_:NumberKey = this.keyList;
         while(_loc5_ != null && _loc5_._time < param1)
         {
            _loc4_ = _loc5_;
            _loc5_ = _loc5_.next;
         }
         if(_loc4_ != null)
         {
            if(_loc5_ != null)
            {
               temp.interpolate(_loc4_,_loc5_,(param1 - _loc4_._time) / (_loc5_._time - _loc4_._time));
               param3.addWeightedNumber(this.property,temp._value,param2);
            }
            else
            {
               param3.addWeightedNumber(this.property,_loc4_._value,param2);
            }
         }
         else if(_loc5_ != null)
         {
            param3.addWeightedNumber(this.property,_loc5_._value,param2);
         }
      }
      
      override alternativa3d function createKeyFrame() : Keyframe
      {
         return new NumberKey();
      }
      
      public function addKey(param1:Number, param2:Number = 0) : Keyframe
      {
         var _loc3_:NumberKey = new NumberKey();
         _loc3_._time = param1;
         _loc3_.value = param2;
         addKeyToList(_loc3_);
         return _loc3_;
      }
      
      override alternativa3d function interpolateKeyFrame(param1:Keyframe, param2:Keyframe, param3:Keyframe, param4:Number) : void
      {
         NumberKey(param1).interpolate(NumberKey(param2),NumberKey(param3),param4);
      }
   }
}

