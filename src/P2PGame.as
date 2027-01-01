package
{
   import events.PeerStatusEvent;
   import session.P2PSession;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class P2PGame extends EventDispatcher
   {
      
      public var p2pSession:P2PSession;
      
      public var §_-Lr§:RealtimeChannelManager;
      
      public var §_-NH§:Function;
      
      public var §_-6Z§:Function;
      
      public var §_-8y§:Function;
      
      public var §_-HK§:Function;
      
      public var §_-1t§:Function;
      
      public var §_-NM§:Boolean = false;
      
      public function P2PGame()
      {
         super();
      }
      
      public function connect(param1:String, param2:Object = null) : void
      {
         this.p2pSession = new P2PSession();
         this.p2pSession.userName = param1;
         this.p2pSession.userDetails = param2;
         this.p2pSession.addEventListener(Event.CONNECT,this.onConnect);
         this.p2pSession.connect();
         trace("CONNECT: " + param1);
      }
      
      protected function onConnect(param1:Event) : void
      {
         Logger.log("onConnect");
         this.p2pSession.mainChat.addEventListener(Event.CHANGE,this.onUserListChange);
         this.p2pSession.mainChat.addEventListener(PeerStatusEvent.USER_ADDED,this.§_-4w§);
         this.p2pSession.mainChat.addEventListener(PeerStatusEvent.USER_REMOVED,this.§_-KA§);
         this.§_-Lr§ = new RealtimeChannelManager(this.p2pSession);
         dispatchEvent(new Event(Event.CONNECT));
      }
      
      protected function onUserListChange(param1:Event) : void
      {
         Logger.log("onUserListChange");
         dispatchEvent(new Event(Event.CHANGE));
      }
      
      protected function §_-4w§(param1:PeerStatusEvent) : void
      {
         if(param1.info.id != this.p2pSession.myUser.id)
         {
            this.§_-Lr§.§_-0G§(param1.info.id,this);
         }
      }
      
      protected function §_-KA§(param1:PeerStatusEvent) : void
      {
         if(param1.info.id != this.p2pSession.myUser.id)
         {
            this.§_-Lr§.§class§(param1.info.id);
         }
      }
      
      public function §_-KP§() : void
      {
         this.§_-Lr§.§_-KS§.send("receiveStartGame",this.p2pSession.myUser.id);
      }
      
      public function §_-DE§() : void
      {
         this.§_-Lr§.§_-KS§.send("receiveGameOver",this.p2pSession.myUser.id);
      }
      
      public function §_-9B§() : void
      {
         this.§_-Lr§.§_-KS§.send("receivePlayerReady",this.p2pSession.myUser.id);
      }
      
      public function §_-6u§() : void
      {
         this.§_-Lr§.§_-KS§.send("receivePlayerOut",this.p2pSession.myUser.id);
      }
      
      public function §_-Da§() : void
      {
         this.§_-Lr§.§_-KS§.send("receiveMessage","hello");
      }
      
      public function native(param1:uint, param2:uint) : void
      {
         this.§_-Lr§.§_-KS§.send("receiveMousePositions",this.p2pSession.myUser.id,param1,param2);
      }
      
      public function §_-Ex§(param1:uint, param2:Boolean) : void
      {
         this.§_-Lr§.§_-KS§.send("receiveMovement",this.p2pSession.myUser.id,param1,param2);
      }
      
      public function §_-3e§(param1:Object) : void
      {
         this.§_-Lr§.§_-KS§.send("receivePosition",this.p2pSession.myUser.id,param1);
      }
      
      public function §_-KG§(param1:Number) : void
      {
         this.§_-Lr§.§_-KS§.send("receiveRotation",this.p2pSession.myUser.id,param1);
      }
      
      public function §_-MC§(param1:Number) : void
      {
         this.§_-Lr§.§_-KS§.send("receiveSpeed",this.p2pSession.myUser.id,param1);
      }
      
      public function receiveStartGame(param1:String) : void
      {
         dispatchEvent(new GameEvent(GameEvent.§_-3-§,param1));
         this.§_-NM§ = true;
      }
      
      public function receiveGameOver(param1:String) : void
      {
         dispatchEvent(new GameEvent(GameEvent.§_-7B§,param1));
         this.§_-NM§ = false;
      }
      
      public function receivePlayerReady(param1:String) : void
      {
         dispatchEvent(new GameEvent(GameEvent.§do §,param1));
      }
      
      public function receivePlayerOut(param1:String) : void
      {
         dispatchEvent(new GameEvent(GameEvent.§_-4O§,param1));
      }
      
      public function receiveMovement(param1:String, param2:uint, param3:Boolean) : void
      {
         this.§_-NH§.call(this,param1,param2,param3);
      }
      
      public function receivePosition(param1:String, param2:Object) : void
      {
         this.§_-6Z§.call(this,param1,param2);
      }
      
      public function receiveMousePositions(param1:String, param2:uint, param3:uint) : void
      {
         this.§_-8y§.call(this,param1,param2,param3);
      }
      
      public function receiveRotation(param1:String, param2:Number) : void
      {
         this.§_-HK§.call(this,param1,param2);
      }
      
      public function receiveSpeed(param1:String, param2:Number) : void
      {
         this.§_-1t§.call(this,param1,param2);
      }
      
      public function §_-MM§(param1:Function) : void
      {
         this.§_-NH§ = param1;
      }
      
      public function §_-Iq§(param1:Function) : void
      {
         this.§_-6Z§ = param1;
      }
      
      public function §_-Hz§(param1:Function) : void
      {
         this.§_-8y§ = param1;
      }
      
      public function §_-9K§(param1:Function) : void
      {
         this.§_-HK§ = param1;
      }
      
      public function §_-0W§(param1:Function) : void
      {
         this.§_-1t§ = param1;
      }
   }
}

