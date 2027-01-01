package realtimelib
{
   import flash.events.NetStatusEvent;
   import flash.net.NetConnection;
   import flash.net.NetStream;
   
   public class RealtimeChannel
   {
      
      public var peerID:String;
      
      private var receiveStream:NetStream;
      
      private var myPeerID:String;
      
      private var receiveMovementCallback:Function;
      
      private var client:Object;
      
      public function RealtimeChannel(param1:NetConnection, param2:String, param3:String, param4:Object)
      {
         super();
         Logger.log("myPeerID: " + param3);
         Logger.log("new RealtimeChannel: " + param2);
         this.peerID = param2;
         this.myPeerID = param3;
         this.client = param4;
         this.receiveStream = new NetStream(param1,param2);
         this.receiveStream.addEventListener(NetStatusEvent.NET_STATUS,this.netStatus,false,0,true);
         this.receiveStream.client = param4;
         this.receiveStream.play("media");
      }
      
      public function close() : void
      {
         this.receiveStream.close();
      }
      
      public function name_JJ() : void
      {
      }
      
      protected function netStatus(param1:NetStatusEvent) : void
      {
         Logger.log("receiveStream: " + param1.info.code);
         var _loc2_:* = param1.info.code;
         switch(0)
         {
         }
      }
   }
}

