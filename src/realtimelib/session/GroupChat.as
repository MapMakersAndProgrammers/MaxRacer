package realtimelib.session
{
   import realtimelib.events.PeerStatusEvent;
   import realtimelib.events.StatusInfoEvent;
   import flash.events.Event;
   import flash.events.NetStatusEvent;
   
   public class GroupChat extends UserList
   {
      
      private var chatSequence:uint = 0;
      
      public var groupUserList:Array;
      
      public var userNames:Array;
      
      public var userNamesString:String;
      
      private var p2pSession:P2PSession;
      
      public function GroupChat(param1:P2PSession, param2:String, param3:String = null, param4:Object = null)
      {
         super(param1.connection,param2,param3,param4);
         this.setupUserList();
      }
      
      public function chatSend(param1:String) : void
      {
         var _loc2_:Object = new Object();
         _loc2_.message = param1;
         _loc2_.username = this.p2pSession.myUser.name;
         _loc2_.type = "chat";
         _loc2_.sequence = this.chatSequence++;
         this.post(_loc2_);
         this.chatReceive(_loc2_);
      }
      
      public function chatReceive(param1:Object) : void
      {
         dispatchEvent(new StatusInfoEvent(StatusInfoEvent.STATUS_INFO,param1.username + ": " + param1.message));
      }
      
      protected function updateUserNames() : void
      {
         this.userNames = new Array();
         var _loc1_:int = 0;
         while(_loc1_ < this.groupUserList.length)
         {
            this.userNames.push(this.groupUserList[_loc1_].name);
            _loc1_++;
         }
         this.userNamesString = this.userNames.join(", ");
      }
      
      protected function onPosting(param1:Object) : void
      {
         switch(param1.type)
         {
            case "chat":
               this.chatReceive(param1);
         }
      }
      
      protected function netStatus(param1:NetStatusEvent) : void
      {
         switch(param1.info.code)
         {
            case "NetGroup.Connect.Success":
               this.statusWrite("Connected to private chat group");
               break;
            case "NetGroup.Posting.Notify":
               this.onPosting(param1.info.message);
         }
      }
      
      protected function setupUserList() : void
      {
         this.groupUserList = new Array();
         addEventListener(PeerStatusEvent.CONNECTED,this.userListUpdate,false,0,true);
         addEventListener(PeerStatusEvent.USER_ADDED,this.userListUpdate,false,0,true);
         addEventListener(PeerStatusEvent.USER_REMOVED,this.userListUpdate,false,0,true);
         addEventListener(PeerStatusEvent.USER_IDLE,this.userListUpdate,false,0,true);
         addEventListener(NetStatusEvent.NET_STATUS,this.netStatus,false,0,true);
      }
      
      public function userListUpdate(param1:PeerStatusEvent) : void
      {
         var _loc2_:UserObject = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         loop3:
         switch(param1.type)
         {
            case "userAdded":
               _loc2_ = new UserObject();
               _loc2_.address = param1.info.address;
               _loc2_.id = param1.info.id;
               _loc2_.name = param1.info.name;
               _loc2_.stamp = param1.info.stamp;
               _loc2_.details = param1.info.details;
               _loc2_.idle = new Date();
               this.groupUserList.push(_loc2_);
               this.updateUserNames();
               break;
            case "userRemoved":
               _loc3_ = 0;
               while(_loc3_ < this.groupUserList.length)
               {
                  if(this.groupUserList[_loc3_].id == param1.info.id)
                  {
                     this.groupUserList.splice(_loc3_,1);
                     break;
                  }
                  _loc3_++;
               }
               this.updateUserNames();
               break;
            case "userIdle":
               _loc4_ = 0;
               while(true)
               {
                  if(_loc4_ >= this.groupUserList.length)
                  {
                     break loop3;
                  }
                  if(this.groupUserList[_loc4_].id == param1.info.id)
                  {
                     break;
                  }
                  _loc4_++;
               }
               this.groupUserList[_loc4_].idle = new Date();
         }
         dispatchEvent(new Event(Event.CHANGE));
      }
      
      protected function statusWrite(param1:String) : void
      {
         dispatchEvent(new StatusInfoEvent(StatusInfoEvent.STATUS_INFO,param1));
      }
   }
}

