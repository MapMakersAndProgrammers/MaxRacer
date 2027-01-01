package realtimelib
{
   import realtimelib.events.GameEvent;
   import realtimelib.events.PeerStatusEvent;
   import realtimelib.session.P2PSession;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class P2PGame extends EventDispatcher
   {
      
      public var p2pSession:P2PSession;
      
      public var realtimeChannelManager:RealtimeChannelManager;
      
      public var receiveMovementCallback:Function;
      
      public var receivePositionCallback:Function;
      
      public var receiveMousePositionCallback:Function;
      
      public var receiveRotationCallback:Function;
      
      public var receiveSpeedCallback:Function;
      
      public var running:Boolean = false;
      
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
         this.p2pSession.mainChat.addEventListener(PeerStatusEvent.USER_ADDED,this.onUserAdded);
         this.p2pSession.mainChat.addEventListener(PeerStatusEvent.USER_REMOVED,this.onUserRemoved);
         this.realtimeChannelManager = new RealtimeChannelManager(this.p2pSession);
         dispatchEvent(new Event(Event.CONNECT));
      }
      
      protected function onUserListChange(param1:Event) : void
      {
         Logger.log("onUserListChange");
         dispatchEvent(new Event(Event.CHANGE));
      }
      
      protected function onUserAdded(param1:PeerStatusEvent) : void
      {
         if(param1.info.id != this.p2pSession.myUser.id)
         {
            this.realtimeChannelManager.addRealtimeChannel(param1.info.id,this);
         }
      }
      
      protected function onUserRemoved(param1:PeerStatusEvent) : void
      {
         if(param1.info.id != this.p2pSession.myUser.id)
         {
            this.realtimeChannelManager.removeRealtimeChannel(param1.info.id);
         }
      }
      
      public function sendStartGame() : void
      {
         this.realtimeChannelManager.sendStream.send("receiveStartGame",this.p2pSession.myUser.id);
      }
      
      public function sendGameOver() : void
      {
         this.realtimeChannelManager.sendStream.send("receiveGameOver",this.p2pSession.myUser.id);
      }
      
      public function sendPlayerReady() : void
      {
         this.realtimeChannelManager.sendStream.send("receivePlayerReady",this.p2pSession.myUser.id);
      }
      
      public function sendPlayerOut() : void
      {
         this.realtimeChannelManager.sendStream.send("receivePlayerOut",this.p2pSession.myUser.id);
      }
      
      public function sendMessage() : void
      {
         this.realtimeChannelManager.sendStream.send("receiveMessage","hello");
      }
      
      public function sendMousePositions(param1:uint, param2:uint) : void
      {
         this.realtimeChannelManager.sendStream.send("receiveMousePositions",this.p2pSession.myUser.id,param1,param2);
      }
      
      public function sendMovement(param1:uint, param2:Boolean) : void
      {
         this.realtimeChannelManager.sendStream.send("receiveMovement",this.p2pSession.myUser.id,param1,param2);
      }
      
      public function sendPosition(param1:Object) : void
      {
         this.realtimeChannelManager.sendStream.send("receivePosition",this.p2pSession.myUser.id,param1);
      }
      
      public function sendRotation(param1:Number) : void
      {
         this.realtimeChannelManager.sendStream.send("receiveRotation",this.p2pSession.myUser.id,param1);
      }
      
      public function sendSpeed(param1:Number) : void
      {
         this.realtimeChannelManager.sendStream.send("receiveSpeed",this.p2pSession.myUser.id,param1);
      }
      
      public function receiveStartGame(param1:String) : void
      {
         dispatchEvent(new GameEvent(GameEvent.START_GAME,param1));
         this.running = true;
      }
      
      public function receiveGameOver(param1:String) : void
      {
         dispatchEvent(new GameEvent(GameEvent.GAME_OVER,param1));
         this.running = false;
      }
      
      public function receivePlayerReady(param1:String) : void
      {
         dispatchEvent(new GameEvent(GameEvent.PLAYER_READY,param1));
      }
      
      public function receivePlayerOut(param1:String) : void
      {
         dispatchEvent(new GameEvent(GameEvent.PLAYER_OUT,param1));
      }
      
      public function receiveMovement(param1:String, param2:uint, param3:Boolean) : void
      {
         this.receiveMovementCallback.call(this,param1,param2,param3);
      }
      
      public function receivePosition(param1:String, param2:Object) : void
      {
         this.receivePositionCallback.call(this,param1,param2);
      }
      
      public function receiveMousePositions(param1:String, param2:uint, param3:uint) : void
      {
         this.receiveMousePositionCallback.call(this,param1,param2,param3);
      }
      
      public function receiveRotation(param1:String, param2:Number) : void
      {
         this.receiveRotationCallback.call(this,param1,param2);
      }
      
      public function receiveSpeed(param1:String, param2:Number) : void
      {
         this.receiveSpeedCallback.call(this,param1,param2);
      }
      
      public function setReceiveMovementCallback(param1:Function) : void
      {
         this.receiveMovementCallback = param1;
      }
      
      public function setReceivePositionCallback(param1:Function) : void
      {
         this.receivePositionCallback = param1;
      }
      
      public function setReceiveMousePositionCallback(param1:Function) : void
      {
         this.receiveMousePositionCallback = param1;
      }
      
      public function setReceiveRotationCallback(param1:Function) : void
      {
         this.receiveRotationCallback = param1;
      }
      
      public function setReceiveSpeedCallback(param1:Function) : void
      {
         this.receiveSpeedCallback = param1;
      }
   }
}

