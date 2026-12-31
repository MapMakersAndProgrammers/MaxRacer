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
      
      private var §_-F-§:Boolean;
      
      private var §_-OK§:Boolean;
      
      protected var §_-EV§:Object = {};
      
      public var §_-D3§:Number = -1e+22;
      
      private var §_-H5§:Vector.<Number> = new Vector.<Number>(3);
      
      private var §_-16§:Vector3D = new Vector3D();
      
      private var get:Boolean;
      
      public var §_-Mu§:Number;
      
      public var §_-8t§:Number = 1e+22;
      
      private var §_-BI§:Boolean;
      
      public var §_-9I§:Number;
      
      private var §_-Dk§:Boolean;
      
      private var time:int;
      
      private var §_-Gd§:InteractiveObject;
      
      private var §_-P5§:Vector.<Number> = new Vector.<Number>(3);
      
      private var §_-4z§:Object3D;
      
      private var §_-c§:Boolean;
      
      private var §_-HR§:Boolean;
      
      public var §var§:Number;
      
      private var §_-Gm§:Point = new Point();
      
      private var §_-NP§:Vector.<Vector3D>;
      
      private var §_-9C§:Object = {};
      
      public var smoothing:Number = 0;
      
      private var §_-Gp§:Boolean;
      
      public function SimpleObjectController(param1:InteractiveObject, param2:Object3D, param3:Number, param4:Number = 3, param5:Number = 1)
      {
         super();
         this.§_-Gd§ = param1;
         this.object = param2;
         this.§_-9I§ = param3;
         this.§var§ = param4;
         this.§_-Mu§ = param5;
         this.§_-9C§[ACTION_FORWARD] = this.§_-HY§;
         this.§_-9C§[ACTION_BACK] = this.§_-By§;
         this.§_-9C§[ACTION_LEFT] = this.§_-AF§;
         this.§_-9C§[ACTION_RIGHT] = this.§_-9W§;
         this.§_-9C§[ACTION_UP] = this.§_-Me§;
         this.§_-9C§[ACTION_DOWN] = this.include;
         this.§_-9C§[ACTION_ACCELERATE] = this.§_-NX§;
         this.§_-7N§();
         this.§_-As§();
      }
      
      private function §_-LE§(param1:KeyboardEvent) : void
      {
         var _loc2_:Function = this.§_-EV§[param1.keyCode];
         if(_loc2_ != null)
         {
            _loc2_.call(this,param1.type == KeyboardEvent.KEY_DOWN);
         }
      }
      
      public function §_-As§() : void
      {
         this.§_-Gd§.addEventListener(KeyboardEvent.KEY_DOWN,this.§_-LE§);
         this.§_-Gd§.addEventListener(KeyboardEvent.KEY_UP,this.§_-LE§);
         this.§_-Gd§.addEventListener(MouseEvent.MOUSE_DOWN,this.§_-P-§);
         this.§_-Gd§.addEventListener(MouseEvent.MOUSE_UP,this.§_-Jj§);
      }
      
      public function §switch§(param1:Number, param2:Number, param3:Number) : void
      {
         if(this.§_-4z§ == null)
         {
            return;
         }
         var _loc4_:Vector3D = this.§_-NP§[0];
         var _loc5_:Number = param1 - _loc4_.x;
         var _loc6_:Number = param2 - _loc4_.y;
         var _loc7_:Number = param3 - _loc4_.z;
         _loc4_ = this.§_-NP§[1];
         _loc4_.x = Math.atan2(_loc7_,Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_));
         if(this.§_-4z§ is Camera3D)
         {
            _loc4_.x -= 0.5 * Math.PI;
         }
         _loc4_.y = 0;
         _loc4_.z = -Math.atan2(_loc5_,_loc6_);
         var _loc8_:Matrix3D = this.§_-4z§.matrix;
         _loc8_.recompose(this.§_-NP§);
         this.§_-4z§.matrix = _loc8_;
      }
      
      public function §_-9b§() : void
      {
         this.§_-c§ = false;
      }
      
      public function §_-AF§(param1:Boolean) : void
      {
         this.§_-HR§ = param1;
      }
      
      public function §_-7a§() : void
      {
         if(this.§_-4z§ != null)
         {
            this.§_-NP§ = this.§_-4z§.matrix.decompose();
         }
      }
      
      private function deltaTransformVector(param1:Vector3D) : void
      {
         this.§_-P5§[0] = param1.x;
         this.§_-P5§[1] = param1.y;
         this.§_-P5§[2] = param1.z;
         var _loc2_:Matrix3D = new Matrix3D();
         _loc2_.recompose(this.§_-NP§);
         _loc2_.transformVectors(this.§_-P5§,this.§_-H5§);
         var _loc3_:Vector3D = this.§_-NP§[0];
         param1.x = this.§_-H5§[0] - _loc3_.x;
         param1.y = this.§_-H5§[1] - _loc3_.y;
         param1.z = this.§_-H5§[2] - _loc3_.z;
      }
      
      public function §_-Dl§() : void
      {
         this.§_-Gm§.x = this.§_-Gd§.mouseX;
         this.§_-Gm§.y = this.§_-Gd§.mouseY;
         this.§_-c§ = true;
      }
      
      public function §_-GA§(param1:Number, param2:Number, param3:Number) : void
      {
         var _loc4_:Vector3D = null;
         if(this.§_-4z§ != null)
         {
            _loc4_ = this.§_-NP§[0];
            _loc4_.x = param1;
            _loc4_.y = param2;
            _loc4_.z = param3;
         }
      }
      
      public function include(param1:Boolean) : void
      {
         this.§_-F-§ = param1;
      }
      
      public function §_-7N§() : void
      {
         this.§_-E7§(87,ACTION_FORWARD);
         this.§_-E7§(83,ACTION_BACK);
         this.§_-E7§(65,ACTION_LEFT);
         this.§_-E7§(68,ACTION_RIGHT);
         this.§_-E7§(69,ACTION_UP);
         this.§_-E7§(67,ACTION_DOWN);
         this.§_-E7§(Keyboard.SHIFT,ACTION_ACCELERATE);
         this.§_-E7§(Keyboard.UP,ACTION_FORWARD);
         this.§_-E7§(Keyboard.DOWN,ACTION_BACK);
         this.§_-E7§(Keyboard.LEFT,ACTION_LEFT);
         this.§_-E7§(Keyboard.RIGHT,ACTION_RIGHT);
      }
      
      public function §_-Ci§(param1:uint) : void
      {
         delete this.§_-EV§[param1];
      }
      
      public function §_-Nl§(param1:Vector3D) : void
      {
         this.§switch§(param1.x,param1.y,param1.z);
      }
      
      public function §_-HY§(param1:Boolean) : void
      {
         this.§_-OK§ = param1;
      }
      
      public function get object() : Object3D
      {
         return this.§_-4z§;
      }
      
      public function §_-9W§(param1:Boolean) : void
      {
         this.get = param1;
      }
      
      public function §_-Dm§(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            this.§_-E7§(param1[_loc2_],param1[_loc2_ + 1]);
            _loc2_ += 2;
         }
      }
      
      public function §_-MH§(param1:Vector3D) : void
      {
         var _loc2_:Vector3D = null;
         if(this.§_-4z§ != null)
         {
            _loc2_ = this.§_-NP§[0];
            _loc2_.x = param1.x;
            _loc2_.y = param1.y;
            _loc2_.z = param1.z;
         }
      }
      
      private function §_-P-§(param1:MouseEvent) : void
      {
         this.§_-Dl§();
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
         if(this.§_-4z§ == null)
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
         if(this.§_-c§)
         {
            _loc3_ = this.§_-Gd§.mouseX - this.§_-Gm§.x;
            _loc4_ = this.§_-Gd§.mouseY - this.§_-Gm§.y;
            this.§_-Gm§.x = this.§_-Gd§.mouseX;
            this.§_-Gm§.y = this.§_-Gd§.mouseY;
            _loc5_ = this.§_-NP§[1];
            _loc5_.x -= _loc4_ * Math.PI / 180 * this.§_-Mu§;
            if(_loc5_.x > this.§_-8t§)
            {
               _loc5_.x = this.§_-8t§;
            }
            if(_loc5_.x < this.§_-D3§)
            {
               _loc5_.x = this.§_-D3§;
            }
            _loc5_.z -= _loc3_ * Math.PI / 180 * this.§_-Mu§;
            _loc2_ = true;
         }
         this.§_-16§.x = this.get ? 1 : (this.§_-HR§ ? -1 : 0);
         this.§_-16§.y = this.§_-OK§ ? 1 : (this.§_-BI§ ? -1 : 0);
         this.§_-16§.z = this.§_-Dk§ ? 1 : (this.§_-F-§ ? -1 : 0);
         if(this.§_-16§.lengthSquared > 0)
         {
            if(this.§_-4z§ is Camera3D)
            {
               _loc6_ = this.§_-16§.z;
               this.§_-16§.z = this.§_-16§.y;
               this.§_-16§.y = -_loc6_;
            }
            this.deltaTransformVector(this.§_-16§);
            if(this.§_-Gp§)
            {
               this.§_-16§.scaleBy(this.§var§ * this.§_-9I§ * _loc1_ / this.§_-16§.length);
            }
            else
            {
               this.§_-16§.scaleBy(this.§_-9I§ * _loc1_ / this.§_-16§.length);
            }
            (this.§_-NP§[0] as Vector3D).incrementBy(this.§_-16§);
            _loc2_ = true;
         }
         if(_loc2_ || this.smoothing > 0)
         {
            _loc7_ = this.§_-NP§[0];
            _loc8_ = this.§_-NP§[1];
            _loc9_ = this.§_-NP§[2];
            if(this.smoothing > 0)
            {
               _loc10_ = 100 / this.smoothing * _loc1_;
               _loc10_ = _loc10_ > 1 ? 1 : _loc10_;
               this.§_-4z§.x += (_loc7_.x - this.§_-4z§.x) * _loc10_;
               this.§_-4z§.y += (_loc7_.y - this.§_-4z§.y) * _loc10_;
               this.§_-4z§.z += (_loc7_.z - this.§_-4z§.z) * _loc10_;
               this.§_-4z§.rotationX += (_loc8_.x - this.§_-4z§.rotationX) * _loc10_;
               this.§_-4z§.rotationY += (_loc8_.y - this.§_-4z§.rotationY) * _loc10_;
               this.§_-4z§.rotationZ += (_loc8_.z - this.§_-4z§.rotationZ) * _loc10_;
               this.§_-4z§.scaleX += (_loc9_.x - this.§_-4z§.scaleX) * _loc10_;
               this.§_-4z§.scaleY += (_loc9_.y - this.§_-4z§.scaleY) * _loc10_;
               this.§_-4z§.scaleZ += (_loc9_.z - this.§_-4z§.scaleZ) * _loc10_;
            }
            else
            {
               this.§_-4z§.x = _loc7_.x;
               this.§_-4z§.y = _loc7_.y;
               this.§_-4z§.z = _loc7_.z;
               this.§_-4z§.rotationX = _loc8_.x;
               this.§_-4z§.rotationY = _loc8_.y;
               this.§_-4z§.rotationZ = _loc8_.z;
               this.§_-4z§.scaleX = _loc9_.x;
               this.§_-4z§.scaleY = _loc9_.y;
               this.§_-4z§.scaleZ = _loc9_.z;
            }
         }
      }
      
      private function §_-Jj§(param1:MouseEvent) : void
      {
         this.§_-9b§();
      }
      
      public function §_-Me§(param1:Boolean) : void
      {
         this.§_-Dk§ = param1;
      }
      
      public function §_-NX§(param1:Boolean) : void
      {
         this.§_-Gp§ = param1;
      }
      
      public function §_-By§(param1:Boolean) : void
      {
         this.§_-BI§ = param1;
      }
      
      public function §_-E7§(param1:uint, param2:String) : void
      {
         var _loc3_:Function = this.§_-9C§[param2];
         if(_loc3_ != null)
         {
            this.§_-EV§[param1] = _loc3_;
         }
      }
      
      public function §_-49§() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.§_-EV§)
         {
            delete this.§_-EV§[_loc1_];
         }
      }
      
      public function §_-7I§() : void
      {
         this.§_-Gd§.removeEventListener(KeyboardEvent.KEY_DOWN,this.§_-LE§);
         this.§_-Gd§.removeEventListener(KeyboardEvent.KEY_UP,this.§_-LE§);
         this.§_-Gd§.removeEventListener(MouseEvent.MOUSE_DOWN,this.§_-P-§);
         this.§_-Gd§.removeEventListener(MouseEvent.MOUSE_UP,this.§_-Jj§);
         this.§_-9b§();
      }
      
      public function set object(param1:Object3D) : void
      {
         this.§_-4z§ = param1;
         this.§_-7a§();
      }
   }
}

