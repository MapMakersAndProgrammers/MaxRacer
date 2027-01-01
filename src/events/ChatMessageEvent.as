package events
{
   import flash.events.Event;
   
   public class ChatMessageEvent extends Event
   {
      
      public static const §_-04§:String = "chatMessage";
      
      public static const §_-4X§:String = "openPrivateChat";
      
      public var message:Object;
      
      public var §_-D2§:String;
      
      public var details:Object;
      
      public var §_-Hr§:Object;
      
      public function ChatMessageEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.message = param2;
      }
   }
}

