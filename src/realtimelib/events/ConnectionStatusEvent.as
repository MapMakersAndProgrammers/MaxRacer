package realtimelib.events
{
   import flash.events.Event;
   
   public class ConnectionStatusEvent extends Event
   {
      
      public static const STATUS_CHANGE:String = "statusChange";
      
      public static const UNINITIALIZED:uint = 13421772;
      
      public static const DISCONNECTED:uint = 16711680;
      
      public static const CONNECTING:uint = 16776960;
      
      public static const CONNECTED:uint = 32768;
      
      public static const CONNECTED_GROUP:uint = 65280;
      
      public static const FAILED:uint = 8388608;
      
      public var status:uint = 13421772;
      
      public function ConnectionStatusEvent(param1:String, param2:uint, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.status = param2;
      }
   }
}

