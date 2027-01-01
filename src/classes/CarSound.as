package classes
{
   import flash.geom.Vector3D;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class CarSound
   {
      
      [Embed(source="/_assets/SNDHorn.mp3")]
      private static const SNDHorn:Class;
      
      public static var volume:Number = 1;
      
      private static var hornSound:Sound = new SNDHorn();
      
      private var soundChannel:SoundChannel;
      
      public function CarSound()
      {
         super();
      }
      
      public function playHorn() : void
      {
      }
      
      public function update(param1:Number, param2:Number, param3:Vector3D, param4:Vector3D, param5:Vector3D) : void
      {
         var _loc12_:Number = NaN;
         var _loc6_:Number = 1;
         var _loc7_:Number = 0;
         var _loc8_:Vector3D = param5.subtract(param3);
         var _loc9_:Number = _loc8_.length;
         if(_loc9_ > 500)
         {
            _loc9_ = 500;
         }
         if(_loc9_ > 7)
         {
            _loc12_ = 1 - (_loc9_ - 7) / 493;
            _loc6_ = _loc12_ * _loc12_;
            _loc8_.normalize();
            _loc7_ = _loc8_.dotProduct(param4) * (1 - _loc12_ * _loc12_ * _loc12_ * _loc12_);
         }
         if(this.soundChannel != null)
         {
            if(this.soundChannel.position > 2900)
            {
               this.soundChannel.stop();
               this.soundChannel = null;
            }
            else
            {
               this.soundChannel.soundTransform = new SoundTransform(_loc6_ * volume,_loc7_);
            }
         }
      }
      
      public function dispose() : void
      {
         if(this.soundChannel != null)
         {
            this.soundChannel.stop();
            this.soundChannel = null;
         }
      }
   }
}

