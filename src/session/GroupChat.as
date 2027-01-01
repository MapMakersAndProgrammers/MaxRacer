package session
{
   import events.PeerStatusEvent;
   import events.StatusInfoEvent;
   import flash.events.Event;
   import flash.events.NetStatusEvent;
   
   public class GroupChat extends UserList
   {
      
      private var §_-3c§:uint = 0;
      
      public var §_-Nq§:Array;
      
      public var §_-3R§:Array;
      
      public var §_-Oa§:String;
      
      private var §_-3j§:P2PSession;
      
      public function GroupChat(param1:P2PSession, param2:String, param3:String = null, param4:Object = null)
      {
         super(param1.§_-8j§,param2,param3,param4);
         this.§_-Cd§();
      }
      
      public function §_-0d§(param1:String) : void
      {
         var _loc2_:Object = new Object();
         _loc2_.message = param1;
         _loc2_.username = this.§_-3j§.§_-1X§.name;
         _loc2_.type = "chat";
         _loc2_.sequence = this.§_-3c§++;
         this.post(_loc2_);
         this.§ case§(_loc2_);
      }
      
      public function § case§(param1:Object) : void
      {
         dispatchEvent(new StatusInfoEvent(StatusInfoEvent.STATUS_INFO,param1.username + ": " + param1.message));
      }
      
      protected function §_-KZ§() : void
      {
         this.§_-3R§ = new Array();
         var _loc1_:int = 0;
         while(_loc1_ < this.§_-Nq§.length)
         {
            this.§_-3R§.push(this.§_-Nq§[_loc1_].name);
            _loc1_++;
         }
         this.§_-Oa§ = this.§_-3R§.join(", ");
      }
      
      protected function §_-Na§(param1:Object) : void
      {
         switch(param1.type)
         {
            case "chat":
               this.§ case§(param1);
         }
      }
      
      protected function §_-D1§(param1:NetStatusEvent) : void
      {
         switch(param1.info.code)
         {
            case "NetGroup.Connect.Success":
               this.§_-Cx§("Connected to private chat group");
               break;
            case "NetGroup.Posting.Notify":
               this.§_-Na§(param1.info.message);
         }
      }
      
      protected function §_-Cd§() : void
      {
         this.§_-Nq§ = new Array();
         addEventListener(PeerStatusEvent.CONNECTED,this.§_-33§,false,0,true);
         addEventListener(PeerStatusEvent.USER_ADDED,this.§_-33§,false,0,true);
         addEventListener(PeerStatusEvent.USER_REMOVED,this.§_-33§,false,0,true);
         addEventListener(PeerStatusEvent.USER_IDLE,this.§_-33§,false,0,true);
         addEventListener(NetStatusEvent.NET_STATUS,this.§_-D1§,false,0,true);
      }
      
      public function §_-33§(param1:PeerStatusEvent) : void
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
               this.§_-Nq§.push(_loc2_);
               this.§_-KZ§();
               break;
            case "userRemoved":
               _loc3_ = 0;
               while(_loc3_ < this.§_-Nq§.length)
               {
                  if(this.§_-Nq§[_loc3_].id == param1.info.id)
                  {
                     this.§_-Nq§.splice(_loc3_,1);
                     break;
                  }
                  _loc3_++;
               }
               this.§_-KZ§();
               break;
            case "userIdle":
               _loc4_ = 0;
               while(true)
               {
                  if(_loc4_ >= this.§_-Nq§.length)
                  {
                     break loop3;
                  }
                  if(this.§_-Nq§[_loc4_].id == param1.info.id)
                  {
                     break;
                  }
                  _loc4_++;
               }
               this.§_-Nq§[_loc4_].idle = new Date();
         }
         dispatchEvent(new Event(Event.CHANGE));
      }
      
      protected function §_-Cx§(param1:String) : void
      {
         dispatchEvent(new StatusInfoEvent(StatusInfoEvent.STATUS_INFO,param1));
      }
   }
}

