package events
{
   import flash.events.Event;
   
   public class PeerStatusEvent extends Event
   {
      
      public static const §_-0w§:String = "connected";
      
      public static const §_-2§:String = "userAdded";
      
      public static const §_-Iy§:String = "userRemoved";
      
      public static const §_-KQ§:String = "userIdle";
      
      private var §_-GD§:Object;
      
      public function PeerStatusEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:Object = null)
      {
         super(param1,param2,param3);
         this.§_-GD§ = param4;
      }
      
      override public function clone() : Event
      {
         return new PeerStatusEvent(type,bubbles,cancelable,this.§_-GD§);
      }
      
      override public function toString() : String
      {
         return formatToString("PeerStatusEvent","type","bubbles","cancelable","eventPhase","info");
      }
      
      public function get info() : Object
      {
         return this.§_-GD§;
      }
      
      public function set info(param1:Object) : void
      {
         this.§_-GD§ = param1;
      }
   }
}

