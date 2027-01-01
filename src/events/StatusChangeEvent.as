package events
{
   import flash.events.Event;
   
   public class StatusChangeEvent extends Event
   {
      
      public static const §_-FL§:String = "statusChange";
      
      public static const §_-Op§:uint = 13421772;
      
      public static const §_-6l§:uint = 16711680;
      
      public static const §_-FO§:uint = 16776960;
      
      public static const §_-0w§:uint = 32768;
      
      public static const §_-P3§:uint = 65280;
      
      public static const §_-Ml§:uint = 8388608;
      
      public var §_-F2§:uint = 13421772;
      
      public function StatusChangeEvent(param1:String, param2:uint, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.§_-F2§ = param2;
      }
   }
}

