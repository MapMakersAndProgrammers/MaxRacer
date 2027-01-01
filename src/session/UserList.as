package session
{
   import events.PeerStatusEvent;
   import flash.events.NetStatusEvent;
   import flash.events.TimerEvent;
   import flash.net.NetConnection;
   import flash.net.NetGroup;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class UserList extends NetGroup
   {
      
      private var §_-0f§:String;
      
      private var §_-Oc§:uint;
      
      private var §_-Mt§:Boolean;
      
      private var §_-6i§:String;
      
      private var §_-7Z§:String;
      
      private var §_-0s§:Object;
      
      private var §_-5g§:Timer;
      
      private var §_-EJ§:Timer;
      
      private var §_-JS§:Number;
      
      private var §_-NW§:Number;
      
      private var §_-IP§:int = 0;
      
      private var §_-MA§:Number = 0.25;
      
      private var §_-q§:Object;
      
      private const §_-V§:String = "lurker";
      
      private const §_-1A§:Number = 3000;
      
      private const §_-O1§:Number = 3000;
      
      private const §_-LR§:Number = 10000;
      
      private const §_-5i§:Number = 3000;
      
      public function UserList(param1:NetConnection, param2:String, param3:String = null, param4:Object = null)
      {
         super(param1,param2);
         param1.addEventListener(NetStatusEvent.NET_STATUS,this.§_-0n§);
         addEventListener(NetStatusEvent.NET_STATUS,this.§_-M5§);
         this.§_-0f§ = param1.nearID;
         this.§_-Oc§ = 0;
         this.§_-5g§ = new Timer(this.§_-1A§);
         this.§_-5g§.addEventListener(TimerEvent.TIMER,this.§_-4s§);
         this.§_-EJ§ = new Timer(this.§_-O1§);
         this.§_-EJ§.addEventListener(TimerEvent.TIMER,this.§_-51§);
         this.§_-0s§ = new Object();
         if(param3)
         {
            this.§_-6i§ = param3;
         }
         else
         {
            this.§_-6i§ = this.§_-V§;
         }
         this.§_-JS§ = this.§_-LR§;
         this.§_-NW§ = this.§_-5i§;
         this.§_-Mt§ = false;
         this.§_-q§ = param4;
      }
      
      public function get §_-5G§() : Number
      {
         return this.§_-EJ§.delay;
      }
      
      public function set §_-5G§(param1:Number) : void
      {
         this.§_-EJ§.delay = param1;
      }
      
      public function get §_-7O§() : String
      {
         if(!this.§_-7Z§)
         {
            this.§_-7Z§ = convertPeerIDToGroupAddress(this.§_-0f§);
         }
         return this.§_-7Z§;
      }
      
      public function get §implements§() : Number
      {
         return this.§_-NW§;
      }
      
      public function set §implements§(param1:Number) : void
      {
         this.§_-NW§ = param1;
      }
      
      public function get §_-0C§() : Number
      {
         return this.§_-5g§.delay;
      }
      
      public function set §_-0C§(param1:Number) : void
      {
         this.§_-5g§.delay = param1;
      }
      
      public function get userName() : String
      {
         return this.§_-6i§;
      }
      
      public function set userName(param1:String) : void
      {
         this.§_-6i§ = param1;
      }
      
      public function get §_-EW§() : Object
      {
         return this.§_-0s§;
      }
      
      private function §_-0n§(param1:NetStatusEvent) : void
      {
         var _loc2_:UserObject = null;
         if(param1.info.code == "NetGroup.Connect.Success")
         {
            (param1.target as NetConnection).removeEventListener(NetStatusEvent.NET_STATUS,this.§_-0n§);
            _loc2_ = new UserObject();
            _loc2_.id = this.§_-0f§;
            _loc2_.name = this.§_-6i§;
            _loc2_.stamp = getTimer();
            _loc2_.address = this.§_-7O§;
            _loc2_.details = this.§_-q§;
            this.§_-0s§[this.§_-0f§] = _loc2_;
            dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_ADDED,true,false,_loc2_));
         }
      }
      
      protected function §_-M5§(param1:NetStatusEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:uint = 0;
         var _loc4_:String = null;
         switch(param1.info.code)
         {
            case "NetGroup.Neighbor.Connect":
               trace(param1.info.code);
               if(!this.§_-Mt§)
               {
                  this.§_-Mt§ = true;
                  this.§_-5g§.start();
                  this.§_-EJ§.start();
                  this.§_-4s§();
                  _loc3_ = setTimeout(this.§_-4s§,30000);
                  this.§default§(param1.info.neighbor);
                  dispatchEvent(new PeerStatusEvent(PeerStatusEvent.CONNECTED,true,false));
               }
               break;
            case "NetGroup.Neighbor.Disconnect":
               trace(param1.info.code);
               for(_loc4_ in this.§_-0s§)
               {
                  if(_loc4_ == param1.info.peerID)
                  {
                     dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_REMOVED,true,false,this.§_-0s§[_loc4_]));
                     delete this.§_-0s§[_loc4_];
                  }
               }
               break;
            case "NetGroup.Posting.Notify":
               _loc2_ = param1.info.message;
               if(_loc2_.id != null && _loc2_.name != null)
               {
                  this.§_-7i§(_loc2_);
               }
               break;
            case "NetGroup.SendTo.Notify":
               this.§_-28§(param1.info);
         }
      }
      
      protected function §_-7i§(param1:Object) : void
      {
         var _loc2_:UserObject = null;
         param1.stamp = getTimer();
         if(this.§_-0s§[param1.id] == null)
         {
            _loc2_ = new UserObject();
            _loc2_.id = param1.id;
            _loc2_.name = param1.name;
            _loc2_.address = param1.address;
            _loc2_.details = param1.details;
            this.§_-0s§[param1.id] = _loc2_;
            dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_ADDED,true,false,_loc2_));
         }
         this.§_-0s§[param1.id].stamp = getTimer();
      }
      
      protected function §_-4s§(param1:TimerEvent = null) : void
      {
         var _loc2_:KeepAlive = new KeepAlive();
         _loc2_.seq = this.§_-Oc§++;
         _loc2_.id = this.§_-0f§;
         _loc2_.name = this.§_-6i§;
         if(post(_loc2_) == null)
         {
            throw new Error("Your GroupSpecifier must have posting enabled in order to use the UserList class.");
         }
         this.§_-0s§[this.§_-0f§].stamp = getTimer();
      }
      
      protected function §_-51§(param1:TimerEvent = null) : void
      {
         var _loc4_:String = null;
         var _loc2_:uint = uint(getTimer());
         var _loc3_:Number = 0;
         for(_loc4_ in this.§_-0s§)
         {
            if(_loc4_ != this.§_-0f§)
            {
               _loc3_ = _loc2_ - this.§_-0s§[_loc4_].stamp;
               if(_loc3_ > this.§_-JS§)
               {
                  dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_REMOVED,true,false,this.§_-0s§[_loc4_]));
                  delete this.§_-0s§[_loc4_];
               }
               else if(_loc3_ > this.§_-NW§)
               {
                  dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_IDLE,true,false,this.§_-0s§[_loc4_]));
               }
            }
         }
      }
      
      protected function §_-28§(param1:Object) : void
      {
         var _loc2_:ListRoutingObject = null;
         var _loc3_:Object = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:String = null;
         if(param1.message.destination == this.§_-7O§)
         {
            if(param1.message.type == ListRoutingObject.REQEUST)
            {
               _loc2_ = new ListRoutingObject();
               _loc2_.destination = param1.message.sender;
               _loc2_.time = getTimer();
               _loc2_.users = this.§_-0s§;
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
                  if(this.§_-0s§[_loc7_] == null)
                  {
                     dispatchEvent(new PeerStatusEvent(PeerStatusEvent.USER_ADDED,true,false,_loc3_[_loc7_]));
                     this.§_-0s§[_loc7_] = _loc3_[_loc7_];
                     this.§_-0s§[_loc7_].stamp = getTimer() - _loc5_;
                  }
                  else
                  {
                     _loc6_ = getTimer() - this.§_-0s§[_loc7_].stamp;
                     if(_loc5_ < _loc6_)
                     {
                        this.§_-0s§[_loc7_].stamp = getTimer() - _loc5_;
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
      
      protected function §default§(param1:String) : void
      {
         var _loc2_:ListRoutingObject = new ListRoutingObject();
         _loc2_.destination = param1;
         _loc2_.sender = this.§_-7O§;
         _loc2_.type = ListRoutingObject.REQEUST;
         sendToNearest(_loc2_,_loc2_.destination);
      }
      
      public function get §_-4l§() : Object
      {
         return this.§_-q§;
      }
      
      public function set §_-4l§(param1:Object) : void
      {
         this.§_-q§ = param1;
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
