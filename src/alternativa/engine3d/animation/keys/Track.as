package alternativa.engine3d.animation.keys
{
   import alternativa.engine3d.animation.AnimationState;
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class Track
   {
      
      alternativa3d var _length:Number = 0;
      
      public var object:String;
      
      public function Track()
      {
         super();
      }
      
      alternativa3d function get keyFramesList() : Keyframe
      {
         return null;
      }
      
      alternativa3d function sliceImplementation(param1:Track, param2:Number, param3:Number) : void
      {
         var _loc5_:Keyframe = null;
         var _loc8_:Keyframe = null;
         var _loc4_:Number = param2 > 0 ? param2 : 0;
         var _loc6_:Keyframe = this.keyFramesList;
         var _loc7_:Keyframe = this.createKeyFrame();
         while(_loc6_ != null && _loc6_._time <= param2)
         {
            _loc5_ = _loc6_;
            _loc6_ = _loc6_.nextKeyFrame;
         }
         if(_loc5_ != null)
         {
            if(_loc6_ != null)
            {
               this.interpolateKeyFrame(_loc7_,_loc5_,_loc6_,(param2 - _loc5_._time) / (_loc6_._time - _loc5_._time));
               _loc7_._time = param2 - _loc4_;
            }
            else
            {
               this.interpolateKeyFrame(_loc7_,_loc7_,_loc5_,1);
            }
         }
         else
         {
            if(_loc6_ == null)
            {
               return;
            }
            this.interpolateKeyFrame(_loc7_,_loc7_,_loc6_,1);
            _loc7_._time = _loc6_._time - _loc4_;
            _loc5_ = _loc6_;
            _loc6_ = _loc6_.nextKeyFrame;
         }
         param1.keyFramesList = _loc7_;
         if(_loc6_ == null || param3 <= param2)
         {
            param1._length = _loc7_._time <= 0 ? 0 : _loc7_._time;
            return;
         }
         while(_loc6_ != null && _loc6_._time <= param3)
         {
            _loc8_ = this.createKeyFrame();
            this.interpolateKeyFrame(_loc8_,_loc8_,_loc6_,1);
            _loc8_._time = _loc6_._time - _loc4_;
            _loc7_.nextKeyFrame = _loc8_;
            _loc7_ = _loc8_;
            _loc5_ = _loc6_;
            _loc6_ = _loc6_.nextKeyFrame;
         }
         if(_loc6_ != null)
         {
            _loc8_ = this.createKeyFrame();
            this.interpolateKeyFrame(_loc8_,_loc5_,_loc6_,(param3 - _loc5_._time) / (_loc6_._time - _loc5_._time));
            _loc8_._time = param3 - _loc4_;
            _loc7_.nextKeyFrame = _loc8_;
         }
         if(_loc8_ != null)
         {
            param1._length = _loc8_._time <= 0 ? 0 : _loc8_._time;
         }
      }
      
      public function get length() : Number
      {
         return this._length;
      }
      
      alternativa3d function set keyFramesList(param1:Keyframe) : void
      {
      }
      
      alternativa3d function interpolateKeyFrame(param1:Keyframe, param2:Keyframe, param3:Keyframe, param4:Number) : void
      {
      }
      
      alternativa3d function blend(param1:Number, param2:Number, param3:AnimationState) : void
      {
      }
      
      public function slice(param1:Number, param2:Number = 1.7976931348623157e+308) : Track
      {
         return null;
      }
      
      public function get keys() : Vector.<Keyframe>
      {
         var _loc1_:Vector.<Keyframe> = new Vector.<Keyframe>();
         var _loc2_:int = 0;
         var _loc3_:Keyframe = this.keyFramesList;
         while(_loc3_ != null)
         {
            _loc1_[_loc2_] = _loc3_;
            _loc2_++;
            _loc3_ = _loc3_.nextKeyFrame;
         }
         return _loc1_;
      }
      
      alternativa3d function addKeyToList(param1:Keyframe) : void
      {
         var _loc3_:Keyframe = null;
         var _loc2_:Number = param1._time;
         if(this.keyFramesList == null)
         {
            this.keyFramesList = param1;
            this._length = _loc2_ <= 0 ? 0 : _loc2_;
            return;
         }
         if(this.keyFramesList._time > _loc2_)
         {
            param1.nextKeyFrame = this.keyFramesList;
            this.keyFramesList = param1;
            return;
         }
         _loc3_ = this.keyFramesList;
         while(_loc3_.nextKeyFrame != null && _loc3_.nextKeyFrame._time <= _loc2_)
         {
            _loc3_ = _loc3_.nextKeyFrame;
         }
         if(_loc3_.nextKeyFrame == null)
         {
            _loc3_.nextKeyFrame = param1;
            this._length = _loc2_ <= 0 ? 0 : _loc2_;
         }
         else
         {
            param1.nextKeyFrame = _loc3_.nextKeyFrame;
            _loc3_.nextKeyFrame = param1;
         }
      }
      
      alternativa3d function createKeyFrame() : Keyframe
      {
         return null;
      }
      
      public function removeKey(param1:Keyframe) : Keyframe
      {
         var _loc2_:Keyframe = null;
         if(this.keyFramesList != null)
         {
            if(this.keyFramesList == param1)
            {
               this.keyFramesList = this.keyFramesList.nextKeyFrame;
               if(this.keyFramesList == null)
               {
                  this._length = 0;
               }
               return param1;
            }
            _loc2_ = this.keyFramesList;
            while(_loc2_.nextKeyFrame != null && _loc2_.nextKeyFrame != param1)
            {
               _loc2_ = _loc2_.nextKeyFrame;
            }
            if(_loc2_.nextKeyFrame == param1)
            {
               if(param1.nextKeyFrame == null)
               {
                  this._length = _loc2_._time <= 0 ? 0 : _loc2_._time;
               }
               _loc2_.nextKeyFrame = param1.nextKeyFrame;
               return param1;
            }
         }
         throw new Error("Key not found");
      }
   }
}

