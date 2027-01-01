package realtimelib.session
{
   import realtimelib.events.ConnectionStatusEvent;
   import realtimelib.events.ChatMessageEvent;
   import realtimelib.events.StatusInfoEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.NetStatusEvent;
   import flash.net.GroupSpecifier;
   import flash.net.NetConnection;
   
   public class P2PSession extends EventDispatcher
   {
      
      public static var debugMode:Boolean = false;
      
      private const SERVER_ADDRESS:String = "rtmfp://p2p.rtmfp.net/";
      
      private const DEVELOPER_KEY:String = "2237f854c6a521b2abdbe8ef-14778a1f3679";
      
      public var connection:NetConnection;
      
      public var myUser:UserObject;
      
      public var status:uint;
      
      public var userName:String;
      
      public var userDetails:Object;
      
      public var mainChat:GroupChat;
      
      private var chatSequence:uint = 0;
      
      public function P2PSession()
      {
         super();
      }
      
      public function connect() : void
      {
         this.connection = new NetConnection();
         this.connection.addEventListener(NetStatusEvent.NET_STATUS,this.netStatus,false,0,true);
         this.connection.connect(this.SERVER_ADDRESS + this.DEVELOPER_KEY);
         this.changeStatus(ConnectionStatusEvent.CONNECTING);
      }
      
      public function disconnect() : void
      {
         this.connection.close();
         this.connection = null;
      }
      
      public function join() : void
      {
         this.myUser = new UserObject();
         this.myUser.name = this.userName;
         this.myUser.details = this.userDetails;
         this.mainChat = new GroupChat(this,this.getGroupSpec().groupspecWithAuthorizations(),this.myUser.name,this.myUser.details);
         this.mainChat.addEventListener(NetStatusEvent.NET_STATUS,this.netStatus,false,0,true);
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
            _loc6_.username = this.myUser.name;
            _loc6_.type = "openPrivateChat";
            _loc6_.sender = this.myUser;
            _loc6_.sequence = this.chatSequence++;
            _loc6_.withUsers = param1;
            _loc6_.groupName = _loc2_;
            this.debugWrite("chatSendPrivate " + param1[_loc5_].address + " - " + _loc6_.type);
            this.debugWrite(this.mainChat.sendToNearest(_loc6_,this.mainChat.convertPeerIDToGroupAddress(param1[_loc5_].id)));
            _loc5_++;
         }
      }
      
      public function openPrivateChatReceive(param1:Object) : void
      {
         this.statusWrite("openPrivateChatReceive");
         dispatchEvent(new ChatMessageEvent(ChatMessageEvent.OPEN_PRIVATE_CHAT,param1));
      }
      
      public function getUserCount() : Number
      {
         if(this.mainChat == null)
         {
            return 0;
         }
         return this.mainChat.estimatedMemberCount;
      }
      
      public function getNeighborCount() : Number
      {
         if(this.mainChat == null)
         {
            return 0;
         }
         return this.mainChat.neighborCount;
      }
      
      protected function onConnect() : void
      {
         this.join();
      }
      
      protected function onDisconnect() : void
      {
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      public function onNetGroupConnect() : void
      {
         this.myUser.id = this.connection.nearID;
         this.myUser.address = this.mainChat.convertPeerIDToGroupAddress(this.connection.nearID);
         this.debugWrite("_");
         this.debugWrite("groupAddress: " + this.myUser.address);
         this.debugWrite("_");
         this.debugWrite("peerID: " + this.myUser.id);
         this.debugWrite("_");
         dispatchEvent(new Event(Event.CONNECT));
      }
      
      public function returnUser() : UserObject
      {
         return this.myUser;
      }
      
      public function get isConnected() : Boolean
      {
         if(this.status == ConnectionStatusEvent.CONNECTED_GROUP)
         {
            return true;
         }
         return false;
      }
      
      public function set isConnected(param1:Boolean) : void
      {
      }
      
      public function getGroupSpec() : GroupSpecifier
      {
         var _loc1_:GroupSpecifier = new GroupSpecifier("test123");
         _loc1_.postingEnabled = true;
         _loc1_.serverChannelEnabled = true;
         _loc1_.routingEnabled = true;
         return _loc1_;
      }
      
      protected function statusWrite(param1:String) : void
      {
         dispatchEvent(new StatusInfoEvent(StatusInfoEvent.STATUS_INFO,param1));
      }
      
      protected function debugWrite(param1:String) : void
      {
         if(debugMode)
         {
            this.statusWrite(param1);
         }
      }
      
      protected function changeStatus(param1:uint) : void
      {
         this.status = param1;
         dispatchEvent(new ConnectionStatusEvent(ConnectionStatusEvent.STATUS_CHANGE,param1));
      }
      
      public function netStatus(param1:NetStatusEvent) : void
      {
         trace(param1.info.code);
         if(debugMode)
         {
            this.statusWrite(param1.info.code);
         }
         switch(param1.info.code)
         {
            case "NetConnection.Connect.Success":
               this.statusWrite("- Connected to Adobe Stratus -");
               this.changeStatus(ConnectionStatusEvent.CONNECTED);
               this.onConnect();
               break;
            case "NetConnection.Connect.Closed":
               this.changeStatus(ConnectionStatusEvent.DISCONNECTED);
               this.statusWrite("- Disconnected -");
               this.onDisconnect();
               break;
            case "NetConnection.Connect.Failed":
               this.changeStatus(ConnectionStatusEvent.FAILED);
               break;
            case "NetConnection.Connect.Rejected":
            case "NetConnection.Connect.AppShutdown":
            case "NetConnection.Connect.InvalidApp":
               this.onDisconnect();
               break;
            case "NetGroup.Connect.Success":
               this.onNetGroupConnect();
               this.statusWrite("- Joined Group -");
               this.changeStatus(ConnectionStatusEvent.CONNECTED_GROUP);
               break;
            case "NetGroup.Connect.Rejected":
               trace("Rejected group: " + param1.info.group);
            case "NetGroup.Connect.Failed":
               this.changeStatus(ConnectionStatusEvent.CONNECTED);
               this.onDisconnect();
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

