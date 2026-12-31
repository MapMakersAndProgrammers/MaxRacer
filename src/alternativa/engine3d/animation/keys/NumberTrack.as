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
      
      public function NumberTrack(object:String, property:String)
      {
         super();
         this.property = property;
         this.object = object;
      }
      
      override alternativa3d function get keyFramesList() : Keyframe
      {
         return this.keyList;
      }
      
      override public function slice(start:Number, end:Number = 1.7976931348623157e+308) : Track
      {
         var _loc3_:NumberTrack = new NumberTrack(object,this.property);
         sliceImplementation(_loc3_,start,end);
         return _loc3_;
      }
      
      override alternativa3d function set keyFramesList(value:Keyframe) : void
      {
         this.keyList = NumberKey(value);
      }
      
      override alternativa3d function blend(time:Number, weight:Number, state:AnimationState) : void
      {
         var _loc4_:NumberKey = null;
         if(this.property == null)
         {
            return;
         }
         var _loc5_:NumberKey = this.keyList;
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
               state.addWeightedNumber(this.property,temp._value,weight);
            }
            else
            {
               state.addWeightedNumber(this.property,_loc4_._value,weight);
            }
         }
         else if(_loc5_ != null)
         {
            state.addWeightedNumber(this.property,_loc5_._value,weight);
         }
      }
      
      override alternativa3d function createKeyFrame() : Keyframe
      {
         return new NumberKey();
      }
      
      public function addKey(time:Number, value:Number = 0) : Keyframe
      {
         var _loc3_:NumberKey = new NumberKey();
         _loc3_._time = time;
         _loc3_.value = value;
         addKeyToList(_loc3_);
         return _loc3_;
      }
      
      override alternativa3d function interpolateKeyFrame(dest:Keyframe, a:Keyframe, b:Keyframe, value:Number) : void
      {
         NumberKey(dest).interpolate(NumberKey(a),NumberKey(b),value);
      }
   }
}

