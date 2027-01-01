package realtimelib.events
{
   import flash.events.Event;
   
   public class StatusInfoEvent extends Event
   {
      
      public static const STATUS_INFO:String = "statusInfo";
      
      public var message:String;
      
      public function StatusInfoEvent(param1:String, param2:String, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.message = param2;
      }
   }
}

