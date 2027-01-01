package
{
   import flash.events.NetStatusEvent;
   import flash.net.NetConnection;
   import flash.net.NetStream;
   
   public class RealtimeChannel
   {
      
      public var peerID:String;
      
      private var §_-J7§:NetStream;
      
      private var §_-0F§:String;
      
      private var §_-NH§:Function;
      
      private var client:Object;
      
      public function RealtimeChannel(param1:NetConnection, param2:String, param3:String, param4:Object)
      {
         super();
         Logger.log("myPeerID: " + param3);
         Logger.log("new RealtimeChannel: " + param2);
         this.peerID = param2;
         this.§_-0F§ = param3;
         this.client = param4;
         this.§_-J7§ = new NetStream(param1,param2);
         this.§_-J7§.addEventListener(NetStatusEvent.NET_STATUS,this.netStatus,false,0,true);
         this.§_-J7§.client = param4;
         this.§_-J7§.play("media");
      }
      
      public function close() : void
      {
         this.§_-J7§.close();
      }
      
      public function §_-JJ§() : void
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

