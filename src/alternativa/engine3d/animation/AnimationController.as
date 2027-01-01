package alternativa.engine3d.animation
{
   import alternativa.engine3d.animation.events.NotifyEvent;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.alternativa3d;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   use namespace alternativa3d;
   
   public class AnimationController
   {
      
      private var _root:AnimationNode;
      
      private var lastTime:int = -1;
      
      private var _object3ds:Vector.<Object3D> = new Vector.<Object3D>();
      
      private var states:Object = new Object();
      
      private var _objects:Vector.<Object>;
      
      public var minFPS:Number = 0;
      
      private var objectsUsedCount:Dictionary = new Dictionary();
      
      alternativa3d var nearestNotifyers:AnimationNotify;
      
      public function AnimationController()
      {
         super();
      }
      
      alternativa3d function addObject(object:Object) : void
      {
         if(object in this.objectsUsedCount)
         {
            this.objectsUsedCount[object] += 1;
         }
         else
         {
            if(object is Object3D)
            {
               this._object3ds.push(object);
            }
            else
            {
               this._objects.push(object);
            }
            this.objectsUsedCount[object] = 1;
         }
      }
      
      public function freeze() : void
      {
         this.lastTime = -1;
      }
      
      public function update() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:AnimationState = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Object3D = null;
         if(this.lastTime < 0)
         {
            this.lastTime = getTimer();
            _loc1_ = 0;
         }
         else
         {
            _loc6_ = getTimer();
            _loc1_ = 0.001 * (_loc6_ - this.lastTime);
            this.lastTime = _loc6_;
            if(_loc1_ > 0 && 1 / _loc1_ < this.minFPS)
            {
               _loc1_ = 1 / this.minFPS;
            }
         }
         if(this._root == null)
         {
            return;
         }
         for each(_loc2_ in this.states)
         {
            _loc2_.reset();
         }
         this._root.update(_loc1_,1);
         _loc3_ = 0;
         _loc4_ = int(this._object3ds.length);
         while(_loc3_ < _loc4_)
         {
            _loc7_ = this._object3ds[_loc3_];
            _loc2_ = this.states[_loc7_.name];
            if(_loc2_ != null)
            {
               _loc2_.apply(_loc7_);
            }
            _loc3_++;
         }
         var _loc5_:AnimationNotify = this.nearestNotifyers;
         while(_loc5_ != null)
         {
            if(_loc5_.willTrigger(NotifyEvent.NOTIFY))
            {
               _loc5_.dispatchEvent(new NotifyEvent(_loc5_));
            }
            _loc5_ = _loc5_.processNext;
         }
         this.nearestNotifyers = null;
      }
      
      public function get root() : AnimationNode
      {
         return this._root;
      }
      
      alternativa3d function removeObject(object:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:* = int(this.objectsUsedCount[object]);
         _loc2_--;
         if(_loc2_ <= 0)
         {
            if(object is Object3D)
            {
               _loc3_ = this._object3ds.indexOf(object as Object3D);
               _loc5_ = this._object3ds.length - 1;
               _loc4_ = _loc3_ + 1;
               while(_loc3_ < _loc5_)
               {
                  this._object3ds[_loc3_] = this._object3ds[_loc4_];
                  _loc3_++;
                  _loc4_++;
               }
               this._object3ds.length = _loc5_;
            }
            else
            {
               _loc3_ = this._objects.indexOf(object);
               _loc5_ = this._objects.length - 1;
               _loc4_ = _loc3_ + 1;
               while(_loc3_ < _loc5_)
               {
                  this._objects[_loc3_] = this._objects[_loc4_];
                  _loc3_++;
                  _loc4_++;
               }
               this._objects.length = _loc5_;
            }
            delete this.objectsUsedCount[object];
         }
         else
         {
            this.objectsUsedCount[object] = _loc2_;
         }
      }
      
      alternativa3d function getState(name:String) : AnimationState
      {
         var _loc2_:AnimationState = this.states[name];
         if(_loc2_ == null)
         {
            _loc2_ = new AnimationState();
            this.states[name] = _loc2_;
         }
         return _loc2_;
      }
      
      public function set root(value:AnimationNode) : void
      {
         if(this._root != value)
         {
            if(this._root != null)
            {
               this._root.setController(null);
               this._root._isActive = false;
            }
            if(value != null)
            {
               value.setController(this);
               value._isActive = true;
            }
            this._root = value;
         }
      }
   }
}

