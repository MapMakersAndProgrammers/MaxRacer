package alternativa.engine3d.animation
{
   import alternativa.engine3d.objects.Skin;
   import alternativa.engine3d.objects.Joint;
   import alternativa.engine3d.animation.keys.Track;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class AnimationClip extends AnimationNode
   {
      
      public var name:String;
      
      private var §_-IC§:AnimationNotify;
      
      alternativa3d var §if §:Array;
      
      public var §_-6a§:Boolean = true;
      
      public var §_-Lo§:Boolean = true;
      
      public var length:Number = 0;
      
      private var §_-1h§:Vector.<Track> = new Vector.<Track>();
      
      private var §_-MD§:Number = 0;
      
      private var §_-OT§:int = 0;
      
      public function AnimationClip(param1:String = null)
      {
         super();
         this.name = param1;
      }
      
      private function addObject(param1:Object) : void
      {
         if(this.§if § == null)
         {
            this.§if § = [param1];
         }
         else
         {
            this.§if §.push(param1);
         }
         if(controller != null)
         {
            controller.addObject(param1);
         }
      }
      
      alternativa3d function §_-LQ§(param1:Number, param2:Number) : void
      {
         var _loc3_:AnimationNotify = this.§_-IC§;
         while(_loc3_ != null)
         {
            if(_loc3_.§_-MD§ > param1)
            {
               if(_loc3_.§_-MD§ > param2)
               {
                  return;
               }
               _loc3_.§_-2G§ = controller.nearestNotifyers;
               controller.nearestNotifyers = _loc3_;
            }
            _loc3_ = _loc3_.next;
         }
      }
      
      public function §_-3O§(param1:Object, param2:Boolean = false) : void
      {
         this.§_-LL§(this.§if §,controller,null,controller);
         this.§if § = null;
         this.addObject(param1);
         if(param2)
         {
            this.§_-Fj§(param1);
         }
      }
      
      private function §_-Fj§(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = this.§_-3t§(param1);
         while(_loc2_ < _loc3_)
         {
            _loc4_ = this.§_-1V§(param1,_loc2_);
            this.addObject(_loc4_);
            this.§_-Fj§(_loc4_);
            _loc2_++;
         }
      }
      
      override alternativa3d function update(param1:Number, param2:Number) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Track = null;
         var _loc6_:AnimationState = null;
         var _loc3_:Number = this.§_-MD§;
         if(this.§_-6a§)
         {
            this.§_-MD§ += param1 * §_-9I§;
            if(this.§_-Lo§)
            {
               if(this.§_-MD§ < 0)
               {
                  this.§_-MD§ = 0;
               }
               else if(this.§_-MD§ >= this.length)
               {
                  this.§_-LQ§(_loc3_,this.length);
                  this.§_-MD§ = this.length <= 0 ? 0 : this.§_-MD§ % this.length;
                  this.§_-LQ§(0,this.§_-MD§);
               }
               else
               {
                  this.§_-LQ§(_loc3_,this.§_-MD§);
               }
            }
            else
            {
               if(this.§_-MD§ < 0)
               {
                  this.§_-MD§ = 0;
               }
               else if(this.§_-MD§ >= this.length)
               {
                  this.§_-MD§ = this.length;
               }
               this.§_-LQ§(_loc3_,this.§_-MD§);
            }
         }
         if(param2 > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < this.§_-OT§)
            {
               _loc5_ = this.§_-1h§[_loc4_];
               if(_loc5_.object != null)
               {
                  _loc6_ = controller.getState(_loc5_.object);
                  if(_loc6_ != null)
                  {
                     _loc5_.blend(this.§_-MD§,param2,_loc6_);
                  }
               }
               _loc4_++;
            }
         }
      }
      
      public function §_-1G§(param1:Number, param2:String = null) : AnimationNotify
      {
         var _loc4_:AnimationNotify = null;
         param1 = param1 <= 0 ? 0 : (param1 >= this.length ? this.length : param1);
         var _loc3_:AnimationNotify = new AnimationNotify(param2);
         _loc3_.§_-MD§ = param1;
         if(this.§_-IC§ == null)
         {
            this.§_-IC§ = _loc3_;
            return _loc3_;
         }
         if(this.§_-IC§.§_-MD§ > param1)
         {
            _loc3_.next = this.§_-IC§;
            this.§_-IC§ = _loc3_;
            return _loc3_;
         }
         _loc4_ = this.§_-IC§;
         while(_loc4_.next != null && _loc4_.next.§_-MD§ <= param1)
         {
            _loc4_ = _loc4_.next;
         }
         if(_loc4_.next == null)
         {
            _loc4_.next = _loc3_;
         }
         else
         {
            _loc3_.next = _loc4_.next;
            _loc4_.next = _loc3_;
         }
         return _loc3_;
      }
      
      public function get time() : Number
      {
         return this.§_-MD§;
      }
      
      public function §package§() : void
      {
         var _loc2_:Track = null;
         var _loc3_:Number = NaN;
         var _loc1_:int = 0;
         while(_loc1_ < this.§_-OT§)
         {
            _loc2_ = this.§_-1h§[_loc1_];
            _loc3_ = _loc2_.length;
            if(_loc3_ > this.length)
            {
               this.length = _loc3_;
            }
            _loc1_++;
         }
      }
      
      private function §_-LL§(param1:Array, param2:AnimationController, param3:Array, param4:AnimationController) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(param2 != null && param1 != null)
         {
            _loc5_ = 0;
            _loc6_ = int(this.§if §.length);
            while(_loc5_ < _loc6_)
            {
               param2.§_-h§(param1[_loc5_]);
               _loc5_++;
            }
         }
         if(param4 != null && param3 != null)
         {
            _loc5_ = 0;
            _loc6_ = int(param3.length);
            while(_loc5_ < _loc6_)
            {
               param4.addObject(param3[_loc5_]);
               _loc5_++;
            }
         }
      }
      
      public function get §_-7u§() : Array
      {
         return this.§if § == null ? null : [].concat(this.§if §);
      }
      
      public function set §_-32§(param1:Number) : void
      {
         this.§_-MD§ = param1 * this.length;
      }
      
      public function slice(param1:Number, param2:Number = 1.7976931348623157e+308) : AnimationClip
      {
         var _loc3_:AnimationClip = new AnimationClip(this.name);
         _loc3_.§if § = this.§if § == null ? null : [].concat(this.§if §);
         var _loc4_:int = 0;
         while(_loc4_ < this.§_-OT§)
         {
            _loc3_.§_-3s§(this.§_-1h§[_loc4_].slice(param1,param2));
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function set time(param1:Number) : void
      {
         this.§_-MD§ = param1;
      }
      
      public function get §_-7e§() : Vector.<AnimationNotify>
      {
         var _loc1_:Vector.<AnimationNotify> = new Vector.<AnimationNotify>();
         var _loc2_:int = 0;
         var _loc3_:AnimationNotify = this.§_-IC§;
         while(_loc3_ != null)
         {
            _loc1_[_loc2_] = _loc3_;
            _loc2_++;
            _loc3_ = _loc3_.next;
         }
         return _loc1_;
      }
      
      public function clone() : AnimationClip
      {
         var _loc1_:AnimationClip = new AnimationClip(this.name);
         _loc1_.§if § = this.§if § == null ? null : [].concat(this.§if §);
         var _loc2_:int = 0;
         while(_loc2_ < this.§_-OT§)
         {
            _loc1_.§_-3s§(this.§_-1h§[_loc2_]);
            _loc2_++;
         }
         _loc1_.length = this.length;
         return _loc1_;
      }
      
      override alternativa3d function setController(param1:AnimationController) : void
      {
         this.§_-LL§(this.§if §,controller,this.§if §,param1);
         this.controller = param1;
      }
      
      public function set §_-7u§(param1:Array) : void
      {
         this.§_-LL§(this.§if §,controller,param1,controller);
         this.§if § = param1 == null ? null : [].concat(param1);
      }
      
      public function get §_-32§() : Number
      {
         return this.length == 0 ? 0 : this.§_-MD§ / this.length;
      }
      
      public function §_-4P§(param1:AnimationNotify) : AnimationNotify
      {
         var _loc2_:AnimationNotify = null;
         if(this.§_-IC§ != null)
         {
            if(this.§_-IC§ == param1)
            {
               this.§_-IC§ = this.§_-IC§.next;
               return param1;
            }
            _loc2_ = this.§_-IC§;
            while(_loc2_.next != null && _loc2_.next != param1)
            {
               _loc2_ = _loc2_.next;
            }
            if(_loc2_.next == param1)
            {
               _loc2_.next = param1.next;
               return param1;
            }
         }
         throw new Error("Notify not found");
      }
      
      public function §_-IE§(param1:Track) : Track
      {
         var _loc5_:Track = null;
         var _loc2_:int = this.§_-1h§.indexOf(param1);
         if(_loc2_ < 0)
         {
            throw new ArgumentError("Track not found");
         }
         --this.§_-OT§;
         var _loc3_:int = _loc2_ + 1;
         while(_loc2_ < this.§_-OT§)
         {
            this.§_-1h§[_loc2_] = this.§_-1h§[_loc3_];
            _loc2_++;
            _loc3_++;
         }
         this.§_-1h§.length = this.§_-OT§;
         this.length = 0;
         var _loc4_:int = 0;
         while(_loc4_ < this.§_-OT§)
         {
            _loc5_ = this.§_-1h§[_loc4_];
            if(_loc5_.length > this.length)
            {
               this.length = _loc5_.length;
            }
            _loc4_++;
         }
         return param1;
      }
      
      public function §_-3s§(param1:Track) : Track
      {
         if(param1 == null)
         {
            throw new Error("Track can not be null");
         }
         this.§_-1h§[this.§_-OT§++] = param1;
         if(param1.length > this.length)
         {
            this.length = param1.length;
         }
         return param1;
      }
      
      public function get §_-No§() : int
      {
         return this.§_-OT§;
      }
      
      private function §_-3t§(param1:Object) : int
      {
         if(param1 is Joint)
         {
            return Joint(param1).§_-Mv§;
         }
         if(param1 is Object3DContainer)
         {
            return Object3DContainer(param1).numChildren;
         }
         if(param1 is Skin)
         {
            return Skin(param1).§_-Mv§;
         }
         return 0;
      }
      
      public function §_-8-§(param1:int) : Track
      {
         return this.§_-1h§[param1];
      }
      
      private function §_-1V§(param1:Object, param2:int) : Object
      {
         if(param1 is Joint)
         {
            return Joint(param1).§_-6x§(param2);
         }
         if(param1 is Object3DContainer)
         {
            return Object3DContainer(param1).§_-1V§(param2);
         }
         if(param1 is Skin)
         {
            return Skin(param1).§_-6x§(param2);
         }
         return null;
      }
      
      public function §_-0z§(param1:Number = 0, param2:String = null) : AnimationNotify
      {
         return this.§_-1G§(this.length - param1,param2);
      }
   }
}

