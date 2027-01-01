package realtimelib.events
{
   import flash.events.Event;
   
   public class PeerStatusEvent extends Event
   {
      
      public static const CONNECTED:String = "connected";
      
      public static const USER_ADDED:String = "userAdded";
      
      public static const USER_REMOVED:String = "userRemoved";
      
      public static const USER_IDLE:String = "userIdle";
      
      private var m_info:Object;
      
      public function PeerStatusEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:Object = null)
      {
         super(param1,param2,param3);
         this.m_info = param4;
      }
      
      override public function clone() : Event
      {
         return new PeerStatusEvent(type,bubbles,cancelable,this.m_info);
      }
      
      override public function toString() : String
      {
         return formatToString("PeerStatusEvent","type","bubbles","cancelable","eventPhase","info");
      }
      
      public function get info() : Object
      {
         return this.m_info;
      }
      
      public function set info(param1:Object) : void
      {
         this.m_info = param1;
      }
   }
}

