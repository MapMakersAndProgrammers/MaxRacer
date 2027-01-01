package realtimelib.events
{
   import flash.events.Event;
   
   public class ChatMessageEvent extends Event
   {
      
      public static const CHAT_MESSAGE:String = "chatMessage";
      
      public static const OPEN_PRIVATE_CHAT:String = "openPrivateChat";
      
      public var message:Object;
      
      public var userName:String;
      
      public var details:Object;
      
      public var receiver:Object;
      
      public function ChatMessageEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.message = param2;
      }
   }
}

