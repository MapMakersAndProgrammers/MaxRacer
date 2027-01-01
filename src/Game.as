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
      
      private var cameraX:Number;
      
      private var cameraY:Number;
      
      private var texturesPath:String;
      
      private var cameraZ:Number;
      
      private var stage3D:Stage3D;
      
      private var basePath:String;
      
      private var displacement:Vector3D = new Vector3D();
      
      public var cars:Object = new Object();
      
      private var cameraPresetsY:Vector.<Number> = Vector.<Number>([-30,-60,12,10,3]);
      
      private var cameraRotationSpeed:Number;
      
      private var camera:Camera3D;
      
      private var collisionDetector:BodyKdTreeCollisionDetector;
      
      private var controller:SimpleObjectController;
      
      private var menuScene:MenuScene;
      
      private var cameraPresetsZ:Vector.<Number> = Vector.<Number>([8,50,100,2,-1.5]);
      
      private var targetSpeed:Number = 0.005;
      
      private var startTime:Number;
      
      private var cameraPresetsRotationX:Vector.<Number> = Vector.<Number>([-1.64,-2,-2.96,-1.58,-1.58]);
      
      private var speed:Number = targetSpeed;
      
      public var mainCar:Car;
      
      public var color:int = 0;
      
      private var cameraPresetsRotationSpeed:Vector.<Number> = Vector.<Number>([0.007,0.007,0.014,1,1]);
      
      private var map:Map;
      
      private var physicsScene:PhysicsScene;
      
      private var lastMouseX:Number;
      
      private var lastMouseY:Number;
      
      private var scene:Object3DContainer = new Object3DContainer();
      
      private var overlay:Sprite;
      
      private var cameraPresetsDisplacement:Vector.<Number> = Vector.<Number>([20,20,10,0,0]);
      
      private var view:View;
      
      private var dragging:Boolean = false;
      
      private var info:InfoText;
      
      private var freeCamera:Camera3D;
      
      private const PHYSICS_STEP:int = 20;
      
      private var time:int = -1;
      
      private var standalone:Boolean;
      
      private var index:int = -1;
      
      private var cameraContainer:Object3DContainer;
      
      private var mouseDownRotationZ:Number;
      
      private var cameraDisplacement:Number;
      
      private var mouseDownY:Number;
      
      private var cameraPresetsX:Vector.<Number> = Vector.<Number>([0,0,0,0,-8]);
      
      private var cameraRotationX:Number;
      
      private var mouseDownX:Number;
      
      private var quality:Boolean = true;
      
      public function Game(param1:String, param2:String)
      {
         super();
         this.standalone = stage != null;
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
      
      private function onControlKey(param1:KeyboardEvent) : void
      {
         var _loc2_:Boolean = param1.type == KeyboardEvent.KEY_DOWN;
         switch(param1.keyCode)
         {
            case Keyboard.UP:
               this.mainCar.upPressed = _loc2_;
               this.mainCar.speed = int(this.mainCar.upPressed) - int(this.mainCar.downPressed);
               break;
            case Keyboard.DOWN:
               this.mainCar.downPressed = _loc2_;
               this.mainCar.speed = int(this.mainCar.upPressed) - int(this.mainCar.downPressed);
               break;
            case Keyboard.LEFT:
               this.mainCar.leftPressed = _loc2_;
               this.mainCar.steering = int(this.mainCar.rightPressed) - int(this.mainCar.leftPressed);
               break;
            case Keyboard.RIGHT:
               this.mainCar.rightPressed = _loc2_;
               this.mainCar.steering = int(this.mainCar.rightPressed) - int(this.mainCar.leftPressed);
               break;
            case Keyboard.SPACE:
               this.mainCar.handBrake = _loc2_;
         }
      }
      
      public function resetCar() : void
      {
         if(this.mainCar != null)
         {
            this.mainCar.reset();
         }
      }
      
      private function init(param1:Event) : void
      {
         stage.removeEventListener(Event.ENTER_FRAME,this.init);
         if(this.standalone)
         {
            stage.scaleMode = StageScaleMode.NO_SCALE;
            stage.align = StageAlign.TOP_LEFT;
         }
         this.view = new View(this.stage3D.context3D,stage.stageWidth,stage.stageHeight,this.quality ? 4 : 0,true);
         this.view.context3d.enableErrorChecking = false;
         this.camera = new Camera3D(1,1000000);
         this.camera.view = this.view;
         this.camera.sortTransparentObjects = false;
         this.cameraContainer = new Object3DContainer();
         this.cameraContainer.addChild(this.camera);
         this.nextCamera();
         this.scene.addChild(this.cameraContainer);
         this.freeCamera = new Camera3D(1,1000000);
         this.freeCamera.matrix = new Matrix3D(Vector.<Number>([-0.6484944224357605,-0.7612193822860718,0,0,-0.12790706753730774,0.10896598547697067,-0.9857820272445679,0,0.7503963708877563,-0.6392741203308105,-0.16802917420864105,0,-32.56391143798828,42.708526611328125,14.500702857971191,1]));
         this.controller = new SimpleObjectController(stage,this.freeCamera,60,3);
         this.controller.unbindKey(Keyboard.LEFT);
         this.controller.unbindKey(Keyboard.UP);
         this.controller.unbindKey(Keyboard.RIGHT);
         this.controller.unbindKey(Keyboard.DOWN);
         this.scene.addChild(this.freeCamera);
         if(this.standalone)
         {
            addChild(this.camera.diagram);
         }
         if(this.standalone)
         {
            addChild(new PoweredByAlternativa());
         }
         this.info = new InfoText();
         this.info.x = 3;
         this.info.y = 3;
         this.info.write("Racing Demo, " + Capabilities.version + " " + this.camera.view.context3d.driverInfo);
         this.info.write("Arrows — car control");
         this.info.write("Space — hand brake");
         this.info.write("R — reset car");
         this.info.write("Home/End — camera position");
         this.info.write("Q — change quality");
         this.info.write("Tab — debug");
         this.info.write("Enter — off/on free look");
         this.info.write("");
         if(this.standalone)
         {
            addChild(this.info);
         }
         this.overlay = new Sprite();
         this.overlay.alpha = 0;
         this.overlay.tabEnabled = false;
         this.overlay.graphics.beginFill(0,0);
         this.overlay.graphics.drawRect(0,0,100,100);
         this.map = new Map(this.view,this.info);
         this.map.addEventListener(Event.COMPLETE,this.onMapComplete);
         this.map.load(this.basePath,this.texturesPath,"city.a3d","physics.DAE");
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
      
      public function showMap() : void
      {
         if(this.overlay.parent != null)
         {
            removeChild(this.overlay);
         }
         this.overlay.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         stage.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.camera.sortTransparentObjects = true;
         if(this.menuScene.parent != null)
         {
            this.scene.removeChild(this.menuScene);
         }
         this.scene.addChild(this.map.container);
         this.camera.x = this.cameraX;
         this.camera.y = this.cameraY;
         this.camera.z = this.cameraZ;
         this.camera.rotationX = this.cameraRotationX;
         this.startTime = getTimer();
         this.physicsScene.time = getTimer();
      }
      
      public function changeQuality() : void
      {
         if(stage != null)
         {
            this.quality = !this.quality;
            this.onResize();
         }
      }
      
      private function onFirstFrame(param1:Event) : void
      {
         stage.removeEventListener(Event.ENTER_FRAME,this.onFirstFrame);
         this.onResize();
      }
      
      public function name_Oo() : void
      {
      }
      
      public function removeAllCars() : void
      {
         var _loc1_:* = undefined;
         for(_loc1_ in this.cars)
         {
            this.removeCar(_loc1_);
         }
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         if(this.dragging)
         {
            this.speed = -(mouseX - this.lastMouseX) / 250;
            if(this.speed < 0)
            {
               this.targetSpeed = -0.005;
            }
            else if(this.speed > 0)
            {
               this.targetSpeed = 0.005;
            }
            else
            {
               this.targetSpeed = 0;
            }
            this.dragging = false;
         }
      }
      
      private function updatePhysics() : Number
      {
         var _loc1_:int = 0;
         var _loc2_:Car = null;
         while(this.physicsScene.time < (_loc1_ = getTimer()))
         {
            this.physicsScene.update(this.PHYSICS_STEP);
            for each(_loc2_ in this.cars)
            {
               _loc2_.updateBodyCollisions();
            }
         }
         return 1 + (_loc1_ - this.physicsScene.time) / this.PHYSICS_STEP;
      }
      
      public function get progress() : Number
      {
         return this.map != null ? this.map.progress : 0;
      }
      
      public function name_O9() : Boolean
      {
         var _loc1_:Car = null;
         for each(_loc1_ in this.cars)
         {
            if(_loc1_ != this.mainCar)
            {
               _loc1_.calcDerivedData();
               if(this.collisionDetector.testCollision(_loc1_.collisionPrimitives.head.primitive,this.mainCar.collisionPrimitives.head.primitive))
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
         stage.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         stage.addEventListener(Event.RESIZE,this.onResize);
         stage.addEventListener(Event.ENTER_FRAME,this.onFirstFrame);
      }
      
      private function onResize(param1:Event = null) : void
      {
         if("viewPort" in this.stage3D)
         {
            this.stage3D["viewPort"] = new Rectangle(0,0,stage.stageWidth,stage.stageHeight);
         }
         this.view.configureBackBuffer(stage.stageWidth,stage.stageHeight,this.quality ? 4 : 0,true);
         this.overlay.width = stage.stageWidth;
         this.overlay.height = stage.stageHeight;
      }
      
      public function addCar(param1:int, param2:String, param3:Boolean, param4:Vector3D) : Car
      {
         if(this.cars[param2])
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
         this.physicsScene.addBody(_loc5_);
         this.collisionDetector.addBody(_loc5_);
         this.cars[param2] = _loc5_;
         _loc5_.updateSkin();
         if(!param3)
         {
            this.mainCar = _loc5_;
            this.cameraContainer.x = param4.x;
            this.cameraContainer.y = param4.y;
            this.cameraContainer.z = param4.z;
            this.cameraContainer.rotationZ = param4.w;
            this.cameraContainer.rotationZ %= Math.PI * 2;
            this.camera.x = this.cameraX;
            this.camera.y = this.cameraY;
            this.camera.z = this.cameraZ;
            this.camera.rotationX = this.cameraRotationX;
         }
         _loc5_.carSound = new CarSound();
         _loc5_.disableBodyCollisions();
         return _loc5_;
      }
      
      private function onMapComplete(param1:Event) : void
      {
         var _loc2_:SkyBox = new SkyBox(this.view,100000);
         _loc2_.rotationZ = -20 * Math.PI / 180;
         this.scene.addChild(_loc2_);
         this.menuScene = new MenuScene(this.view);
         this.collisionDetector = new BodyKdTreeCollisionDetector();
         this.physicsScene = new PhysicsScene();
         this.physicsScene.gravity = new Vector3(0,0,-100);
         this.physicsScene.usePrediction = true;
         this.physicsScene.collisionDetector = this.collisionDetector;
         this.physicsScene.maxPenResolutionSpeed = 2;
         var _loc3_:BoundBox = new BoundBox();
         _loc3_.setSize(-10000,-10000,-10000,10000,10000,10000);
         this.map.collisionPrimitives.push(new CollisionRect(new Vector3(3000,3000,0),1));
         this.collisionDetector.createTree(this.map.collisionPrimitives,_loc3_);
         if(this.standalone)
         {
            this.mainCar = this.addCar(11535872,"main",false,new Vector3D(0,0,5,0));
            this.cameraContainer.x = 0;
            this.cameraContainer.y = 0;
            this.cameraContainer.z = 0;
            this.cameraContainer.rotationZ = 0;
            stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onControlKey);
            stage.addEventListener(KeyboardEvent.KEY_UP,this.onControlKey);
            this.showMap();
         }
         if(this.standalone)
         {
            this.start();
         }
         else
         {
            dispatchEvent(new Event(Event.COMPLETE));
         }
      }
      
      public function showMenuScene() : void
      {
         this.cameraContainer.x = 0;
         this.cameraContainer.y = 0;
         this.cameraContainer.z = 0;
         this.cameraContainer.rotationZ = -Math.PI * 3.4 / 4;
         this.camera.rotationX = -108 * Math.PI / 180;
         this.camera.y = -27;
         this.camera.z = 4;
         this.targetSpeed = 0.005;
         this.speed = this.targetSpeed;
         addChildAt(this.overlay,0);
         this.overlay.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         stage.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.camera.sortTransparentObjects = false;
         if(this.freeCamera.view != null)
         {
            this.camera.view = this.freeCamera.view;
            this.freeCamera.view = null;
            if(this.freeCamera.diagram.parent != null)
            {
               removeChild(this.freeCamera.diagram);
               addChild(this.camera.diagram);
            }
         }
         if(this.map.container.parent != null)
         {
            this.scene.removeChild(this.map.container);
         }
         this.scene.addChild(this.menuScene);
      }
      
      public function getCar(param1:String) : Car
      {
         return this.cars[param1];
      }
      
      private function onAddedToStage(param1:Event = null) : void
      {
         this.stage3D = stage.stage3Ds[0];
         this.stage3D.addEventListener(Event.CONTEXT3D_CREATE,this.init);
         this.stage3D.requestContext3D(Context3DRenderMode.AUTO);
      }
      
      public function removeCar(param1:String) : Car
      {
         var _loc2_:Car = this.cars[param1];
         if(_loc2_ == null)
         {
            throw new ArgumentError("Car not found.");
         }
         this.scene.removeChild(_loc2_.skin);
         this.scene.removeChild(_loc2_.shadow);
         this.physicsScene.removeBody(_loc2_);
         this.collisionDetector.removeBody(_loc2_);
         if(_loc2_ == this.mainCar)
         {
            this.mainCar = null;
         }
         _loc2_.carSound.dispose();
         _loc2_.carSound = null;
         delete this.cars[param1];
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
         if(this.map.container.parent != null)
         {
            if(this.time < 0)
            {
               this.time = getTimer();
            }
            _loc2_ = getTimer();
            _loc3_ = _loc2_ - this.time;
            this.time = _loc2_;
            _loc4_ = this.updatePhysics();
            for each(_loc5_ in this.cars)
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
            this.camera.x += (this.cameraX - this.camera.x) * _loc6_;
            this.camera.y += (this.cameraY - this.camera.y) * _loc6_;
            this.camera.z += (this.cameraZ - this.camera.z) * _loc6_;
            this.camera.rotationX += (this.cameraRotationX - this.camera.rotationX) * _loc6_;
            if(this.mainCar != null)
            {
               if(this.index == 3 || this.index == 4)
               {
                  this.cameraContainer.rotationX = this.mainCar.skin.rotationX;
               }
               else
               {
                  this.cameraContainer.rotationX = 0;
               }
               _loc7_ = Math.abs(this.mainCar.relativeSpeed);
               _loc6_ = this.cameraDisplacement * _loc7_ * _loc7_;
               this.displacement.x = this.mainCar.skin.x - this.cameraContainer.x;
               this.displacement.y = this.mainCar.skin.y - this.cameraContainer.y;
               this.displacement.z = this.mainCar.skin.z - this.cameraContainer.z;
               this.displacement.normalize();
               this.displacement.scaleBy(_loc6_);
               this.cameraContainer.x = this.mainCar.skin.x - this.displacement.x;
               this.cameraContainer.y = this.mainCar.skin.y - this.displacement.y;
               this.cameraContainer.z = this.mainCar.skin.z - this.displacement.z;
               _loc6_ = this.cameraRotationSpeed * _loc3_;
               if(_loc6_ > 1)
               {
                  _loc6_ = 1;
               }
               this.cameraContainer.rotationZ += this.getAngleDifference(this.cameraContainer.rotationZ,this.mainCar.skin.rotationZ) * _loc6_;
               this.cameraContainer.rotationZ %= Math.PI * 2;
            }
            if(this.freeCamera.view != null && this.controller != null)
            {
               this.controller.update();
            }
            for each(_loc5_ in this.cars)
            {
               _loc5_.name_5o(this.camera.view != null ? this.camera : this.freeCamera);
            }
         }
         if(this.menuScene.parent != null)
         {
            if(this.dragging)
            {
               this.cameraContainer.rotationZ = this.mouseDownRotationZ - (mouseX - this.mouseDownX) / 250;
               this.lastMouseX = mouseX;
               this.lastMouseY = mouseY;
            }
            else
            {
               this.speed += (this.targetSpeed - this.speed) * 0.01;
               this.cameraContainer.rotationZ += this.speed;
            }
            this.menuScene.color = this.color;
            this.menuScene.update();
         }
         if(this.camera.view != null)
         {
            this.camera.render();
         }
         if(this.freeCamera.view != null)
         {
            this.freeCamera.render();
         }
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:Matrix3D = null;
         switch(param1.keyCode)
         {
            case Keyboard.Q:
               if(this.standalone)
               {
                  this.changeQuality();
               }
               break;
            case Keyboard.A:
               if(this.standalone)
               {
                  this.name_Oo();
               }
               break;
            case Keyboard.R:
               if(this.standalone)
               {
                  this.resetCar();
               }
               break;
            case Keyboard.C:
               if(this.standalone)
               {
                  this.nextCamera();
               }
               break;
            case Keyboard.G:
               if(this.camera.view != null)
               {
                  if(this.camera.diagram.parent != null)
                  {
                     removeChild(this.camera.diagram);
                     break;
                  }
                  addChild(this.camera.diagram);
                  break;
               }
               if(this.freeCamera.diagram.parent != null)
               {
                  removeChild(this.freeCamera.diagram);
                  break;
               }
               addChild(this.freeCamera.diagram);
               break;
            case Keyboard.M:
               if(this.map.container.parent != null)
               {
                  if(this.freeCamera.view != null)
                  {
                     this.camera.view = this.freeCamera.view;
                     this.freeCamera.view = null;
                     if(this.freeCamera.diagram.parent != null)
                     {
                        removeChild(this.freeCamera.diagram);
                        addChild(this.camera.diagram);
                     }
                     break;
                  }
                  this.freeCamera.view = this.camera.view;
                  this.camera.view = null;
                  if(this.camera.diagram.parent != null)
                  {
                     removeChild(this.camera.diagram);
                     addChild(this.freeCamera.diagram);
                  }
                  _loc2_ = new Matrix3D(Vector.<Number>([-0.6484944224357605,-0.7612193822860718,0,0,-0.12790706753730774,0.10896598547697067,-0.9857820272445679,0,0.7503963708877563,-0.6392741203308105,-0.16802917420864105,0,-32.56391143798828,42.708526611328125,14.500702857971191,1]));
                  if(this.mainCar != null)
                  {
                     _loc2_.append(this.mainCar.skin.matrix);
                  }
                  this.freeCamera.matrix = _loc2_;
                  this.controller.object = this.freeCamera;
               }
         }
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         this.mouseDownX = mouseX;
         this.mouseDownY = mouseY;
         this.mouseDownRotationZ = this.cameraContainer.rotationZ;
         this.dragging = true;
      }
      
      public function nextCamera() : void
      {
         ++this.index;
         if(this.index == this.cameraPresetsX.length)
         {
            this.index = 0;
         }
         this.cameraX = this.cameraPresetsX[this.index];
         this.cameraY = this.cameraPresetsY[this.index];
         this.cameraZ = this.cameraPresetsZ[this.index];
         this.cameraRotationX = this.cameraPresetsRotationX[this.index];
         this.cameraDisplacement = this.cameraPresetsDisplacement[this.index];
         this.cameraRotationSpeed = this.cameraPresetsRotationSpeed[this.index];
         if(this.index == 4)
         {
            this.camera.x = this.cameraX;
            this.camera.y = this.cameraY;
            this.camera.z = this.cameraZ;
            this.camera.rotationX = this.cameraRotationX;
         }
         else if(this.index == 0)
         {
            this.camera.y += (this.cameraY - this.camera.y) * 0.5;
         }
      }
   }
}

