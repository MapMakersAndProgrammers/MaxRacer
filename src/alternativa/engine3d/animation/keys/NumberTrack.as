package alternativa.engine3d.animation.keys
{
   import alternativa.engine3d.animation.AnimationState;
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class NumberTrack extends Track
   {
      
      private static var §_-8d§:NumberKey = new NumberKey();
      
      public var §_-1W§:String;
      
      alternativa3d var §_-K5§:NumberKey;
      
      public function NumberTrack(param1:String, param2:String)
      {
         super();
         this.§_-1W§ = param2;
         this.object = param1;
      }
      
      override alternativa3d function get keyFramesList() : Keyframe
      {
         return this.§_-K5§;
      }
      
      override public function slice(param1:Number, param2:Number = 1.7976931348623157e+308) : Track
      {
         var _loc3_:NumberTrack = new NumberTrack(object,this.§_-1W§);
         §_-E3§(_loc3_,param1,param2);
         return _loc3_;
      }
      
      override alternativa3d function set keyFramesList(param1:Keyframe) : void
      {
         this.§_-K5§ = NumberKey(param1);
      }
      
      override alternativa3d function blend(param1:Number, param2:Number, param3:AnimationState) : void
      {
         var _loc4_:NumberKey = null;
         if(this.§_-1W§ == null)
         {
            return;
         }
         var _loc5_:NumberKey = this.§_-K5§;
         while(_loc5_ != null && _loc5_._time < param1)
         {
            _loc4_ = _loc5_;
            _loc5_ = _loc5_.next;
         }
         if(_loc4_ != null)
         {
            if(_loc5_ != null)
            {
               §_-8d§.interpolate(_loc4_,_loc5_,(param1 - _loc4_._time) / (_loc5_._time - _loc4_._time));
               param3.addWeightedNumber(this.§_-1W§,§_-8d§.§_-L7§,param2);
            }
            else
            {
               param3.addWeightedNumber(this.§_-1W§,_loc4_.§_-L7§,param2);
            }
         }
         else if(_loc5_ != null)
         {
            param3.addWeightedNumber(this.§_-1W§,_loc5_.§_-L7§,param2);
         }
      }
      
      override alternativa3d function createKeyFrame() : Keyframe
      {
         return new NumberKey();
      }
      
      public function §else §(param1:Number, param2:Number = 0) : Keyframe
      {
         var _loc3_:NumberKey = new NumberKey();
         _loc3_._time = param1;
         _loc3_.value = param2;
         §_-52§(_loc3_);
         return _loc3_;
      }
      
      override alternativa3d function interpolateKeyFrame(param1:Keyframe, param2:Keyframe, param3:Keyframe, param4:Number) : void
      {
         NumberKey(param1).interpolate(NumberKey(param2),NumberKey(param3),param4);
      }
   }
}

