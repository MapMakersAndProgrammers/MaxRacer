package
{
   import alternativa.math.Quaternion;
   import events.PeerStatusEvent;
   import classes.UserInterface;
   import classes.Car;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.display.StageAlign;
   import flash.display.StageDisplayState;
   import flash.display.StageScaleMode;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Matrix3D;
   import flash.geom.Orientation3D;
   import flash.geom.Vector3D;
   import flash.system.Capabilities;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   
   [SWF(width="800", height="600", backgroundColor="#000000", frameRate="60")]
   public class MaxRacer extends Sprite
   {
      
      [Embed(source="/_assets/fp11_required.png")]
      private static const §_-AN§:Class;
      
      private var §_-G1§:UserInterface;
      
      private var §_-FD§:uint = 0;
      
      private var §_-Nu§:Game;
      
      private var §_-1Q§:Boolean;
      
      private var map:Object;
      
      private var §_-OQ§:Boolean = true;
      
      private var positions:Vector.<Vector3D> = Vector.<Vector3D>([new Vector3D(28.469690322875977,403.74139404296875,2.25,-3.1293911933898926),new Vector3D(7.635417938232422,403.140625,2.25,-3.13801646232605),new Vector3D(-12.436567306518555,404.0030822753906,2.25,3.1361024379730225),new Vector3D(-32.868892669677734,403.59613037109375,2.25,-3.1224372386932373),new Vector3D(-51.90442657470703,404.34661865234375,2.25,3.133643865585327),new Vector3D(-125.4504623413086,403.6596984863281,2.25,3.1298420429229736),new Vector3D(-143.600341796875,399.4233093261719,2.25,3.128678798675537),new Vector3D(-162.8849639892578,403.3783264160156,2.25,3.1340348720550537),new Vector3D(-180.8509063720703,398.47491455078125,2.25,-3.140871047973633),new Vector3D(62.601139068603516,352.6192321777344,2.25,1.556465744972229),new Vector3D(66.19168853759766,335.3806457519531,2.25,1.6146711111068726),new Vector3D(65.0479507446289,317.1761474609375,2.25,1.566292643547058),new Vector3D(62.70530700683594,297.9415588378906,2.25
      ,1.5539741516113281),new Vector3D(64.41414642333984,279.8424377441406,2.25,1.5968772172927856),new Vector3D(65.37686920166016,243.6803741455078,2.25,1.5911556482315063),new Vector3D(63.83879852294922,225.2935791015625,2.25,1.5686169862747192),new Vector3D(63.106201171875,205.81544494628906,2.25,1.5773969888687134),new Vector3D(63.30295944213867,188.31643676757812,2.25,1.5557734966278076),new Vector3D(-254.70831298828125,398.9560241699219,2.25,2.407231092453003),new Vector3D(-293.55084228515625,398.94488525390625,2.25,2.538860321044922),new Vector3D(-345.47296142578125,395.4963684082031,2.25,2.435419797897339),new Vector3D(-380.0648498535156,394.5567626953125,2.25,2.375352382659912),new Vector3D(-437.8392639160156,393.37567138671875,2.25,2.3235185146331787),new Vector3D(-469.9001770019531,393.8197937011719,2.25,2.370573043823242),new Vector3D(-523.2445068359375,395.2174072265625,2.25,2.286144971847534),new Vector3D(-556.6046142578125,395.19464111328125,2.25,2.399090528488159),new Vector3D(-611.7443237304688
      ,394.21185302734375,2.25,2.291438102722168),new Vector3D(-641.3359375,394.4681396484375,2.25,2.4181861877441406),new Vector3D(-695.9609375,398.6226501464844,2.25,2.330472946166992),new Vector3D(-734.903564453125,394.4290771484375,2.25,2.3987388610839844),new Vector3D(-790.2210693359375,395.8014221191406,2.25,2.1514859199523926)]);
      
      private var static:P2PGame;
      
      public function MaxRacer()
      {
         var _loc1_:Bitmap = null;
         super();
         stage.scaleMode = StageScaleMode.NO_SCALE;
         stage.align = StageAlign.TOP_LEFT;
         if(int(Capabilities.version.split(" ")[1].split(",")[0]) < 11)
         {
            _loc1_ = new §_-AN§();
            _loc1_.x = (stage.stageWidth - _loc1_.width) / 2;
            _loc1_.y = (stage.stageHeight - _loc1_.height) / 2;
            addChild(_loc1_);
            return;
         }
         if(Logger.txtArea == null)
         {
            Logger.txtArea = new TextField();
            Logger.txtArea.autoSize = TextFieldAutoSize.LEFT;
            Logger.txtArea.defaultTextFormat = new TextFormat("Tahoma",9,10066329);
            Logger.log("Log:");
         }
         this.§_-G1§ = new UserInterface();
         this.§_-G1§.showLoadingScreen();
         addChild(this.§_-G1§);
         this.§_-G1§.highQualityButton.addEventListener(MouseEvent.CLICK,this.§_-B9§);
         this.§_-G1§.mediumQualityButton.addEventListener(MouseEvent.CLICK,this.§_-B9§);
         this.§_-G1§.lowQualityButton.addEventListener(MouseEvent.CLICK,this.§_-B9§);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.§_-Gs§);
      }
      
      public function receiveMovement(param1:String, param2:uint, param3:Boolean) : void
      {
         var _loc4_:Car = this.§_-Nu§.getCar(param1);
         if(_loc4_ != null)
         {
            switch(param2)
            {
               case 8:
                  _loc4_.upPressed = param3;
                  _loc4_.speed = int(_loc4_.upPressed) - int(_loc4_.downPressed);
                  break;
               case 5:
                  _loc4_.downPressed = param3;
                  _loc4_.speed = int(_loc4_.upPressed) - int(_loc4_.downPressed);
                  break;
               case 4:
                  _loc4_.leftPressed = param3;
                  _loc4_.steering = int(_loc4_.rightPressed) - int(_loc4_.leftPressed);
                  break;
               case 6:
                  _loc4_.rightPressed = param3;
                  _loc4_.steering = int(_loc4_.rightPressed) - int(_loc4_.leftPressed);
                  break;
               case 100:
                  _loc4_.handBrake = param3;
                  break;
               case 101:
                  if(param3)
                  {
                     _loc4_.carSound.playHorn();
                  }
            }
         }
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         switch(param1.keyCode)
         {
            case 81:
               this.§_-Nu§.changeQuality();
               break;
            case 70:
               this.§_-Lj§();
               break;
            case 82:
               if(!this.§_-OQ§)
               {
                  this.§_-Nu§.resetCar();
               }
               break;
            case 67:
               if(!this.§_-OQ§)
               {
                  this.§_-Nu§.nextCamera();
               }
               break;
            case Keyboard.ENTER:
               this.start();
               break;
            case Keyboard.LEFT:
               if(this.§_-OQ§)
               {
                  this.§_-G1§.moveColorMarkerLeft();
               }
               break;
            case Keyboard.RIGHT:
               if(this.§_-OQ§)
               {
                  this.§_-G1§.moveColorMarkerRight();
               }
               break;
            case Keyboard.UP:
               if(this.§_-OQ§)
               {
                  this.§_-G1§.moveColorMarkerUp();
               }
               break;
            case Keyboard.DOWN:
               if(this.§_-OQ§)
               {
                  this.§_-G1§.moveColorMarkerDown();
               }
         }
      }
      
      public function §_-8R§(param1:Object) : void
      {
         ++this.§_-FD§;
         if(this.§_-FD§ > 20)
         {
            this.§_-FD§ = 0;
            this.static.sendPosition(param1);
         }
      }
      
      private function showMenu() : void
      {
         if(this.static != null)
         {
            this.static.removeEventListener(Event.CONNECT,this.§_-HD§);
            this.static.removeEventListener(Event.CHANGE,this.onUserListChange);
            if(this.static.p2pSession != null)
            {
               if(this.static.p2pSession.mainChat != null)
               {
               }
               this.static.p2pSession.connection.close();
            }
            this.static = null;
         }
         if(this.§_-Nu§.mainCar != null)
         {
            this.§_-Nu§.mainCar.setPositionCallback(null);
         }
         this.§_-Nu§.removeAllCars();
         this.§_-Nu§.showMenuScene();
         addEventListener(Event.ENTER_FRAME,this.§_-M9§);
         removeEventListener(Event.ENTER_FRAME,this.§_-EP§);
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onControlKey);
         stage.removeEventListener(KeyboardEvent.KEY_UP,this.onControlKey);
         this.§_-OQ§ = true;
      }
      
      private function onControlKey(param1:KeyboardEvent) : void
      {
         var _loc2_:Boolean = param1.type == KeyboardEvent.KEY_DOWN;
         switch(param1.keyCode)
         {
            case Keyboard.UP:
               if(this.§_-Nu§.mainCar.upPressed != _loc2_)
               {
                  this.§_-Nu§.mainCar.upPressed = _loc2_;
                  this.§_-Nu§.mainCar.speed = int(this.§_-Nu§.mainCar.upPressed) - int(this.§_-Nu§.mainCar.downPressed);
                  if(this.§_-1Q§)
                  {
                     this.static.sendMovement(8,_loc2_);
                  }
               }
               break;
            case Keyboard.DOWN:
               if(this.§_-Nu§.mainCar.downPressed != _loc2_)
               {
                  this.§_-Nu§.mainCar.downPressed = _loc2_;
                  this.§_-Nu§.mainCar.speed = int(this.§_-Nu§.mainCar.upPressed) - int(this.§_-Nu§.mainCar.downPressed);
                  if(this.§_-1Q§)
                  {
                     this.static.sendMovement(5,_loc2_);
                  }
               }
               break;
            case Keyboard.LEFT:
               if(this.§_-Nu§.mainCar.leftPressed != _loc2_)
               {
                  this.§_-Nu§.mainCar.leftPressed = _loc2_;
                  this.§_-Nu§.mainCar.steering = int(this.§_-Nu§.mainCar.rightPressed) - int(this.§_-Nu§.mainCar.leftPressed);
                  if(this.§_-1Q§)
                  {
                     this.static.sendMovement(4,_loc2_);
                  }
               }
               break;
            case Keyboard.RIGHT:
               if(this.§_-Nu§.mainCar.rightPressed != _loc2_)
               {
                  this.§_-Nu§.mainCar.rightPressed = _loc2_;
                  this.§_-Nu§.mainCar.steering = int(this.§_-Nu§.mainCar.rightPressed) - int(this.§_-Nu§.mainCar.leftPressed);
                  if(this.§_-1Q§)
                  {
                     this.static.sendMovement(6,_loc2_);
                  }
               }
               break;
            case Keyboard.SPACE:
               if(this.§_-Nu§.mainCar.handBrake != _loc2_)
               {
                  this.§_-Nu§.mainCar.handBrake = _loc2_;
                  if(this.§_-1Q§)
                  {
                     this.static.sendMovement(100,_loc2_);
                  }
               }
               break;
            case 88:
               if(this.§_-Nu§.mainCar.horn != _loc2_)
               {
                  this.§_-Nu§.mainCar.horn = _loc2_;
                  if(_loc2_)
                  {
                     this.§_-Nu§.mainCar.carSound.playHorn();
                  }
                  if(this.§_-1Q§ && _loc2_)
                  {
                     this.static.sendMovement(101,_loc2_);
                  }
               }
         }
      }
      
      private function §_-B9§(param1:Event = null) : void
      {
         this.§_-G1§.highQualityButton.removeEventListener(MouseEvent.CLICK,this.§_-B9§);
         this.§_-G1§.mediumQualityButton.removeEventListener(MouseEvent.CLICK,this.§_-B9§);
         this.§_-G1§.lowQualityButton.removeEventListener(MouseEvent.CLICK,this.§_-B9§);
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.§_-Gs§);
         this.§_-G1§.quality.parent.removeChild(this.§_-G1§.quality);
         this.§_-G1§.highQualityButton.parent.removeChild(this.§_-G1§.highQualityButton);
         this.§_-G1§.mediumQualityButton.parent.removeChild(this.§_-G1§.mediumQualityButton);
         this.§_-G1§.lowQualityButton.parent.removeChild(this.§_-G1§.lowQualityButton);
         this.§_-Nu§ = new Game("images/","images/" + (this.§_-G1§.highQualityButton.alpha > 0 ? "high/" : (this.§_-G1§.mediumQualityButton.alpha > 0 ? "medium/" : "low/")));
         this.§_-Nu§.addEventListener(Event.COMPLETE,this.§_-KO§);
         addChild(this.§_-Nu§);
         addChild(this.§_-G1§);
         addEventListener(Event.ENTER_FRAME,this.§ null§);
      }
      
      private function §_-M9§(param1:Event) : void
      {
         this.§_-Nu§.color = this.§_-G1§.color;
      }
      
      private function §_-7X§() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:Car = null;
         this.§_-Nu§.showMap();
         if(!this.§_-1Q§)
         {
            this.§_-Nu§.mainCar = this.§_-Nu§.addCar(this.§_-Nu§.color,"MainCar",false,new Vector3D(0,0,2.25,0));
            this.§_-G1§.updateUserList([]);
         }
         else
         {
            this.map = new Object();
            for(_loc2_ in null)
            {
               if(_loc2_ != this.static.p2pSession.myUser.id)
               {
                  this.map[_loc2_] = null[_loc2_].name;
               }
            }
            _loc3_ = this.§_-Nu§.addCar(this.§_-G1§.color,this.static.p2pSession.myUser.id,false,this.positions[int(Math.random() * this.positions.length)]);
            _loc3_.name = this.§_-G1§.nameField.text + "|" + this.§_-G1§.color;
            this.§_-Nu§.mainCar.setPositionCallback(this.§_-8R§);
            this.updateUserList();
         }
         removeEventListener(Event.ENTER_FRAME,this.§_-M9§);
         addEventListener(Event.ENTER_FRAME,this.§_-EP§);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onControlKey);
         stage.addEventListener(KeyboardEvent.KEY_UP,this.onControlKey);
         this.§_-OQ§ = false;
      }
      
      public function receiveRotation(param1:String, param2:Number) : void
      {
         var _loc3_:Car = this.§_-Nu§.getCar(param1);
         if(_loc3_ != null)
         {
            _loc3_.steering = param2;
         }
      }
      
      protected function onUserAdded(param1:PeerStatusEvent) : void
      {
         if(param1.info.id != this.static.p2pSession.myUser.id)
         {
            this.map[param1.info.id] = param1.info.name;
         }
      }
      
      protected function onUserListChange(param1:Event) : void
      {
      }
      
      public function receivePosition(param1:String, param2:Object) : void
      {
         var _loc4_:Matrix3D = null;
         var _loc5_:Vector.<Vector3D> = null;
         var _loc3_:Car = this.§_-Nu§.getCar(param1);
         if(_loc3_ == null && param1 != this.static.p2pSession.myUser.id)
         {
            _loc4_ = new Matrix3D();
            _loc4_.recompose(Vector.<Vector3D>([new Vector3D(param2.x,param2.y,param2.z),new Vector3D(param2.ox,param2.oy,param2.oz,param2.ow),new Vector3D(1,1,1)]),Orientation3D.QUATERNION);
            _loc5_ = _loc4_.decompose(Orientation3D.EULER_ANGLES);
            _loc3_ = this.§_-Nu§.addCar(this.map[param1].split("|")[1],param1,true,new Vector3D(_loc5_[0].x,_loc5_[0].y,_loc5_[0].z,_loc5_[1].z));
            _loc3_.name = this.map[param1];
            delete this.map[param1];
            this.updateUserList();
         }
         if(_loc3_ != null)
         {
            _loc3_.setPositionXYZ(param2.x,param2.y,param2.z);
            _loc3_.setOrientation(new Quaternion(param2.ow,param2.ox,param2.oy,param2.oz));
            _loc3_.setRotationXYZ(param2.rx,param2.ry,param2.rz);
            _loc3_.setVelocityXYZ(param2.vx,param2.vy,param2.vz);
         }
      }
      
      private function updateUserList() : void
      {
         var _loc2_:Car = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this.§_-Nu§.cars)
         {
            _loc1_.push(_loc2_.name);
         }
         this.§_-G1§.updateUserList(_loc1_);
      }
      
      private function §_-Gs§(param1:KeyboardEvent) : void
      {
         switch(param1.keyCode)
         {
            case Keyboard.TAB:
               if(this.§_-G1§.highQualityButton.alpha > 0)
               {
                  this.§_-G1§.mediumQualityButton.dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OVER));
                  break;
               }
               if(this.§_-G1§.mediumQualityButton.alpha > 0)
               {
                  this.§_-G1§.lowQualityButton.dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OVER));
                  break;
               }
               this.§_-G1§.highQualityButton.dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OVER));
               break;
            case Keyboard.ENTER:
               this.§_-B9§();
         }
      }
      
      private function start(param1:Event = null) : void
      {
         if(!this.§_-G1§.fading)
         {
            if(this.§_-OQ§)
            {
               if(this.§_-G1§.singlePlayerButton.alpha > 0)
               {
                  this.§_-1Q§ = false;
                  this.§_-G1§.fade(this.§_-7X§,this.§_-G1§.showGame);
                  stage.focus = null;
               }
               else
               {
                  this.§_-1Q§ = true;
                  this.static = new P2PGame();
                  this.static.addEventListener(Event.CONNECT,this.§_-HD§);
                  this.static.addEventListener(Event.CHANGE,this.onUserListChange);
                  this.static.setReceiveMovementCallback(this.receiveMovement);
                  this.static.setReceivePositionCallback(this.receivePosition);
                  this.static.setReceiveRotationCallback(this.receiveRotation);
                  this.static.setReceiveSpeedCallback(this.receiveSpeed);
                  this.static.connect(this.§_-G1§.nameField.text + "|" + this.§_-G1§.color);
                  stage.focus = null;
               }
            }
            else
            {
               this.§_-G1§.fade(this.showMenu,this.§_-G1§.showMenu);
            }
         }
      }
      
      private function §_-KO§(param1:Event) : void
      {
         this.§_-G1§.progress = 1;
         removeEventListener(Event.ENTER_FRAME,this.§ null§);
         this.§_-G1§.fade(this.showMenu,this.§_-G1§.showMenu,this.§_-Nu§.start);
         this.§_-G1§.singlePlayerButton.addEventListener(MouseEvent.CLICK,this.start);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
      
      public function receiveSpeed(param1:String, param2:Number) : void
      {
         var _loc3_:Car = this.§_-Nu§.getCar(param1);
         if(_loc3_ != null)
         {
            _loc3_.speed = param2;
         }
      }
      
      private function § null§(param1:Event) : void
      {
         this.§_-G1§.progress = this.§_-Nu§.progress;
      }
      
      private function §_-EP§(param1:Event) : void
      {
         this.§_-G1§.speed = this.§_-Nu§.mainCar != null ? this.§_-Nu§.mainCar.relativeSpeed : 0;
      }
      
      protected function §_-HD§(param1:Event) : void
      {
         this.§_-G1§.fade(this.§_-7X§,this.§_-G1§.showGame);
      }
      
      private function §_-Lj§(param1:Event = null) : void
      {
         if(stage.displayState == StageDisplayState.NORMAL)
         {
            stage.displayState = StageDisplayState.FULL_SCREEN;
         }
         else
         {
            stage.displayState = StageDisplayState.NORMAL;
         }
      }
      
      protected function onUserRemoved(param1:PeerStatusEvent) : void
      {
         if(this.§_-Nu§.getCar(param1.info.id))
         {
            this.§_-Nu§.removeCar(param1.info.id);
            this.updateUserList();
         }
         delete this.map[param1.info.id];
      }
   }
}

