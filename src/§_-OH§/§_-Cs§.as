package §_-OH§
{
   import alternativa.engine3d.animation.AnimationState;
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class §_-Cs§ extends §_-7z§
   {
      
      private static var §_-8d§:§_-8M§ = new §_-8M§();
      
      public var §_-1W§:String;
      
      alternativa3d var §_-K5§:§_-8M§;
      
      public function §_-Cs§(param1:String, param2:String)
      {
         super();
         this.§_-1W§ = param2;
         this.object = param1;
      }
      
      override alternativa3d function get keyFramesList() : §_-G4§
      {
         return this.§_-K5§;
      }
      
      override public function slice(param1:Number, param2:Number = 1.7976931348623157e+308) : §_-7z§
      {
         var _loc3_:§_-Cs§ = new §_-Cs§(object,this.§_-1W§);
         §_-E3§(_loc3_,param1,param2);
         return _loc3_;
      }
      
      override alternativa3d function set keyFramesList(param1:§_-G4§) : void
      {
         this.§_-K5§ = §_-8M§(param1);
      }
      
      override alternativa3d function blend(param1:Number, param2:Number, param3:AnimationState) : void
      {
         var _loc4_:§_-8M§ = null;
         if(this.§_-1W§ == null)
         {
            return;
         }
         var _loc5_:§_-8M§ = this.§_-K5§;
         while(_loc5_ != null && _loc5_.§_-MD§ < param1)
         {
            _loc4_ = _loc5_;
            _loc5_ = _loc5_.next;
         }
         if(_loc4_ != null)
         {
            if(_loc5_ != null)
            {
               §_-8d§.final(_loc4_,_loc5_,(param1 - _loc4_.§_-MD§) / (_loc5_.§_-MD§ - _loc4_.§_-MD§));
               param3.§_-H2§(this.§_-1W§,§_-8d§.§_-L7§,param2);
            }
            else
            {
               param3.§_-H2§(this.§_-1W§,_loc4_.§_-L7§,param2);
            }
         }
         else if(_loc5_ != null)
         {
            param3.§_-H2§(this.§_-1W§,_loc5_.§_-L7§,param2);
         }
      }
      
      override alternativa3d function createKeyFrame() : §_-G4§
      {
         return new §_-8M§();
      }
      
      public function §else §(param1:Number, param2:Number = 0) : §_-G4§
      {
         var _loc3_:§_-8M§ = new §_-8M§();
         _loc3_.§_-MD§ = param1;
         _loc3_.value = param2;
         §_-52§(_loc3_);
         return _loc3_;
      }
      
      override alternativa3d function interpolateKeyFrame(param1:§_-G4§, param2:§_-G4§, param3:§_-G4§, param4:Number) : void
      {
         §_-8M§(param1).final(§_-8M§(param2),§_-8M§(param3),param4);
      }
   }
}

