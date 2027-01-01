package session
{
   import events.StatusChangeEvent;
   import events.ChatMessageEvent;
   import events.StatusInfoEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.NetStatusEvent;
   import flash.net.GroupSpecifier;
   import flash.net.NetConnection;
   
   public class P2PSession extends EventDispatcher
   {
      
      public static var §_-Fd§:Boolean = false;
      
      private const §_-5D§:String = "rtmfp://p2p.rtmfp.net/";
      
      private const §_-7f§:String = "2237f854c6a521b2abdbe8ef-14778a1f3679";
      
      public var §_-8j§:NetConnection;
      
      public var §_-1X§:UserObject;
      
      public var status:uint;
      
      public var userName:String;
      
      public var §_-4l§:Object;
      
      public var §_-8m§:GroupChat;
      
      private var §_-3c§:uint = 0;
      
      public function P2PSession()
      {
         super();
      }
      
      public function connect() : void
      {
         this.§_-8j§ = new NetConnection();
         this.§_-8j§.addEventListener(NetStatusEvent.NET_STATUS,this.§_-D1§,false,0,true);
         this.§_-8j§.connect(this.§_-5D§ + this.§_-7f§);
         this.§_-Eh§(StatusChangeEvent.CONNECTING);
      }
      
      public function §_-0q§() : void
      {
         this.§_-8j§.close();
         this.§_-8j§ = null;
      }
      
      public function join() : void
      {
         this.§_-1X§ = new UserObject();
         this.§_-1X§.name = this.userName;
         this.§_-1X§.details = this.§_-4l§;
         this.§_-8m§ = new GroupChat(this,this.§_-7v§().groupspecWithAuthorizations(),this.§_-1X§.name,this.§_-1X§.details);
         this.§_-8m§.addEventListener(NetStatusEvent.NET_STATUS,this.§_-D1§,false,0,true);
      }
      
      public function openPrivateChat(param1:Vector.<UserObject>) : void
      {
         var _loc6_:Object = null;
         var _loc2_:String = "GROUP" + Math.round(Math.random() * 100000);
         var _loc3_:Array = new Array();
         var _loc4_:uint = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_.push(param1[_loc4_].name);
            _loc4_++;
         }
         _loc3_.sort();
         _loc2_ = _loc3_.join("/");
         var _loc5_:uint = 0;
         while(_loc5_ < param1.length)
         {
            _loc6_ = new Object();
            _loc6_.username = this.§_-1X§.name;
            _loc6_.type = "openPrivateChat";
            _loc6_.sender = this.§_-1X§;
            _loc6_.sequence = this.§_-3c§++;
            _loc6_.withUsers = param1;
            _loc6_.groupName = _loc2_;
            this.§_-FJ§("chatSendPrivate " + param1[_loc5_].address + " - " + _loc6_.type);
            this.§_-FJ§(this.§_-8m§.sendToNearest(_loc6_,this.§_-8m§.convertPeerIDToGroupAddress(param1[_loc5_].id)));
            _loc5_++;
         }
      }
      
      public function openPrivateChatReceive(param1:Object) : void
      {
         this.§_-Cx§("openPrivateChatReceive");
         dispatchEvent(new ChatMessageEvent(ChatMessageEvent.OPEN_PRIVATE_CHAT,param1));
      }
      
      public function §_-Hf§() : Number
      {
         if(this.§_-8m§ == null)
         {
            return 0;
         }
         return this.§_-8m§.estimatedMemberCount;
      }
      
      public function §_-08§() : Number
      {
         if(this.§_-8m§ == null)
         {
            return 0;
         }
         return this.§_-8m§.neighborCount;
      }
      
      protected function onConnect() : void
      {
         this.join();
      }
      
      protected function §_-0a§() : void
      {
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      public function §_-Ea§() : void
      {
         this.§_-1X§.id = this.§_-8j§.nearID;
         this.§_-1X§.address = this.§_-8m§.convertPeerIDToGroupAddress(this.§_-8j§.nearID);
         this.§_-FJ§("_");
         this.§_-FJ§("groupAddress: " + this.§_-1X§.address);
         this.§_-FJ§("_");
         this.§_-FJ§("peerID: " + this.§_-1X§.id);
         this.§_-FJ§("_");
         dispatchEvent(new Event(Event.CONNECT));
      }
      
      public function §_-6L§() : UserObject
      {
         return this.§_-1X§;
      }
      
      public function get §_-B2§() : Boolean
      {
         if(this.status == StatusChangeEvent.CONNECTED_GROUP)
         {
            return true;
         }
         return false;
      }
      
      public function set §_-B2§(param1:Boolean) : void
      {
      }
      
      public function §_-7v§() : GroupSpecifier
      {
         var _loc1_:GroupSpecifier = new GroupSpecifier("test123");
         _loc1_.postingEnabled = true;
         _loc1_.serverChannelEnabled = true;
         _loc1_.routingEnabled = true;
         return _loc1_;
      }
      
      protected function §_-Cx§(param1:String) : void
      {
         dispatchEvent(new StatusInfoEvent(StatusInfoEvent.STATUS_INFO,param1));
      }
      
      protected function §_-FJ§(param1:String) : void
      {
         if(§_-Fd§)
         {
            this.§_-Cx§(param1);
         }
      }
      
      protected function §_-Eh§(param1:uint) : void
      {
         this.status = param1;
         dispatchEvent(new StatusChangeEvent(StatusChangeEvent.STATUS_CHANGE,param1));
      }
      
      public function §_-D1§(param1:NetStatusEvent) : void
      {
         trace(param1.info.code);
         if(§_-Fd§)
         {
            this.§_-Cx§(param1.info.code);
         }
         switch(param1.info.code)
         {
            case "NetConnection.Connect.Success":
               this.§_-Cx§("- Connected to Adobe Stratus -");
               this.§_-Eh§(StatusChangeEvent.CONNECTED);
               this.onConnect();
               break;
            case "NetConnection.Connect.Closed":
               this.§_-Eh§(StatusChangeEvent.DISCONNECTED);
               this.§_-Cx§("- Disconnected -");
               this.§_-0a§();
               break;
            case "NetConnection.Connect.Failed":
               this.§_-Eh§(StatusChangeEvent.FAILED);
               break;
            case "NetConnection.Connect.Rejected":
            case "NetConnection.Connect.AppShutdown":
            case "NetConnection.Connect.InvalidApp":
               this.§_-0a§();
               break;
            case "NetGroup.Connect.Success":
               this.§_-Ea§();
               this.§_-Cx§("- Joined Group -");
               this.§_-Eh§(StatusChangeEvent.CONNECTED_GROUP);
               break;
            case "NetGroup.Connect.Rejected":
               trace("Rejected group: " + param1.info.group);
            case "NetGroup.Connect.Failed":
               this.§_-Eh§(StatusChangeEvent.CONNECTED);
               this.§_-0a§();
               break;
            case "NetGroup.SendTo.Notify":
               switch(param1.info.message.type)
               {
                  case "openPrivateChat":
                     this.openPrivateChatReceive(param1.info.message);
               }
         }
      }
   }
}

