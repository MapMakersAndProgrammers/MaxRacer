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
      
      private var §_-Bc§:AnimationNode;
      
      private var §_-EO§:int = -1;
      
      private var §_-8z§:Vector.<Object3D> = new Vector.<Object3D>();
      
      private var §_-Do§:Object = new Object();
      
      private var §if §:Vector.<Object>;
      
      public var §_-2w§:Number = 0;
      
      private var §_-6c§:Dictionary = new Dictionary();
      
      alternativa3d var nearestNotifyers:AnimationNotify;
      
      public function AnimationController()
      {
         super();
      }
      
      alternativa3d function addObject(param1:Object) : void
      {
         if(param1 in this.§_-6c§)
         {
            ++this.§_-6c§[param1];
         }
         else
         {
            if(param1 is Object3D)
            {
               this.§_-8z§.push(param1);
            }
            else
            {
               this.§if §.push(param1);
            }
            this.§_-6c§[param1] = 1;
         }
      }
      
      public function §_-95§() : void
      {
         this.§_-EO§ = -1;
      }
      
      public function update() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:AnimationState = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Object3D = null;
         if(this.§_-EO§ < 0)
         {
            this.§_-EO§ = getTimer();
            _loc1_ = 0;
         }
         else
         {
            _loc6_ = getTimer();
            _loc1_ = 0.001 * (_loc6_ - this.§_-EO§);
            this.§_-EO§ = _loc6_;
            if(_loc1_ > 0 && 1 / _loc1_ < this.§_-2w§)
            {
               _loc1_ = 1 / this.§_-2w§;
            }
         }
         if(this.§_-Bc§ == null)
         {
            return;
         }
         for each(_loc2_ in this.§_-Do§)
         {
            _loc2_.reset();
         }
         this.§_-Bc§.update(_loc1_,1);
         _loc3_ = 0;
         _loc4_ = int(this.§_-8z§.length);
         while(_loc3_ < _loc4_)
         {
            _loc7_ = this.§_-8z§[_loc3_];
            _loc2_ = this.§_-Do§[_loc7_.name];
            if(_loc2_ != null)
            {
               _loc2_.§_-NQ§(_loc7_);
            }
            _loc3_++;
         }
         var _loc5_:AnimationNotify = this.nearestNotifyers;
         while(_loc5_ != null)
         {
            if(_loc5_.willTrigger(NotifyEvent.§_-7P§))
            {
               _loc5_.dispatchEvent(new NotifyEvent(_loc5_));
            }
            _loc5_ = _loc5_.§_-2G§;
         }
         this.nearestNotifyers = null;
      }
      
      public function get root() : AnimationNode
      {
         return this.§_-Bc§;
      }
      
      alternativa3d function §_-h§(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:* = int(this.§_-6c§[param1]);
         _loc2_--;
         if(_loc2_ <= 0)
         {
            if(param1 is Object3D)
            {
               _loc3_ = this.§_-8z§.indexOf(param1);
               _loc5_ = this.§_-8z§.length - 1;
               _loc4_ = _loc3_ + 1;
               while(_loc3_ < _loc5_)
               {
                  this.§_-8z§[_loc3_] = this.§_-8z§[_loc4_];
                  _loc3_++;
                  _loc4_++;
               }
               this.§_-8z§.length = _loc5_;
            }
            else
            {
               _loc3_ = this.§if §.indexOf(param1);
               _loc5_ = this.§if §.length - 1;
               _loc4_ = _loc3_ + 1;
               while(_loc3_ < _loc5_)
               {
                  this.§if §[_loc3_] = this.§if §[_loc4_];
                  _loc3_++;
                  _loc4_++;
               }
               this.§if §.length = _loc5_;
            }
            delete this.§_-6c§[param1];
         }
         else
         {
            this.§_-6c§[param1] = _loc2_;
         }
      }
      
      alternativa3d function getState(param1:String) : AnimationState
      {
         var _loc2_:AnimationState = this.§_-Do§[param1];
         if(_loc2_ == null)
         {
            _loc2_ = new AnimationState();
            this.§_-Do§[param1] = _loc2_;
         }
         return _loc2_;
      }
      
      public function set root(param1:AnimationNode) : void
      {
         if(this.§_-Bc§ != param1)
         {
            if(this.§_-Bc§ != null)
            {
               this.§_-Bc§.setController(null);
               this.§_-Bc§.§_-29§ = false;
            }
            if(param1 != null)
            {
               param1.setController(this);
               param1.§_-29§ = true;
            }
            this.§_-Bc§ = param1;
         }
      }
   }
}

