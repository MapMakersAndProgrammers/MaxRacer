package
{
   import session.P2PSession;
   import flash.events.NetStatusEvent;
   import flash.net.NetStream;
   
   public class RealtimeChannelManager
   {
      
      public var §_-BM§:Vector.<RealtimeChannel>;
      
      private var p2pSession:P2PSession;
      
      public var §_-KS§:NetStream;
      
      public function RealtimeChannelManager(param1:P2PSession)
      {
         super();
         this.p2pSession = param1;
         this.§_-BM§ = new Vector.<RealtimeChannel>();
         this.initSendStream();
      }
      
      private function initSendStream() : void
      {
         var sendStreamClient:Object;
         Logger.log("initSendStream");
         this.§_-KS§ = new NetStream(this.p2pSession.connection,NetStream.DIRECT_CONNECTIONS);
         this.§_-KS§.addEventListener(NetStatusEvent.NET_STATUS,this.netStatus,false,0,true);
         this.§_-KS§.publish("media");
         sendStreamClient = new Object();
         sendStreamClient.onPeerConnect = function(param1:NetStream):Boolean
         {
            Logger.log("onPeerConnect " + param1.farID);
            return true;
         };
         this.§_-KS§.client = sendStreamClient;
      }
      
      public function §_-0G§(param1:String, param2:Object) : void
      {
         Logger.log("addRealtimeChannel: " + param1);
         var _loc3_:RealtimeChannel = new RealtimeChannel(this.p2pSession.connection,param1,this.p2pSession.myUser.id,param2);
         this.§_-BM§.push(_loc3_);
      }
      
      public function §class§(param1:String) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this.§_-BM§.length)
         {
            if(this.§_-BM§[_loc2_].peerID == param1)
            {
               this.§_-BM§[_loc2_].close();
               this.§_-BM§.splice(_loc2_,1);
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

