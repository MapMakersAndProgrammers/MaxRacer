package alternativa.engine3d.animation.keys
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class NumberKey extends Keyframe
   {
      
      alternativa3d var §_-L7§:Number = 0;
      
      alternativa3d var next:NumberKey;
      
      public function NumberKey()
      {
         super();
      }
      
      override alternativa3d function get nextKeyFrame() : Keyframe
      {
         return this.next;
      }
      
      public function interpolate(param1:NumberKey, param2:NumberKey, param3:Number) : void
      {
         this.§_-L7§ = (1 - param3) * param1.§_-L7§ + param3 * param2.§_-L7§;
      }
      
      override public function get value() : Object
      {
         return this.§_-L7§;
      }
      
      override public function set value(param1:Object) : void
      {
         this.§_-L7§ = Number(param1);
      }
      
      override alternativa3d function set nextKeyFrame(param1:Keyframe) : void
      {
         this.next = NumberKey(param1);
      }
   }
}

