package
{
   import flash.events.Event;
   
   public class GameEvent extends Event
   {
      
      public static const §_-3-§:String = "startGame";
      
      public static const §_-7B§:String = "gameOver";
      
      public static const §do §:String = "playerReady";
      
      public static const §_-4O§:String = "playerOut";
      
      public var §_-Kq§:String;
      
      public var details:Object;
      
      public function GameEvent(param1:String, param2:String, param3:Object = null, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         this.§_-Kq§ = param2;
         this.details = param3;
      }
   }
}

