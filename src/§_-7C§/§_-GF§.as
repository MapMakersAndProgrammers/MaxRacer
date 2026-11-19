package §_-7C§
{
   import alternativa.engine3d.animation.AnimationNotify;
   import flash.events.Event;
   
   public class §_-GF§ extends Event
   {
      
      public static const §_-7P§:String = "notify";
      
      public function §_-GF§(param1:AnimationNotify)
      {
         super(§_-7P§);
      }
      
      public function get notify() : AnimationNotify
      {
         return AnimationNotify(target);
      }
   }
}

