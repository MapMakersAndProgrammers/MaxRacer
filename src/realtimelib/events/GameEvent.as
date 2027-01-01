package realtimelib.events
{
   import flash.events.Event;
   
   public class GameEvent extends Event
   {
      
      public static const START_GAME:String = "startGame";
      
      public static const GAME_OVER:String = "gameOver";
      
      public static const PLAYER_READY:String = "playerReady";
      
      public static const PLAYER_OUT:String = "playerOut";
      
      public var playerID:String;
      
      public var details:Object;
      
      public function GameEvent(param1:String, param2:String, param3:Object = null, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         this.playerID = param2;
         this.details = param3;
      }
   }
}

