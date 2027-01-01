package realtimelib.session
{
   import realtimelib.events.PeerStatusEvent;
   import flash.events.NetStatusEvent;
   import flash.events.TimerEvent;
   import flash.net.NetConnection;
   import flash.net.NetGroup;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class UserList extends NetGroup
   {
      
      private var m_nearID:String;
      
      private var m_sequenceNumber:uint;
      
      private var m_neighbored:Boolean;
      
      private var m_userName:String;
      
      private var m_groupAddress:String;
      
      private var m_userList:Object;
      
      private var m_keepAliveTimer:Timer;
      
      private var m_expireTimer:Timer;
      
      private var m_expired:Number;
      
      private var m_idle:Number;
      
      private var m_scaleFactor:int = 0;
      
      private var m_scalePercent:Number = 0.25;
      
      private var m_userDetails:Object;
      
      private const ANONYMOUS_USER_NAME:String = "lurker";
      
      private const DEFAULT_ANNOUNCE_TIME:Number = 3000;
      
      private const DEFAULT_EXPIRE_TIME:Number = 3000;
      
      private const DEFAULT_EXPIRE_TIMEOUT:Number = 10000;
      
      private const DEFAULT_IDLE_TIME:Number = 3000;
      
      public function UserList(param1:NetConnection, param2:String, param3:String = null, param4:Object = null)
      {
         super(param1,param2);
         param1.addEventListener(NetStatusEvent.NET_STATUS,this.connectionStatusHandler);
         addEventListener(NetStatusEvent.NET_STATUS,this.netStatusHandler);
         this.m_nearID = param1.nearID;
         this.m_sequenceNumber = 0;
         this.m_keepAliveTimer = new Timer(this.DEFAULT_ANNOUNCE_TIME);
         this.m_keepAliveTimer.addEventListener(TimerEvent.TIMER,this.announceSelf);
         this.m_expireTimer = new Timer(this.DEFAULT_EXPIRE_TIME);
         this.m_expireTimer.addEventListener(TimerEvent.TIMER,this.expireNames);
         this.m_userList = new Object();
         if(param3)
         {
            this.m_userName = param3;
         }
         else
         {
            this.m_userName = this.ANONYMOUS_USER_NAME;
         }
         this.m_expired = this.DEFAULT_EXPIRE_TIMEOUT;
         this.m_idle = this.DEFAULT_IDLE_TIME;
         this.m_neighbored = false;
         this.m_userDetails = param4;
      }
      
      public function get expireTimerDelay() : Number
      {
         return this.m_expireTimer.delay;
      }
      
      public function set expireTimerDelay(param1:Number) : void
      {
         this.m_expireTimer.delay = param1;
      }
      
      public function get groupAddress() : String
      {
         if(!this.m_groupAddress)
         {
            this.m_groupAddress = convertPeerIDToGroupAddress(this.m_nearID);
         }
         return this.m_groupAddress;
      }
      
      public function get idleTime() : Number
      {
         return this.m_idle;
      }
      
      public function set idleTime(param1:Number) : void
      {
         this.m_idle = param1;
      }
      
      public function get keepAliveTimerDelay() : Number
      {
         return this.m_keepAliveTimer.delay;
      }
      
      public function set keepAliveTimerDelay(param1:Number) : void
      {
         this.m_keepAliveTimer.delay = param1;
      }
      
      public function get userName() : String
      {
         return this.m_userName;
      }
      
      public function set userName(param1:String) : void
      {
         this.m_userName = param1;
      }
      
      public function get userList() : Object
      {
         return this.m_userList;
      }
      
      private function connectionStatusHandler(param1:NetStatusEvent) : void
      {
         var _loc2_:UserObject = null;
         if(param1.info.code == "NetGroup.Connect.Success")
         {
            (param1.target as NetConnection).removeEventListener(NetStatusEvent.NET_STATUS,this.connectionStatusHandler);
            _loc2_ = new UserObject();
            _loc2_.id = this.m_nearID;
            _loc2_.name = this.m_userName;
            _loc2_.stamp = getTimer();
            _loc2_.address = this.groupAddress;
            _loc2_.details = this.m_userDetails;
            this.m_userList[this.m_nearID] = _loc2_;
            dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_ADDED,true,false,_loc2_));
         }
      }
      
      protected function netStatusHandler(param1:NetStatusEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:uint = 0;
         var _loc4_:String = null;
         switch(param1.info.code)
         {
            case "NetGroup.Neighbor.Connect":
               trace(param1.info.code);
               if(!this.m_neighbored)
               {
                  this.m_neighbored = true;
                  this.m_keepAliveTimer.start();
                  this.m_expireTimer.start();
                  this.announceSelf();
                  _loc3_ = setTimeout(this.announceSelf,30000);
                  this.requestUsers(param1.info.neighbor);
                  dispatchEvent(new PeerStatusEvent(PeerStatusEvent.CONNECTED,true,false));
               }
               break;
            case "NetGroup.Neighbor.Disconnect":
               trace(param1.info.code);
               for(_loc4_ in this.m_userList)
               {
                  if(_loc4_ == param1.info.peerID)
                  {
                     dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_REMOVED,true,false,this.m_userList[_loc4_]));
                     delete this.m_userList[_loc4_];
                  }
               }
               break;
            case "NetGroup.Posting.Notify":
               _loc2_ = param1.info.message;
               if(_loc2_.id != null && _loc2_.name != null)
               {
                  this.updateUser(_loc2_);
               }
               break;
            case "NetGroup.SendTo.Notify":
               this.processRouting(param1.info);
         }
      }
      
      protected function updateUser(param1:Object) : void
      {
         var _loc2_:UserObject = null;
         param1.stamp = getTimer();
         if(this.m_userList[param1.id] == null)
         {
            _loc2_ = new UserObject();
            _loc2_.id = param1.id;
            _loc2_.name = param1.name;
            _loc2_.address = param1.address;
            _loc2_.details = param1.details;
            this.m_userList[param1.id] = _loc2_;
            dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_ADDED,true,false,_loc2_));
         }
         this.m_userList[param1.id].stamp = getTimer();
      }
      
      protected function announceSelf(param1:TimerEvent = null) : void
      {
         var _loc2_:KeepAlive = new KeepAlive();
         _loc2_.seq = this.m_sequenceNumber++;
         _loc2_.id = this.m_nearID;
         _loc2_.name = this.m_userName;
         if(post(_loc2_) == null)
         {
            throw new Error("Your GroupSpecifier must have posting enabled in order to use the UserList class.");
         }
         this.m_userList[this.m_nearID].stamp = getTimer();
      }
      
      protected function expireNames(param1:TimerEvent = null) : void
      {
         var _loc4_:String = null;
         var _loc2_:uint = uint(getTimer());
         var _loc3_:Number = 0;
         for(_loc4_ in this.m_userList)
         {
            if(_loc4_ != this.m_nearID)
            {
               _loc3_ = _loc2_ - this.m_userList[_loc4_].stamp;
               if(_loc3_ > this.m_expired)
               {
                  dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_REMOVED,true,false,this.m_userList[_loc4_]));
                  delete this.m_userList[_loc4_];
               }
               else if(_loc3_ > this.m_idle)
               {
                  dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_IDLE,true,false,this.m_userList[_loc4_]));
               }
            }
         }
      }
      
      protected function processRouting(param1:Object) : void
      {
         var _loc2_:ListRoutingObject = null;
         var _loc3_:Object = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:String = null;
         if(param1.message.destination == this.groupAddress)
         {
            if(param1.message.type == ListRoutingObject.REQEUST)
            {
               _loc2_ = new ListRoutingObject();
               _loc2_.destination = param1.message.sender;
               _loc2_.time = getTimer();
               _loc2_.users = this.m_userList;
               _loc2_.type = ListRoutingObject.RESPONSE;
               sendToNearest(_loc2_,_loc2_.destination);
            }
            if(param1.message.type == ListRoutingObject.RESPONSE)
            {
               _loc3_ = param1.message.users;
               _loc4_ = Number(param1.message.time);
               _loc5_ = 0;
               _loc6_ = 0;
               for(_loc7_ in _loc3_)
               {
                  _loc5_ = _loc4_ - _loc3_[_loc7_].stamp + 1000;
                  if(this.m_userList[_loc7_] == null)
                  {
                     dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_ADDED,true,false,_loc3_[_loc7_]));
                     this.m_userList[_loc7_] = _loc3_[_loc7_];
                     this.m_userList[_loc7_].stamp = getTimer() - _loc5_;
                  }
                  else
                  {
                     _loc6_ = getTimer() - this.m_userList[_loc7_].stamp;
                     if(_loc5_ < _loc6_)
                     {
                        this.m_userList[_loc7_].stamp = getTimer() - _loc5_;
                     }
                  }
               }
            }
         }
         else if(!param1.fromLocal)
         {
            sendToNearest(param1.message,param1.message.destination);
         }
      }
      
      protected function requestUsers(param1:String) : void
      {
         var _loc2_:ListRoutingObject = new ListRoutingObject();
         _loc2_.destination = param1;
         _loc2_.sender = this.groupAddress;
         _loc2_.type = ListRoutingObject.REQEUST;
         sendToNearest(_loc2_,_loc2_.destination);
      }
      
      public function get userDetails() : Object
      {
         return this.m_userDetails;
      }
      
      public function set userDetails(param1:Object) : void
      {
         this.m_userDetails = param1;
      }
   }
}

class KeepAlive
{
   
   public var seq:uint;
   
   public var id:String;
   
   public var name:String;
   
   public function KeepAlive()
   {
      super();
   }
}

class ListRoutingObject
{
   
   public static const REQEUST:String = "request";
   
   public static const RESPONSE:String = "response";
   
   public var users:Object;
   
   public var time:uint;
   
   public var type:String;
   
   public var sender:String;
   
   public var destination:String;
   
   public function ListRoutingObject()
   {
      super();
   }
}
