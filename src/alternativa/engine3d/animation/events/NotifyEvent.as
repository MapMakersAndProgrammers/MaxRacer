package alternativa.engine3d.animation.events
{
   import alternativa.engine3d.animation.AnimationNotify;
   import flash.events.Event;
   
   public class NotifyEvent extends Event
   {
      
      public static const §_-7P§:String = "notify";
      
      public function NotifyEvent(param1:AnimationNotify)
      {
         super(§_-7P§);
      }
      
      public function get notify() : AnimationNotify
      {
         return AnimationNotify(target);
      }
   }
}

