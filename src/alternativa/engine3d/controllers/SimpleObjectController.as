package alternativa.engine3d.controllers
{
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Camera3D;
   import flash.display.InteractiveObject;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Matrix3D;
   import flash.geom.Point;
   import flash.geom.Vector3D;
   import flash.ui.Keyboard;
   import flash.utils.getTimer;
   
   public class SimpleObjectController
   {
      
      public static const ACTION_FORWARD:String = "ACTION_FORWARD";
      
      public static const ACTION_BACK:String = "ACTION_BACK";
      
      public static const ACTION_LEFT:String = "ACTION_LEFT";
      
      public static const ACTION_RIGHT:String = "ACTION_RIGHT";
      
      public static const ACTION_UP:String = "ACTION_UP";
      
      public static const ACTION_DOWN:String = "ACTION_DOWN";
      
      public static const ACTION_PITCH_UP:String = "ACTION_PITCH_UP";
      
      public static const ACTION_PITCH_DOWN:String = "ACTION_PITCH_DOWN";
      
      public static const ACTION_YAW_LEFT:String = "ACTION_YAW_LEFT";
      
      public static const ACTION_YAW_RIGHT:String = "ACTION_YAW_RIGHT";
      
      public static const ACTION_ACCELERATE:String = "ACTION_ACCELERATE";
      
      public static const ACTION_MOUSE_LOOK:String = "ACTION_MOUSE_LOOK";
      
      private var _down:Boolean;
      
      private var _forward:Boolean;
      
      protected var keyBindings:Object = {};
      
      public var minPitch:Number = -1e+22;
      
      private var _vout:Vector.<Number> = new Vector.<Number>(3);
      
      private var displacement:Vector3D = new Vector3D();
      
      private var _right:Boolean;
      
      public var mouseSensitivity:Number;
      
      public var maxPitch:Number = 1e+22;
      
      private var _back:Boolean;
      
      public var speed:Number;
      
      private var _up:Boolean;
      
      private var time:int;
      
      private var eventSource:InteractiveObject;
      
      private var _vin:Vector.<Number> = new Vector.<Number>(3);
      
      private var _object:Object3D;
      
      private var mouseLook:Boolean;
      
      private var _left:Boolean;
      
      public var speedMultiplier:Number;
      
      private var mousePoint:Point = new Point();
      
      private var objectTransform:Vector.<Vector3D>;
      
      private var actionBindings:Object = {};
      
      public var smoothing:Number = 0;
      
      private var _accelerate:Boolean;
      
      public function SimpleObjectController(eventSource:InteractiveObject, object:Object3D, speed:Number, speedMultiplier:Number = 3, mouseSensitivity:Number = 1)
      {
         super();
         this.eventSource = eventSource;
         this.object = object;
         this.speed = speed;
         this.speedMultiplier = speedMultiplier;
         this.mouseSensitivity = mouseSensitivity;
         this.actionBindings[ACTION_FORWARD] = this.moveForward;
         this.actionBindings[ACTION_BACK] = this.moveBack;
         this.actionBindings[ACTION_LEFT] = this.moveLeft;
         this.actionBindings[ACTION_RIGHT] = this.moveRight;
         this.actionBindings[ACTION_UP] = this.moveUp;
         this.actionBindings[ACTION_DOWN] = this.moveDown;
         this.actionBindings[ACTION_ACCELERATE] = this.accelerate;
         this.setDefaultBindings();
         this.enable();
      }
      
      private function onKey(e:KeyboardEvent) : void
      {
         var _loc2_:Function = this.keyBindings[e.keyCode];
         if(_loc2_ != null)
         {
            _loc2_.call(this,e.type == KeyboardEvent.KEY_DOWN);
         }
      }
      
      public function enable() : void
      {
         this.eventSource.addEventListener(KeyboardEvent.KEY_DOWN,this.onKey);
         this.eventSource.addEventListener(KeyboardEvent.KEY_UP,this.onKey);
         this.eventSource.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this.eventSource.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
      }
      
      public function lookAtXYZ(x:Number, y:Number, z:Number) : void
      {
         if(this._object == null)
         {
            return;
         }
         var _loc4_:Vector3D = this.objectTransform[0];
         var _loc5_:Number = x - _loc4_.x;
         var _loc6_:Number = y - _loc4_.y;
         var _loc7_:Number = z - _loc4_.z;
         _loc4_ = this.objectTransform[1];
         _loc4_.x = Math.atan2(_loc7_,Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_));
         if(this._object is Camera3D)
         {
            _loc4_.x -= 0.5 * Math.PI;
         }
         _loc4_.y = 0;
         _loc4_.z = -Math.atan2(_loc5_,_loc6_);
         var _loc8_:Matrix3D = this._object.matrix;
         _loc8_.recompose(this.objectTransform);
         this._object.matrix = _loc8_;
      }
      
      public function stopMouseLook() : void
      {
         this.mouseLook = false;
      }
      
      public function moveLeft(value:Boolean) : void
      {
         this._left = value;
      }
      
      public function updateObjectTransform() : void
      {
         if(this._object != null)
         {
            this.objectTransform = this._object.matrix.decompose();
         }
      }
      
      private function deltaTransformVector(v:Vector3D) : void
      {
         this._vin[0] = v.x;
         this._vin[1] = v.y;
         this._vin[2] = v.z;
         var _loc2_:Matrix3D = new Matrix3D();
         _loc2_.recompose(this.objectTransform);
         _loc2_.transformVectors(this._vin,this._vout);
         var _loc3_:Vector3D = this.objectTransform[0];
         v.x = this._vout[0] - _loc3_.x;
         v.y = this._vout[1] - _loc3_.y;
         v.z = this._vout[2] - _loc3_.z;
      }
      
      public function startMouseLook() : void
      {
         this.mousePoint.x = this.eventSource.mouseX;
         this.mousePoint.y = this.eventSource.mouseY;
         this.mouseLook = true;
      }
      
      public function setObjectPosXYZ(x:Number, y:Number, z:Number) : void
      {
         var _loc4_:Vector3D = null;
         if(this._object != null)
         {
            _loc4_ = this.objectTransform[0];
            _loc4_.x = x;
            _loc4_.y = y;
            _loc4_.z = z;
         }
      }
      
      public function moveDown(value:Boolean) : void
      {
         this._down = value;
      }
      
      public function setDefaultBindings() : void
      {
         this.bindKey(Keyboard.W,ACTION_FORWARD);
         this.bindKey(Keyboard.S,ACTION_BACK);
         this.bindKey(Keyboard.A,ACTION_LEFT);
         this.bindKey(Keyboard.D,ACTION_RIGHT);
         this.bindKey(Keyboard.E,ACTION_UP);
         this.bindKey(Keyboard.C,ACTION_DOWN);
         this.bindKey(Keyboard.SHIFT,ACTION_ACCELERATE);
         this.bindKey(Keyboard.UP,ACTION_FORWARD);
         this.bindKey(Keyboard.DOWN,ACTION_BACK);
         this.bindKey(Keyboard.LEFT,ACTION_LEFT);
         this.bindKey(Keyboard.RIGHT,ACTION_RIGHT);
      }
      
      public function unbindKey(keyCode:uint) : void
      {
         delete this.keyBindings[keyCode];
      }
      
      public function lookAt(point:Vector3D) : void
      {
         this.lookAtXYZ(point.x,point.y,point.z);
      }
      
      public function moveForward(value:Boolean) : void
      {
         this._forward = value;
      }
      
      public function get object() : Object3D
      {
         return this._object;
      }
      
      public function moveRight(value:Boolean) : void
      {
         this._right = value;
      }
      
      public function bindKeys(bindings:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < bindings.length)
         {
            this.bindKey(bindings[_loc2_],bindings[_loc2_ + 1]);
            _loc2_ += 2;
         }
      }
      
      public function setObjectPos(pos:Vector3D) : void
      {
         var _loc2_:Vector3D = null;
         if(this._object != null)
         {
            _loc2_ = this.objectTransform[0];
            _loc2_.x = pos.x;
            _loc2_.y = pos.y;
            _loc2_.z = pos.z;
         }
      }
      
      private function onMouseDown(e:MouseEvent) : void
      {
         this.startMouseLook();
      }
      
      public function update() : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Vector3D = null;
         var _loc6_:Number = NaN;
         var _loc7_:Vector3D = null;
         var _loc8_:Vector3D = null;
         var _loc9_:Vector3D = null;
         var _loc10_:Number = NaN;
         if(this._object == null)
         {
            return;
         }
         var _loc1_:Number = this.time;
         this.time = getTimer();
         _loc1_ = 0.001 * (this.time - _loc1_);
         if(_loc1_ > 0.1)
         {
            _loc1_ = 0.1;
         }
         var _loc2_:Boolean = false;
         if(this.mouseLook)
         {
            _loc3_ = this.eventSource.mouseX - this.mousePoint.x;
            _loc4_ = this.eventSource.mouseY - this.mousePoint.y;
            this.mousePoint.x = this.eventSource.mouseX;
            this.mousePoint.y = this.eventSource.mouseY;
            _loc5_ = this.objectTransform[1];
            _loc5_.x -= _loc4_ * Math.PI / 180 * this.mouseSensitivity;
            if(_loc5_.x > this.maxPitch)
            {
               _loc5_.x = this.maxPitch;
            }
            if(_loc5_.x < this.minPitch)
            {
               _loc5_.x = this.minPitch;
            }
            _loc5_.z -= _loc3_ * Math.PI / 180 * this.mouseSensitivity;
            _loc2_ = true;
         }
         this.displacement.x = this._right ? 1 : (this._left ? -1 : 0);
         this.displacement.y = this._forward ? 1 : (this._back ? -1 : 0);
         this.displacement.z = this._up ? 1 : (this._down ? -1 : 0);
         if(this.displacement.lengthSquared > 0)
         {
            if(this._object is Camera3D)
            {
               _loc6_ = this.displacement.z;
               this.displacement.z = this.displacement.y;
               this.displacement.y = -_loc6_;
            }
            this.deltaTransformVector(this.displacement);
            if(this._accelerate)
            {
               this.displacement.scaleBy(this.speedMultiplier * this.speed * _loc1_ / this.displacement.length);
            }
            else
            {
               this.displacement.scaleBy(this.speed * _loc1_ / this.displacement.length);
            }
            (this.objectTransform[0] as Vector3D).incrementBy(this.displacement);
            _loc2_ = true;
         }
         if(_loc2_ || this.smoothing > 0)
         {
            _loc7_ = this.objectTransform[0];
            _loc8_ = this.objectTransform[1];
            _loc9_ = this.objectTransform[2];
            if(this.smoothing > 0)
            {
               _loc10_ = 100 / this.smoothing * _loc1_;
               _loc10_ = _loc10_ > 1 ? 1 : _loc10_;
               this._object.x += (_loc7_.x - this._object.x) * _loc10_;
               this._object.y += (_loc7_.y - this._object.y) * _loc10_;
               this._object.z += (_loc7_.z - this._object.z) * _loc10_;
               this._object.rotationX += (_loc8_.x - this._object.rotationX) * _loc10_;
               this._object.rotationY += (_loc8_.y - this._object.rotationY) * _loc10_;
               this._object.rotationZ += (_loc8_.z - this._object.rotationZ) * _loc10_;
               this._object.scaleX += (_loc9_.x - this._object.scaleX) * _loc10_;
               this._object.scaleY += (_loc9_.y - this._object.scaleY) * _loc10_;
               this._object.scaleZ += (_loc9_.z - this._object.scaleZ) * _loc10_;
            }
            else
            {
               this._object.x = _loc7_.x;
               this._object.y = _loc7_.y;
               this._object.z = _loc7_.z;
               this._object.rotationX = _loc8_.x;
               this._object.rotationY = _loc8_.y;
               this._object.rotationZ = _loc8_.z;
               this._object.scaleX = _loc9_.x;
               this._object.scaleY = _loc9_.y;
               this._object.scaleZ = _loc9_.z;
            }
         }
      }
      
      private function onMouseUp(e:MouseEvent) : void
      {
         this.stopMouseLook();
      }
      
      public function moveUp(value:Boolean) : void
      {
         this._up = value;
      }
      
      public function accelerate(value:Boolean) : void
      {
         this._accelerate = value;
      }
      
      public function moveBack(value:Boolean) : void
      {
         this._back = value;
      }
      
      public function bindKey(keyCode:uint, action:String) : void
      {
         var _loc3_:Function = this.actionBindings[action];
         if(_loc3_ != null)
         {
            this.keyBindings[keyCode] = _loc3_;
         }
      }
      
      public function unbindAll() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.keyBindings)
         {
            delete this.keyBindings[_loc1_];
         }
      }
      
      public function disable() : void
      {
         this.eventSource.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKey);
         this.eventSource.removeEventListener(KeyboardEvent.KEY_UP,this.onKey);
         this.eventSource.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this.eventSource.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.stopMouseLook();
      }
      
      public function set object(value:Object3D) : void
      {
         this._object = value;
         this.updateObjectTransform();
      }
   }
}

