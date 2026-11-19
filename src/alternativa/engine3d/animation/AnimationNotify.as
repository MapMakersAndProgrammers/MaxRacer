package alternativa.engine3d.animation
{
   import alternativa.engine3d.alternativa3d;
   import flash.events.EventDispatcher;
   
   use namespace alternativa3d;
   
   public class AnimationNotify extends EventDispatcher
   {
      
      alternativa3d var §_-2G§:AnimationNotify;
      
      public var name:String;
      
      alternativa3d var next:AnimationNotify;
      
      alternativa3d var §_-IL§:Number;
      
      alternativa3d var §_-MD§:Number = 0;
      
      public function AnimationNotify(param1:String)
      {
         super();
         this.name = param1;
      }
      
      public function get time() : Number
      {
         return this.§_-MD§;
      }
   }
}

