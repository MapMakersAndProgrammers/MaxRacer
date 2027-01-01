package
{
   import session.P2PSession;
   import flash.events.NetStatusEvent;
   import flash.net.NetStream;
   
   public class RealtimeChannelManager
   {
      
      public var §_-BM§:Vector.<RealtimeChannel>;
      
      private var §_-3j§:P2PSession;
      
      public var §_-KS§:NetStream;
      
      public function RealtimeChannelManager(param1:P2PSession)
      {
         super();
         this.§_-3j§ = param1;
         this.§_-BM§ = new Vector.<RealtimeChannel>();
         this.initSendStream();
      }
      
      private function initSendStream() : void
      {
         var sendStreamClient:Object;
         §_-BY§.log("initSendStream");
         this.§_-KS§ = new NetStream(this.§_-3j§.§_-8j§,NetStream.DIRECT_CONNECTIONS);
         this.§_-KS§.addEventListener(NetStatusEvent.NET_STATUS,this.§_-D1§,false,0,true);
         this.§_-KS§.publish("media");
         sendStreamClient = new Object();
         sendStreamClient.onPeerConnect = function(param1:NetStream):Boolean
         {
            §_-BY§.log("onPeerConnect " + param1.farID);
            return true;
         };
         this.§_-KS§.client = sendStreamClient;
      }
      
      public function §_-0G§(param1:String, param2:Object) : void
      {
         §_-BY§.log("addRealtimeChannel: " + param1);
         var _loc3_:RealtimeChannel = new RealtimeChannel(this.§_-3j§.§_-8j§,param1,this.§_-3j§.§_-1X§.id,param2);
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
      
      protected function §_-D1§(param1:NetStatusEvent) : void
      {
         §_-BY§.log("SendStream: " + param1.info.code);
         var _loc2_:* = param1.info.code;
         switch(0)
         {
         }
      }
   }
}

