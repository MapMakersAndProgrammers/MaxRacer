package
{
   import alternativa.physics.collision.primitives.CollisionRect;
   import alternativa.physics.PhysicsScene;
   import alternativa.math.Vector3;
   import alternativa.engine3d.controllers.SimpleObjectController;
   import alternativa.physics.collision.types.BoundBox;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.core.View;
   import classes.MenuScene;
   import classes.Car;
   import classes.BodyKdTreeCollisionDetector;
   import classes.Map;
   import classes.PoweredByAlternativa;
   import classes.InfoText;
   import classes.CarSound;
   import classes.SkyBox;
   import flash.display.Sprite;
   import flash.display.Stage3D;
   import flash.display.StageAlign;
   import flash.display.StageScaleMode;
   import flash.display3D.Context3DRenderMode;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Matrix3D;
   import flash.geom.Rectangle;
   import flash.geom.Vector3D;
   import flash.system.Capabilities;
   import flash.ui.Keyboard;
   import flash.utils.getTimer;
   
   public class Game extends Sprite
   {
      
      private var §_-JM§:Number;
      
      private var §_-Nb§:Number;
      
      private var texturesPath:String;
      
      private var §_-9Z§:Number;
      
      private var §_-Lq§:Stage3D;
      
      private var basePath:String;
      
      private var displacement:Vector3D = new Vector3D();
      
      public var §_-15§:Object = new Object();
      
      private var §_-E4§:Vector.<Number> = Vector.<Number>([-30,-60,12,10,3]);
      
      private var §_-05§:Number;
      
      private var §_-J§:Camera3D;
      
      private var collisionDetector:BodyKdTreeCollisionDetector;
      
      private var §_-9j§:SimpleObjectController;
      
      private var §_-43§:MenuScene;
      
      private var §_-Ft§:Vector.<Number> = Vector.<Number>([8,50,100,2,-1.5]);
      
      private var §throw§:Number = 0.005;
      
      private var §_-4D§:Number;
      
      private var §_-3a§:Vector.<Number> = Vector.<Number>([-1.64,-2,-2.96,-1.58,-1.58]);
      
      private var speed:Number = this.§throw§;
      
      public var §_-LG§:Car;
      
      public var color:int = 0;
      
      private var §_-CW§:Vector.<Number> = Vector.<Number>([0.007,0.007,0.014,1,1]);
      
      private var §_-3z§:Map;
      
      private var §_-Em§:PhysicsScene;
      
      private var §_-T§:Number;
      
      private var §_-0N§:Number;
      
      private var scene:Object3DContainer = new Object3DContainer();
      
      private var overlay:Sprite;
      
      private var §_-GU§:Vector.<Number> = Vector.<Number>([20,20,10,0,0]);
      
      private var view:View;
      
      private var §_-OM§:Boolean = false;
      
      private var info:InfoText;
      
      private var §_-Gk§:Camera3D;
      
      private const §_-CX§:int = 20;
      
      private var time:int = -1;
      
      private var §_-EG§:Boolean;
      
      private var index:int = -1;
      
      private var §_-1I§:Object3DContainer;
      
      private var §use§:Number;
      
      private var §_-6X§:Number;
      
      private var §_-N5§:Number;
      
      private var §_-97§:Vector.<Number> = Vector.<Number>([0,0,0,0,-8]);
      
      private var §_-DS§:Number;
      
      private var §_-FV§:Number;
      
      private var quality:Boolean = true;
      
      public function Game(param1:String, param2:String)
      {
         super();
         this.§_-EG§ = stage != null;
         this.basePath = param1;
         this.texturesPath = param2;
         if(stage != null)
         {
            this.onAddedToStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         }
      }
      
      private function §_-9P§(param1:KeyboardEvent) : void
      {
         var _loc2_:Boolean = param1.type == KeyboardEvent.KEY_DOWN;
         switch(param1.keyCode)
         {
            case Keyboard.UP:
               this.§_-LG§.upPressed = _loc2_;
               this.§_-LG§.speed = int(this.§_-LG§.upPressed) - int(this.§_-LG§.downPressed);
               break;
            case Keyboard.DOWN:
               this.§_-LG§.downPressed = _loc2_;
               this.§_-LG§.speed = int(this.§_-LG§.upPressed) - int(this.§_-LG§.downPressed);
               break;
            case Keyboard.LEFT:
               this.§_-LG§.leftPressed = _loc2_;
               this.§_-LG§.steering = int(this.§_-LG§.rightPressed) - int(this.§_-LG§.leftPressed);
               break;
            case Keyboard.RIGHT:
               this.§_-LG§.rightPressed = _loc2_;
               this.§_-LG§.steering = int(this.§_-LG§.rightPressed) - int(this.§_-LG§.leftPressed);
               break;
            case Keyboard.SPACE:
               this.§_-LG§.handBrake = _loc2_;
         }
      }
      
      public function §_-M6§() : void
      {
         if(this.§_-LG§ != null)
         {
            this.§_-LG§.reset();
         }
      }
      
      private function init(param1:Event) : void
      {
         stage.removeEventListener(Event.ENTER_FRAME,this.init);
         if(this.§_-EG§)
         {
            stage.scaleMode = StageScaleMode.NO_SCALE;
            stage.align = StageAlign.TOP_LEFT;
         }
         this.view = new View(this.§_-Lq§.context3D,stage.stageWidth,stage.stageHeight,this.quality ? 4 : 0,true);
         this.view.context3d.enableErrorChecking = false;
         this.§_-J§ = new Camera3D(1,1000000);
         this.§_-J§.view = this.view;
         this.§_-J§.sortTransparentObjects = false;
         this.§_-1I§ = new Object3DContainer();
         this.§_-1I§.addChild(this.§_-J§);
         this.§_-Z§();
         this.scene.addChild(this.§_-1I§);
         this.§_-Gk§ = new Camera3D(1,1000000);
         this.§_-Gk§.matrix = new Matrix3D(Vector.<Number>([-0.6484944224357605,-0.7612193822860718,0,0,-0.12790706753730774,0.10896598547697067,-0.9857820272445679,0,0.7503963708877563,-0.6392741203308105,-0.16802917420864105,0,-32.56391143798828,42.708526611328125,14.500702857971191,1]));
         this.§_-9j§ = new SimpleObjectController(stage,this.§_-Gk§,60,3);
         this.§_-9j§.unbindKey(37);
         this.§_-9j§.unbindKey(38);
         this.§_-9j§.unbindKey(39);
         this.§_-9j§.unbindKey(40);
         this.scene.addChild(this.§_-Gk§);
         if(this.§_-EG§)
         {
            addChild(this.§_-J§.diagram);
         }
         if(this.§_-EG§)
         {
            addChild(new PoweredByAlternativa());
         }
         this.info = new InfoText();
         this.info.x = 3;
         this.info.y = 3;
         this.info.write("Racing Demo, " + Capabilities.version + " " + this.§_-J§.view.context3d.driverInfo);
         this.info.write("Arrows — car control");
         this.info.write("Space — hand brake");
         this.info.write("R — reset car");
         this.info.write("Home/End — camera position");
         this.info.write("Q — change quality");
         this.info.write("Tab — debug");
         this.info.write("Enter — off/on free look");
         this.info.write("");
         if(this.§_-EG§)
         {
            addChild(this.info);
         }
         this.overlay = new Sprite();
         this.overlay.alpha = 0;
         this.overlay.tabEnabled = false;
         this.overlay.graphics.beginFill(0,0);
         this.overlay.graphics.drawRect(0,0,100,100);
         this.§_-3z§ = new Map(this.view,this.info);
         this.§_-3z§.addEventListener(Event.COMPLETE,this.§_-10§);
         this.§_-3z§.load(this.basePath,this.texturesPath,"city.a3d","physics.DAE");
      }
      
      private function getAngleDifference(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = Math.PI;
         var _loc4_:Number = _loc3_ + _loc3_;
         if(param1 > _loc3_)
         {
            param1 -= _loc4_;
         }
         if(param1 < -_loc3_)
         {
            param1 += _loc4_;
         }
         if(param2 > _loc3_)
         {
            param2 -= _loc4_;
         }
         if(param2 < -_loc3_)
         {
            param2 += _loc4_;
         }
         var _loc5_:Number = param2 - param1;
         if(_loc5_ > _loc3_)
         {
            return _loc5_ - _loc4_;
         }
         if(_loc5_ < -_loc3_)
         {
            return _loc5_ + _loc4_;
         }
         return _loc5_;
      }
      
      public function §_-Mh§() : void
      {
         if(this.overlay.parent != null)
         {
            removeChild(this.overlay);
         }
         this.overlay.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         stage.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.§_-J§.sortTransparentObjects = true;
         if(this.§_-43§.parent != null)
         {
            this.scene.removeChild(this.§_-43§);
         }
         this.scene.addChild(this.§_-3z§.container);
         this.§_-J§.x = this.§_-JM§;
         this.§_-J§.y = this.§_-Nb§;
         this.§_-J§.z = this.§_-9Z§;
         this.§_-J§.rotationX = this.§_-DS§;
         this.§_-4D§ = getTimer();
         this.§_-Em§.time = getTimer();
      }
      
      public function §_-Mz§() : void
      {
         if(stage != null)
         {
            this.quality = !this.quality;
            this.onResize();
         }
      }
      
      private function §_-P2§(param1:Event) : void
      {
         stage.removeEventListener(Event.ENTER_FRAME,this.§_-P2§);
         this.onResize();
      }
      
      public function §_-Oo§() : void
      {
      }
      
      public function §_-AY§() : void
      {
         var _loc1_:* = undefined;
         for(_loc1_ in this.§_-15§)
         {
            this.§_-Is§(_loc1_);
         }
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         if(this.§_-OM§)
         {
            this.speed = -(mouseX - this.§_-T§) / 250;
            if(this.speed < 0)
            {
               this.§throw§ = -0.005;
            }
            else if(this.speed > 0)
            {
               this.§throw§ = 0.005;
            }
            else
            {
               this.§throw§ = 0;
            }
            this.§_-OM§ = false;
         }
      }
      
      private function §_-IJ§() : Number
      {
         var _loc1_:int = 0;
         var _loc2_:Car = null;
         while(this.§_-Em§.time < (_loc1_ = getTimer()))
         {
            this.§_-Em§.update(this.§_-CX§);
            for each(_loc2_ in this.§_-15§)
            {
               _loc2_.updateBodyCollisions();
            }
         }
         return 1 + (_loc1_ - this.§_-Em§.time) / this.§_-CX§;
      }
      
      public function get progress() : Number
      {
         return this.§_-3z§ != null ? this.§_-3z§.progress : 0;
      }
      
      public function §_-O9§() : Boolean
      {
         var _loc1_:Car = null;
         for each(_loc1_ in this.§_-15§)
         {
            if(_loc1_ != this.§_-LG§)
            {
               _loc1_.calcDerivedData();
               if(this.collisionDetector.testCollision(_loc1_.collisionPrimitives.head.primitive,this.§_-LG§.collisionPrimitives.head.primitive))
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      public function start() : void
      {
         stage.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         stage.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.§_-Nz§);
         stage.addEventListener(Event.RESIZE,this.onResize);
         stage.addEventListener(Event.ENTER_FRAME,this.§_-P2§);
      }
      
      private function onResize(param1:Event = null) : void
      {
         if("viewPort" in this.§_-Lq§)
         {
            this.§_-Lq§["viewPort"] = new Rectangle(0,0,stage.stageWidth,stage.stageHeight);
         }
         this.view.configureBackBuffer(stage.stageWidth,stage.stageHeight,this.quality ? 4 : 0,true);
         this.overlay.width = stage.stageWidth;
         this.overlay.height = stage.stageHeight;
      }
      
      public function §_-2Z§(param1:int, param2:String, param3:Boolean, param4:Vector3D) : Car
      {
         if(this.§_-15§[param2])
         {
            throw new ArgumentError("Identifier " + param2 + " already exists.");
         }
         var _loc5_:Car = new Car(this.view,param1,param3,1000,20000);
         _loc5_.carID = param2;
         _loc5_.setPositionXYZ(param4.x,param4.y,param4.z);
         _loc5_.state.orientation.setFromEulerAnglesXYZ(0,0,param4.w);
         _loc5_.saveState();
         this.scene.addChild(_loc5_.skin);
         this.scene.addChild(_loc5_.shadow);
         this.§_-Em§.addBody(_loc5_);
         this.collisionDetector.addBody(_loc5_);
         this.§_-15§[param2] = _loc5_;
         _loc5_.updateSkin();
         if(!param3)
         {
            this.§_-LG§ = _loc5_;
            this.§_-1I§.x = param4.x;
            this.§_-1I§.y = param4.y;
            this.§_-1I§.z = param4.z;
            this.§_-1I§.rotationZ = param4.w;
            this.§_-1I§.rotationZ %= Math.PI * 2;
            this.§_-J§.x = this.§_-JM§;
            this.§_-J§.y = this.§_-Nb§;
            this.§_-J§.z = this.§_-9Z§;
            this.§_-J§.rotationX = this.§_-DS§;
         }
         _loc5_.carSound = new CarSound();
         _loc5_.disableBodyCollisions();
         return _loc5_;
      }
      
      private function §_-10§(param1:Event) : void
      {
         var _loc2_:SkyBox = new SkyBox(this.view,100000);
         _loc2_.rotationZ = -20 * Math.PI / 180;
         this.scene.addChild(_loc2_);
         this.§_-43§ = new MenuScene(this.view);
         this.collisionDetector = new BodyKdTreeCollisionDetector();
         this.§_-Em§ = new PhysicsScene();
         this.§_-Em§.gravity = new Vector3(0,0,-100);
         this.§_-Em§.usePrediction = true;
         this.§_-Em§.collisionDetector = this.collisionDetector;
         this.§_-Em§.maxPenResolutionSpeed = 2;
         var _loc3_:BoundBox = new BoundBox();
         _loc3_.setSize(-10000,-10000,-10000,10000,10000,10000);
         this.§_-3z§.collisionPrimitives.push(new CollisionRect(new Vector3(3000,3000,0),1));
         this.collisionDetector.createTree(this.§_-3z§.collisionPrimitives,_loc3_);
         if(this.§_-EG§)
         {
            this.§_-LG§ = this.§_-2Z§(11535872,"main",false,new Vector3D(0,0,5,0));
            this.§_-1I§.x = 0;
            this.§_-1I§.y = 0;
            this.§_-1I§.z = 0;
            this.§_-1I§.rotationZ = 0;
            stage.addEventListener(KeyboardEvent.KEY_DOWN,this.§_-9P§);
            stage.addEventListener(KeyboardEvent.KEY_UP,this.§_-9P§);
            this.§_-Mh§();
         }
         if(this.§_-EG§)
         {
            this.start();
         }
         else
         {
            dispatchEvent(new Event(Event.COMPLETE));
         }
      }
      
      public function §_-4i§() : void
      {
         this.§_-1I§.x = 0;
         this.§_-1I§.y = 0;
         this.§_-1I§.z = 0;
         this.§_-1I§.rotationZ = -Math.PI * 3.4 / 4;
         this.§_-J§.rotationX = -108 * Math.PI / 180;
         this.§_-J§.y = -27;
         this.§_-J§.z = 4;
         this.§throw§ = 0.005;
         this.speed = this.§throw§;
         addChildAt(this.overlay,0);
         this.overlay.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         stage.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.§_-J§.sortTransparentObjects = false;
         if(this.§_-Gk§.view != null)
         {
            this.§_-J§.view = this.§_-Gk§.view;
            this.§_-Gk§.view = null;
            if(this.§_-Gk§.diagram.parent != null)
            {
               removeChild(this.§_-Gk§.diagram);
               addChild(this.§_-J§.diagram);
            }
         }
         if(this.§_-3z§.container.parent != null)
         {
            this.scene.removeChild(this.§_-3z§.container);
         }
         this.scene.addChild(this.§_-43§);
      }
      
      public function §_-Og§(param1:String) : Car
      {
         return this.§_-15§[param1];
      }
      
      private function onAddedToStage(param1:Event = null) : void
      {
         this.§_-Lq§ = stage.stage3Ds[0];
         this.§_-Lq§.addEventListener(Event.CONTEXT3D_CREATE,this.init);
         this.§_-Lq§.requestContext3D(Context3DRenderMode.AUTO);
      }
      
      public function §_-Is§(param1:String) : Car
      {
         var _loc2_:Car = this.§_-15§[param1];
         if(_loc2_ == null)
         {
            throw new ArgumentError("Car not found.");
         }
         this.scene.removeChild(_loc2_.skin);
         this.scene.removeChild(_loc2_.shadow);
         this.§_-Em§.removeBody(_loc2_);
         this.collisionDetector.removeBody(_loc2_);
         if(_loc2_ == this.§_-LG§)
         {
            this.§_-LG§ = null;
         }
         _loc2_.carSound.dispose();
         _loc2_.carSound = null;
         delete this.§_-15§[param1];
         return _loc2_;
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:Car = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(this.§_-3z§.container.parent != null)
         {
            if(this.time < 0)
            {
               this.time = getTimer();
            }
            _loc2_ = getTimer();
            _loc3_ = _loc2_ - this.time;
            this.time = _loc2_;
            _loc4_ = this.§_-IJ§();
            for each(_loc5_ in this.§_-15§)
            {
               _loc5_.interpolateSkin(_loc4_,0.001 * _loc3_);
            }
            _loc6_ = 0.15;
            if(this.index == 0)
            {
               _loc6_ = 0.3;
            }
            _loc6_ *= _loc3_ / 60;
            if(_loc6_ > 1)
            {
               _loc6_ = 1;
            }
            this.§_-J§.x += (this.§_-JM§ - this.§_-J§.x) * _loc6_;
            this.§_-J§.y += (this.§_-Nb§ - this.§_-J§.y) * _loc6_;
            this.§_-J§.z += (this.§_-9Z§ - this.§_-J§.z) * _loc6_;
            this.§_-J§.rotationX += (this.§_-DS§ - this.§_-J§.rotationX) * _loc6_;
            if(this.§_-LG§ != null)
            {
               if(this.index == 3 || this.index == 4)
               {
                  this.§_-1I§.rotationX = this.§_-LG§.skin.rotationX;
               }
               else
               {
                  this.§_-1I§.rotationX = 0;
               }
               _loc7_ = Math.abs(this.§_-LG§.relativeSpeed);
               _loc6_ = this.§_-6X§ * _loc7_ * _loc7_;
               this.displacement.x = this.§_-LG§.skin.x - this.§_-1I§.x;
               this.displacement.y = this.§_-LG§.skin.y - this.§_-1I§.y;
               this.displacement.z = this.§_-LG§.skin.z - this.§_-1I§.z;
               this.displacement.normalize();
               this.displacement.scaleBy(_loc6_);
               this.§_-1I§.x = this.§_-LG§.skin.x - this.displacement.x;
               this.§_-1I§.y = this.§_-LG§.skin.y - this.displacement.y;
               this.§_-1I§.z = this.§_-LG§.skin.z - this.displacement.z;
               _loc6_ = this.§_-05§ * _loc3_;
               if(_loc6_ > 1)
               {
                  _loc6_ = 1;
               }
               this.§_-1I§.rotationZ += this.getAngleDifference(this.§_-1I§.rotationZ,this.§_-LG§.skin.rotationZ) * _loc6_;
               this.§_-1I§.rotationZ %= Math.PI * 2;
            }
            if(this.§_-Gk§.view != null && this.§_-9j§ != null)
            {
               this.§_-9j§.update();
            }
            for each(_loc5_ in this.§_-15§)
            {
               _loc5_.§_-5o§(this.§_-J§.view != null ? this.§_-J§ : this.§_-Gk§);
            }
         }
         if(this.§_-43§.parent != null)
         {
            if(this.§_-OM§)
            {
               this.§_-1I§.rotationZ = this.§use§ - (mouseX - this.§_-FV§) / 250;
               this.§_-T§ = mouseX;
               this.§_-0N§ = mouseY;
            }
            else
            {
               this.speed += (this.§throw§ - this.speed) * 0.01;
               this.§_-1I§.rotationZ += this.speed;
            }
            this.§_-43§.color = this.color;
            this.§_-43§.update();
         }
         if(this.§_-J§.view != null)
         {
            this.§_-J§.render();
         }
         if(this.§_-Gk§.view != null)
         {
            this.§_-Gk§.render();
         }
      }
      
      private function §_-Nz§(param1:KeyboardEvent) : void
      {
         var _loc2_:Matrix3D = null;
         switch(param1.keyCode)
         {
            case 81:
               if(this.§_-EG§)
               {
                  this.§_-Mz§();
               }
               break;
            case 65:
               if(this.§_-EG§)
               {
                  this.§_-Oo§();
               }
               break;
            case 82:
               if(this.§_-EG§)
               {
                  this.§_-M6§();
               }
               break;
            case 67:
               if(this.§_-EG§)
               {
                  this.§_-Z§();
               }
               break;
            case Keyboard.G:
               if(this.§_-J§.view != null)
               {
                  if(this.§_-J§.diagram.parent != null)
                  {
                     removeChild(this.§_-J§.diagram);
                     break;
                  }
                  addChild(this.§_-J§.diagram);
                  break;
               }
               if(this.§_-Gk§.diagram.parent != null)
               {
                  removeChild(this.§_-Gk§.diagram);
                  break;
               }
               addChild(this.§_-Gk§.diagram);
               break;
            case Keyboard.M:
               if(this.§_-3z§.container.parent != null)
               {
                  if(this.§_-Gk§.view != null)
                  {
                     this.§_-J§.view = this.§_-Gk§.view;
                     this.§_-Gk§.view = null;
                     if(this.§_-Gk§.diagram.parent != null)
                     {
                        removeChild(this.§_-Gk§.diagram);
                        addChild(this.§_-J§.diagram);
                     }
                     break;
                  }
                  this.§_-Gk§.view = this.§_-J§.view;
                  this.§_-J§.view = null;
                  if(this.§_-J§.diagram.parent != null)
                  {
                     removeChild(this.§_-J§.diagram);
                     addChild(this.§_-Gk§.diagram);
                  }
                  _loc2_ = new Matrix3D(Vector.<Number>([-0.6484944224357605,-0.7612193822860718,0,0,-0.12790706753730774,0.10896598547697067,-0.9857820272445679,0,0.7503963708877563,-0.6392741203308105,-0.16802917420864105,0,-32.56391143798828,42.708526611328125,14.500702857971191,1]));
                  if(this.§_-LG§ != null)
                  {
                     _loc2_.append(this.§_-LG§.skin.matrix);
                  }
                  this.§_-Gk§.matrix = _loc2_;
                  this.§_-9j§.object = this.§_-Gk§;
               }
         }
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         this.§_-FV§ = mouseX;
         this.§_-N5§ = mouseY;
         this.§use§ = this.§_-1I§.rotationZ;
         this.§_-OM§ = true;
      }
      
      public function §_-Z§() : void
      {
         ++this.index;
         if(this.index == this.§_-97§.length)
         {
            this.index = 0;
         }
         this.§_-JM§ = this.§_-97§[this.index];
         this.§_-Nb§ = this.§_-E4§[this.index];
         this.§_-9Z§ = this.§_-Ft§[this.index];
         this.§_-DS§ = this.§_-3a§[this.index];
         this.§_-6X§ = this.§_-GU§[this.index];
         this.§_-05§ = this.§_-CW§[this.index];
         if(this.index == 4)
         {
            this.§_-J§.x = this.§_-JM§;
            this.§_-J§.y = this.§_-Nb§;
            this.§_-J§.z = this.§_-9Z§;
            this.§_-J§.rotationX = this.§_-DS§;
         }
         else if(this.index == 0)
         {
            this.§_-J§.y += (this.§_-Nb§ - this.§_-J§.y) * 0.5;
         }
      }
   }
}

