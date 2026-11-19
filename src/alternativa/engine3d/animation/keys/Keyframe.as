package alternativa.engine3d.animation.keys
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class Keyframe
   {
      
      alternativa3d var §_-MD§:Number = 0;
      
      public function Keyframe()
      {
         super();
      }
      
      alternativa3d function get nextKeyFrame() : Keyframe
      {
         return null;
      }
      
      public function get value() : Object
      {
         return null;
      }
      
      public function set value(param1:Object) : void
      {
      }
      
      alternativa3d function set nextKeyFrame(param1:Keyframe) : void
      {
      }
      
      public function toString() : String
      {
         return "[Keyframe time = " + this.§_-MD§.toFixed(2) + " value = " + this.value + "]";
      }
      
      public function get time() : Number
      {
         return this.§_-MD§;
      }
   }
}

