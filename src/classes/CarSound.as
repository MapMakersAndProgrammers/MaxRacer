package classes
{
   import flash.geom.Vector3D;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class CarSound
   {
      
      [Embed(source="/_assets/1_classes.CarSound_SNDHorn_classes.CarSound_SNDHorn.mp3")]
      private static const SNDHorn:Class;
      
      public static var §_-Bn§:Number = 1;
      
      private static var §case§:Sound = new SNDHorn();
      
      private var §_-7F§:SoundChannel;
      
      public function CarSound()
      {
         super();
      }
      
      public function §_-Nr§() : void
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
         if(this.§_-7F§ != null)
         {
            if(this.§_-7F§.position > 2900)
            {
               this.§_-7F§.stop();
               this.§_-7F§ = null;
            }
            else
            {
               this.§_-7F§.soundTransform = new SoundTransform(_loc6_ * §_-Bn§,_loc7_);
            }
         }
      }
      
      public function dispose() : void
      {
         if(this.§_-7F§ != null)
         {
            this.§_-7F§.stop();
            this.§_-7F§ = null;
         }
      }
   }
}

