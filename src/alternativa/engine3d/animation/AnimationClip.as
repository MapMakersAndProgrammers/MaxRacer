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
      
      private var _notifiersList:AnimationNotify;
      
      alternativa3d var _objects:Array;
      
      public var animated:Boolean = true;
      
      public var loop:Boolean = true;
      
      public var length:Number = 0;
      
      private var _tracks:Vector.<Track> = new Vector.<Track>();
      
      private var _time:Number = 0;
      
      private var _numTracks:int = 0;
      
      public function AnimationClip(name:String = null)
      {
         super();
         this.name = name;
      }
      
      private function addObject(object:Object) : void
      {
         if(this._objects == null)
         {
            this._objects = [object];
         }
         else
         {
            this._objects.push(object);
         }
         if(controller != null)
         {
            controller.addObject(object);
         }
      }
      
      alternativa3d function collectNotifiers(start:Number, end:Number) : void
      {
         var _loc3_:AnimationNotify = this._notifiersList;
         while(_loc3_ != null)
         {
            if(_loc3_._time > start)
            {
               if(_loc3_._time > end)
               {
                  return;
               }
               _loc3_.processNext = controller.nearestNotifyers;
               controller.nearestNotifyers = _loc3_;
            }
            _loc3_ = _loc3_.next;
         }
      }
      
      public function attach(object:Object, includeDescendants:Boolean = false) : void
      {
         this.updateObjects(this._objects,controller,null,controller);
         this._objects = null;
         this.addObject(object);
         if(includeDescendants)
         {
            this.addChildren(object);
         }
      }
      
      private function addChildren(object:Object) : void
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = this.getNumChildren(object);
         while(_loc2_ < _loc3_)
         {
            _loc4_ = this.getChildAt(object,_loc2_);
            this.addObject(_loc4_);
            this.addChildren(_loc4_);
            _loc2_++;
         }
      }
      
      override alternativa3d function update(interval:Number, weight:Number) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Track = null;
         var _loc6_:AnimationState = null;
         var _loc3_:Number = this._time;
         if(this.animated)
         {
            this._time += interval * speed;
            if(this.loop)
            {
               if(this._time < 0)
               {
                  this._time = 0;
               }
               else if(this._time >= this.length)
               {
                  this.collectNotifiers(_loc3_,this.length);
                  this._time = this.length <= 0 ? 0 : this._time % this.length;
                  this.collectNotifiers(0,this._time);
               }
               else
               {
                  this.collectNotifiers(_loc3_,this._time);
               }
            }
            else
            {
               if(this._time < 0)
               {
                  this._time = 0;
               }
               else if(this._time >= this.length)
               {
                  this._time = this.length;
               }
               this.collectNotifiers(_loc3_,this._time);
            }
         }
         if(weight > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < this._numTracks)
            {
               _loc5_ = this._tracks[_loc4_];
               if(_loc5_.object != null)
               {
                  _loc6_ = controller.getState(_loc5_.object);
                  if(_loc6_ != null)
                  {
                     _loc5_.blend(this._time,weight,_loc6_);
                  }
               }
               _loc4_++;
            }
         }
      }
      
      public function addNotify(time:Number, name:String = null) : AnimationNotify
      {
         var _loc4_:AnimationNotify = null;
         time = time <= 0 ? 0 : (time >= this.length ? this.length : time);
         var _loc3_:AnimationNotify = new AnimationNotify(name);
         _loc3_._time = time;
         if(this._notifiersList == null)
         {
            this._notifiersList = _loc3_;
            return _loc3_;
         }
         if(this._notifiersList._time > time)
         {
            _loc3_.next = this._notifiersList;
            this._notifiersList = _loc3_;
            return _loc3_;
         }
         _loc4_ = this._notifiersList;
         while(_loc4_.next != null && _loc4_.next._time <= time)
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
         return this._time;
      }
      
      public function updateLength() : void
      {
         var _loc2_:Track = null;
         var _loc3_:Number = NaN;
         var _loc1_:int = 0;
         while(_loc1_ < this._numTracks)
         {
            _loc2_ = this._tracks[_loc1_];
            _loc3_ = _loc2_.length;
            if(_loc3_ > this.length)
            {
               this.length = _loc3_;
            }
            _loc1_++;
         }
      }
      
      private function updateObjects(oldObjects:Array, oldController:AnimationController, newObjects:Array, newController:AnimationController) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(oldController != null && oldObjects != null)
         {
            _loc5_ = 0;
            _loc6_ = int(this._objects.length);
            while(_loc5_ < _loc6_)
            {
               oldController.removeObject(oldObjects[_loc5_]);
               _loc5_++;
            }
         }
         if(newController != null && newObjects != null)
         {
            _loc5_ = 0;
            _loc6_ = int(newObjects.length);
            while(_loc5_ < _loc6_)
            {
               newController.addObject(newObjects[_loc5_]);
               _loc5_++;
            }
         }
      }
      
      public function get objects() : Array
      {
         return this._objects == null ? null : [].concat(this._objects);
      }
      
      public function set normalizedTime(value:Number) : void
      {
         this._time = value * this.length;
      }
      
      public function slice(start:Number, end:Number = 1.7976931348623157e+308) : AnimationClip
      {
         var _loc3_:AnimationClip = new AnimationClip(this.name);
         _loc3_._objects = this._objects == null ? null : [].concat(this._objects);
         var _loc4_:int = 0;
         while(_loc4_ < this._numTracks)
         {
            _loc3_.addTrack(this._tracks[_loc4_].slice(start,end));
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function set time(value:Number) : void
      {
         this._time = value;
      }
      
      public function get notifiers() : Vector.<AnimationNotify>
      {
         var _loc1_:Vector.<AnimationNotify> = new Vector.<AnimationNotify>();
         var _loc2_:int = 0;
         var _loc3_:AnimationNotify = this._notifiersList;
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
         _loc1_._objects = this._objects == null ? null : [].concat(this._objects);
         var _loc2_:int = 0;
         while(_loc2_ < this._numTracks)
         {
            _loc1_.addTrack(this._tracks[_loc2_]);
            _loc2_++;
         }
         _loc1_.length = this.length;
         return _loc1_;
      }
      
      override alternativa3d function setController(value:AnimationController) : void
      {
         this.updateObjects(this._objects,controller,this._objects,value);
         this.controller = value;
      }
      
      public function set objects(value:Array) : void
      {
         this.updateObjects(this._objects,controller,value,controller);
         this._objects = value == null ? null : [].concat(value);
      }
      
      public function get normalizedTime() : Number
      {
         return this.length == 0 ? 0 : this._time / this.length;
      }
      
      public function removeNotify(notify:AnimationNotify) : AnimationNotify
      {
         var _loc2_:AnimationNotify = null;
         if(this._notifiersList != null)
         {
            if(this._notifiersList == notify)
            {
               this._notifiersList = this._notifiersList.next;
               return notify;
            }
            _loc2_ = this._notifiersList;
            while(_loc2_.next != null && _loc2_.next != notify)
            {
               _loc2_ = _loc2_.next;
            }
            if(_loc2_.next == notify)
            {
               _loc2_.next = notify.next;
               return notify;
            }
         }
         throw new Error("Notify not found");
      }
      
      public function removeTrack(track:Track) : Track
      {
         var _loc5_:Track = null;
         var _loc2_:int = this._tracks.indexOf(track);
         if(_loc2_ < 0)
         {
            throw new ArgumentError("Track not found");
         }
         --this._numTracks;
         var _loc3_:int = _loc2_ + 1;
         while(_loc2_ < this._numTracks)
         {
            this._tracks[_loc2_] = this._tracks[_loc3_];
            _loc2_++;
            _loc3_++;
         }
         this._tracks.length = this._numTracks;
         this.length = 0;
         var _loc4_:int = 0;
         while(_loc4_ < this._numTracks)
         {
            _loc5_ = this._tracks[_loc4_];
            if(_loc5_.length > this.length)
            {
               this.length = _loc5_.length;
            }
            _loc4_++;
         }
         return track;
      }
      
      public function addTrack(track:Track) : Track
      {
         if(track == null)
         {
            throw new Error("Track can not be null");
         }
         this._tracks[this._numTracks++] = track;
         if(track.length > this.length)
         {
            this.length = track.length;
         }
         return track;
      }
      
      public function get numTracks() : int
      {
         return this._numTracks;
      }
      
      private function getNumChildren(object:Object) : int
      {
         if(object is Joint)
         {
            return Joint(object).numJoints;
         }
         if(object is Object3DContainer)
         {
            return Object3DContainer(object).numChildren;
         }
         if(object is Skin)
         {
            return Skin(object).numJoints;
         }
         return 0;
      }
      
      public function getTrackAt(index:int) : Track
      {
         return this._tracks[index];
      }
      
      private function getChildAt(object:Object, index:int) : Object
      {
         if(object is Joint)
         {
            return Joint(object).getJointAt(index);
         }
         if(object is Object3DContainer)
         {
            return Object3DContainer(object).getChildAt(index);
         }
         if(object is Skin)
         {
            return Skin(object).getJointAt(index);
         }
         return null;
      }
      
      public function addNotifyAtEnd(offsetFromEnd:Number = 0, name:String = null) : AnimationNotify
      {
         return this.addNotify(this.length - offsetFromEnd,name);
      }
   }
}

