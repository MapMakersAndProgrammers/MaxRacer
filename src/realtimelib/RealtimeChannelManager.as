package realtimelib
{
   import realtimelib.session.P2PSession;
   import flash.events.NetStatusEvent;
   import flash.net.NetStream;
   
   public class RealtimeChannelManager
   {
      
      public var realtimeChannels:Vector.<RealtimeChannel>;
      
      private var p2pSession:P2PSession;
      
      public var sendStream:NetStream;
      
      public function RealtimeChannelManager(param1:P2PSession)
      {
         super();
         this.p2pSession = param1;
         this.realtimeChannels = new Vector.<RealtimeChannel>();
         this.initSendStream();
      }
      
      private function initSendStream() : void
      {
         var sendStreamClient:Object;
         Logger.log("initSendStream");
         this.sendStream = new NetStream(this.p2pSession.connection,NetStream.DIRECT_CONNECTIONS);
         this.sendStream.addEventListener(NetStatusEvent.NET_STATUS,this.netStatus,false,0,true);
         this.sendStream.publish("media");
         sendStreamClient = new Object();
         sendStreamClient.onPeerConnect = function(param1:NetStream):Boolean
         {
            Logger.log("onPeerConnect " + param1.farID);
            return true;
         };
         this.sendStream.client = sendStreamClient;
      }
      
      public function addRealtimeChannel(param1:String, param2:Object) : void
      {
         Logger.log("addRealtimeChannel: " + param1);
         var _loc3_:RealtimeChannel = new RealtimeChannel(this.p2pSession.connection,param1,this.p2pSession.myUser.id,param2);
         this.realtimeChannels.push(_loc3_);
      }
      
      public function removeRealtimeChannel(param1:String) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this.realtimeChannels.length)
         {
            if(this.realtimeChannels[_loc2_].peerID == param1)
            {
               this.realtimeChannels[_loc2_].close();
               this.realtimeChannels.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
      }
      
      protected function netStatus(param1:NetStatusEvent) : void
      {
         Logger.log("SendStream: " + param1.info.code);
         var _loc2_:* = param1.info.code;
         switch(0)
         {
         }
      }
   }
}

