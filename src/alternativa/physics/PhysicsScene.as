package alternativa.physics
{
   import alternativa.math.Matrix3;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.KdTreeCollisionDetector;
   import alternativa.physics.collision.ICollisionDetector;
   import alternativa.physics.constraints.Constraint;
   
   public class PhysicsScene
   {
      
      private static var lastBodyId:int;
      
      public const MAX_CONTACTS:int = 1000;
      
      public var penResolutionSteps:int = 10;
      
      public var allowedPenetration:Number = 0.1;
      
      public var maxPenResolutionSpeed:Number = 0.5;
      
      public var collisionIterations:int = 5;
      
      public var contactIterations:int = 5;
      
      public var usePrediction:Boolean = false;
      
      public var freezeSteps:int = 10;
      
      public var linSpeedFreezeLimit:Number = 1;
      
      public var angSpeedFreezeLimit:Number = 0.01;
      
      public var _gravity:Vector3 = new Vector3(0,0,-9.8);
      
      public var _gravityMagnitude:Number = 9.8;
      
      public var collisionDetector:ICollisionDetector;
      
      public var bodies:BodyList = new BodyList();
      
      public var contacts:Contact;
      
      public var constraints:Vector.<Constraint> = new Vector.<Constraint>();
      
      public var constraintsNum:int;
      
      public var frame:int;
      
      public var time:int;
      
      private var borderContact:Contact;
      
      private var _t:Vector3 = new Vector3();
      
      private var _v:Vector3 = new Vector3();
      
      public function PhysicsScene()
      {
         super();
         this.contacts = new Contact(0);
         var _loc1_:Contact = this.contacts;
         var _loc2_:int = 1;
         while(_loc2_ < this.MAX_CONTACTS)
         {
            _loc1_.next = new Contact(_loc2_);
            _loc1_ = _loc1_.next;
            _loc2_++;
         }
         this.collisionDetector = new KdTreeCollisionDetector();
      }
      
      public function get gravity() : Vector3
      {
         return this._gravity.clone();
      }
      
      public function set gravity(param1:Vector3) : void
      {
         this._gravity.copy(param1);
         this._gravityMagnitude = this._gravity.length();
      }
      
      public function addBody(param1:Body) : void
      {
         param1.id = lastBodyId++;
         param1.world = this;
         this.bodies.append(param1);
      }
      
      public function removeBody(param1:Body) : void
      {
         if(this.bodies.remove(param1))
         {
            param1.world = null;
         }
      }
      
      public function addConstraint(param1:Constraint) : void
      {
         this.constraints[this.constraintsNum++] = param1;
         param1.world = this;
      }
      
      public function removeConstraint(param1:Constraint) : Boolean
      {
         var _loc2_:int = this.constraints.indexOf(param1);
         if(_loc2_ < 0)
         {
            return false;
         }
         this.constraints.splice(_loc2_,1);
         --this.constraintsNum;
         param1.world = null;
         return true;
      }
      
      private function applyForces(param1:Number) : void
      {
         var _loc3_:Body = null;
         var _loc2_:BodyListItem = this.bodies.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.body;
            _loc3_.beforePhysicsStep(param1);
            _loc3_.calcAccelerations();
            if(_loc3_.useGravity && _loc3_.movable && !_loc3_.frozen)
            {
               _loc3_.accel.x += this._gravity.x;
               _loc3_.accel.y += this._gravity.y;
               _loc3_.accel.z += this._gravity.z;
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      private function detectCollisions(param1:Number) : void
      {
         var _loc4_:Body = null;
         var _loc5_:Body = null;
         var _loc6_:Body = null;
         var _loc7_:int = 0;
         var _loc8_:ContactPoint = null;
         var _loc9_:Vector3 = null;
         var _loc2_:BodyListItem = this.bodies.head;
         while(_loc2_ != null)
         {
            _loc4_ = _loc2_.body;
            if(!_loc4_.frozen)
            {
               _loc4_.contactsNum = 0;
               _loc4_.saveState();
               if(this.usePrediction)
               {
                  _loc4_.integrateVelocity(param1);
                  _loc4_.integratePosition(param1);
               }
               _loc4_.calcDerivedData();
            }
            _loc2_ = _loc2_.next;
         }
         this.borderContact = this.collisionDetector.getAllContacts(this.contacts);
         var _loc3_:Contact = this.contacts;
         while(_loc3_ != this.borderContact)
         {
            _loc5_ = _loc3_.body1;
            _loc6_ = _loc3_.body2;
            _loc7_ = 0;
            while(_loc7_ < _loc3_.pcount)
            {
               _loc8_ = _loc3_.points[_loc7_];
               _loc9_ = _loc5_.state.pos;
               _loc8_.r1.x = _loc8_.pos.x - _loc9_.x;
               _loc8_.r1.y = _loc8_.pos.y - _loc9_.y;
               _loc8_.r1.z = _loc8_.pos.z - _loc9_.z;
               if(_loc6_ != null)
               {
                  _loc9_ = _loc6_.state.pos;
                  _loc8_.r2.x = _loc8_.pos.x - _loc9_.x;
                  _loc8_.r2.y = _loc8_.pos.y - _loc9_.y;
                  _loc8_.r2.z = _loc8_.pos.z - _loc9_.z;
               }
               _loc7_++;
            }
            _loc3_ = _loc3_.next;
         }
         if(this.usePrediction)
         {
            _loc2_ = this.bodies.head;
            while(_loc2_ != null)
            {
               _loc4_ = _loc2_.body;
               if(!_loc4_.frozen)
               {
                  _loc4_.restoreState();
                  _loc4_.calcDerivedData();
               }
               _loc2_ = _loc2_.next;
            }
         }
      }
      
      private function preProcessContacts(param1:Number) : void
      {
         var _loc4_:Body = null;
         var _loc5_:Body = null;
         var _loc6_:int = 0;
         var _loc7_:ContactPoint = null;
         var _loc8_:Constraint = null;
         var _loc2_:Contact = this.contacts;
         while(_loc2_ != this.borderContact)
         {
            _loc4_ = _loc2_.body1;
            _loc5_ = _loc2_.body2;
            if(_loc4_.frozen)
            {
               _loc4_.frozen = false;
               _loc4_.freezeCounter = 0;
            }
            if(_loc5_ != null && _loc5_.frozen)
            {
               _loc5_.frozen = false;
               _loc5_.freezeCounter = 0;
            }
            _loc2_.restitution = _loc4_.material.restitution;
            if(_loc5_ != null && _loc5_.material.restitution < _loc2_.restitution)
            {
               _loc2_.restitution = _loc5_.material.restitution;
            }
            _loc2_.friction = _loc4_.material.friction;
            if(_loc5_ != null && _loc5_.material.friction < _loc2_.friction)
            {
               _loc2_.friction = _loc5_.material.friction;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc2_.pcount)
            {
               _loc7_ = _loc2_.points[_loc6_];
               _loc7_.accumImpulseN = 0;
               _loc7_.velByUnitImpulseN = 0;
               if(_loc4_.movable)
               {
                  _loc7_.angularInertia1 = this._v.cross2(_loc7_.r1,_loc2_.normal).transform3(_loc4_.invInertiaWorld).cross(_loc7_.r1).dot(_loc2_.normal);
                  _loc7_.velByUnitImpulseN += _loc4_.invMass + _loc7_.angularInertia1;
               }
               if(_loc5_ != null && _loc5_.movable)
               {
                  _loc7_.angularInertia2 = this._v.cross2(_loc7_.r2,_loc2_.normal).transform3(_loc5_.invInertiaWorld).cross(_loc7_.r2).dot(_loc2_.normal);
                  _loc7_.velByUnitImpulseN += _loc5_.invMass + _loc7_.angularInertia2;
               }
               this.calcSepVelocity(_loc4_,_loc5_,_loc7_,this._v);
               _loc7_.normalVel = this._v.dot(_loc2_.normal);
               if(_loc7_.normalVel < 0)
               {
                  _loc7_.normalVel = -_loc2_.restitution * _loc7_.normalVel;
               }
               _loc7_.minSepVel = _loc7_.penetration > this.allowedPenetration ? (_loc7_.penetration - this.allowedPenetration) / (this.penResolutionSteps * param1) : 0;
               if(_loc7_.minSepVel > this.maxPenResolutionSpeed)
               {
                  _loc7_.minSepVel = this.maxPenResolutionSpeed;
               }
               _loc6_++;
            }
            _loc2_ = _loc2_.next;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.constraintsNum)
         {
            _loc8_ = this.constraints[_loc3_];
            _loc8_.preProcess(param1);
            _loc3_++;
         }
      }
      
      private function processContacts(param1:Number, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc7_:Contact = null;
         var _loc8_:Constraint = null;
         var _loc3_:int = param2 ? this.contactIterations : this.collisionIterations;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = !_loc5_;
            _loc7_ = this.contacts;
            while(_loc7_ != this.borderContact)
            {
               this.resolveContact(_loc7_,param2,_loc5_);
               _loc7_ = _loc7_.next;
            }
            _loc4_ = 0;
            while(_loc4_ < this.constraintsNum)
            {
               _loc8_ = this.constraints[_loc4_];
               _loc8_.apply(param1);
               _loc4_++;
            }
            _loc6_++;
         }
      }
      
      private function resolveContact(param1:Contact, param2:Boolean, param3:Boolean) : void
      {
         var _loc7_:* = 0;
         var _loc4_:Body = param1.body1;
         var _loc5_:Body = param1.body2;
         var _loc6_:Vector3 = param1.normal;
         if(param3)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.pcount)
            {
               this.resolveContactPoint(_loc7_,_loc4_,_loc5_,param1,_loc6_,param2);
               _loc7_++;
            }
         }
         else
         {
            _loc7_ = int(param1.pcount - 1);
            while(_loc7_ >= 0)
            {
               this.resolveContactPoint(_loc7_,_loc4_,_loc5_,param1,_loc6_,param2);
               _loc7_--;
            }
         }
      }
      
      private function resolveContactPoint(param1:int, param2:Body, param3:Body, param4:Contact, param5:Vector3, param6:Boolean) : void
      {
         var _loc18_:Vector3 = null;
         var _loc19_:Matrix3 = null;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc7_:ContactPoint = param4.points[param1];
         if(!param6)
         {
            _loc7_.satisfied = true;
         }
         var _loc8_:Number = 0;
         this.calcSepVelocity(param2,param3,_loc7_,this._v);
         var _loc9_:Vector3 = param4.normal;
         var _loc10_:Number = this._v.x * _loc9_.x + this._v.y * _loc9_.y + this._v.z * _loc9_.z;
         if(param6)
         {
            _loc25_ = _loc7_.minSepVel;
            if(_loc10_ < _loc25_)
            {
               _loc7_.satisfied = false;
            }
            else if(_loc7_.satisfied)
            {
               return;
            }
            _loc8_ = _loc25_;
         }
         else
         {
            _loc8_ = _loc7_.normalVel;
         }
         var _loc11_:Number = _loc8_ - _loc10_;
         var _loc12_:Number = _loc11_ / _loc7_.velByUnitImpulseN;
         var _loc13_:Number = _loc7_.accumImpulseN + _loc12_;
         if(_loc13_ < 0)
         {
            _loc13_ = 0;
         }
         var _loc14_:Number = _loc13_ - _loc7_.accumImpulseN;
         _loc7_.accumImpulseN = _loc13_;
         if(param2.movable)
         {
            param2.applyRelPosWorldImpulse(_loc7_.r1,param5,_loc14_);
         }
         if(param3 != null && param3.movable)
         {
            param3.applyRelPosWorldImpulse(_loc7_.r2,param5,-_loc14_);
         }
         this.calcSepVelocity(param2,param3,_loc7_,this._v);
         var _loc15_:Number = 0;
         var _loc16_:Number = this._v.x * _loc9_.x + this._v.y * _loc9_.y + this._v.z * _loc9_.z;
         this._v.x -= _loc16_ * _loc9_.x;
         this._v.y -= _loc16_ * _loc9_.y;
         this._v.z -= _loc16_ * _loc9_.z;
         var _loc17_:Number = this._v.length();
         if(_loc17_ < 0.001)
         {
            return;
         }
         this._t.x = -this._v.x;
         this._t.y = -this._v.y;
         this._t.z = -this._v.z;
         this._t.normalize();
         if(param2.movable)
         {
            _loc18_ = _loc7_.r1;
            _loc19_ = param2.invInertiaWorld;
            this._v.x = _loc18_.y * this._t.z - _loc18_.z * this._t.y;
            this._v.y = _loc18_.z * this._t.x - _loc18_.x * this._t.z;
            this._v.z = _loc18_.x * this._t.y - _loc18_.y * this._t.x;
            _loc20_ = _loc19_.a * this._v.x + _loc19_.b * this._v.y + _loc19_.c * this._v.z;
            _loc21_ = _loc19_.e * this._v.x + _loc19_.f * this._v.y + _loc19_.g * this._v.z;
            _loc22_ = _loc19_.i * this._v.x + _loc19_.j * this._v.y + _loc19_.k * this._v.z;
            this._v.x = _loc21_ * _loc18_.z - _loc22_ * _loc18_.y;
            this._v.y = _loc22_ * _loc18_.x - _loc20_ * _loc18_.z;
            this._v.z = _loc20_ * _loc18_.y - _loc21_ * _loc18_.x;
            _loc15_ += param2.invMass + this._v.x * this._t.x + this._v.y * this._t.y + this._v.z * this._t.z;
         }
         if(param3 != null && param3.movable)
         {
            _loc18_ = _loc7_.r2;
            _loc19_ = param3.invInertiaWorld;
            this._v.x = _loc18_.y * this._t.z - _loc18_.z * this._t.y;
            this._v.y = _loc18_.z * this._t.x - _loc18_.x * this._t.z;
            this._v.z = _loc18_.x * this._t.y - _loc18_.y * this._t.x;
            _loc20_ = _loc19_.a * this._v.x + _loc19_.b * this._v.y + _loc19_.c * this._v.z;
            _loc21_ = _loc19_.e * this._v.x + _loc19_.f * this._v.y + _loc19_.g * this._v.z;
            _loc22_ = _loc19_.i * this._v.x + _loc19_.j * this._v.y + _loc19_.k * this._v.z;
            this._v.x = _loc21_ * _loc18_.z - _loc22_ * _loc18_.y;
            this._v.y = _loc22_ * _loc18_.x - _loc20_ * _loc18_.z;
            this._v.z = _loc20_ * _loc18_.y - _loc21_ * _loc18_.x;
            _loc15_ += param3.invMass + this._v.x * this._t.x + this._v.y * this._t.y + this._v.z * this._t.z;
         }
         var _loc23_:Number = _loc17_ / _loc15_;
         var _loc24_:Number = param4.friction * _loc7_.accumImpulseN;
         if(_loc24_ < 0)
         {
            if(_loc23_ < _loc24_)
            {
               _loc23_ = _loc24_;
            }
         }
         else if(_loc23_ > _loc24_)
         {
            _loc23_ = _loc24_;
         }
         if(param2.movable)
         {
            param2.applyRelPosWorldImpulse(_loc7_.r1,this._t,_loc23_);
         }
         if(param3 != null && param3.movable)
         {
            param3.applyRelPosWorldImpulse(_loc7_.r2,this._t,-_loc23_);
         }
      }
      
      private function calcSepVelocity(param1:Body, param2:Body, param3:ContactPoint, param4:Vector3) : void
      {
         var _loc5_:Vector3 = param1.state.rotation;
         var _loc6_:Vector3 = param3.r1;
         var _loc7_:Number = _loc5_.y * _loc6_.z - _loc5_.z * _loc6_.y;
         var _loc8_:Number = _loc5_.z * _loc6_.x - _loc5_.x * _loc6_.z;
         var _loc9_:Number = _loc5_.x * _loc6_.y - _loc5_.y * _loc6_.x;
         _loc6_ = param1.state.velocity;
         param4.x = _loc6_.x + _loc7_;
         param4.y = _loc6_.y + _loc8_;
         param4.z = _loc6_.z + _loc9_;
         if(param2 != null)
         {
            _loc5_ = param2.state.rotation;
            _loc6_ = param3.r2;
            _loc7_ = _loc5_.y * _loc6_.z - _loc5_.z * _loc6_.y;
            _loc8_ = _loc5_.z * _loc6_.x - _loc5_.x * _loc6_.z;
            _loc9_ = _loc5_.x * _loc6_.y - _loc5_.y * _loc6_.x;
            _loc6_ = param2.state.velocity;
            param4.x -= _loc6_.x + _loc7_;
            param4.y -= _loc6_.y + _loc8_;
            param4.z -= _loc6_.z + _loc9_;
         }
      }
      
      private function intergateVelocities(param1:Number) : void
      {
         var _loc2_:BodyListItem = this.bodies.head;
         while(_loc2_ != null)
         {
            _loc2_.body.integrateVelocity(param1);
            _loc2_ = _loc2_.next;
         }
      }
      
      private function integratePositions(param1:Number) : void
      {
         var _loc3_:Body = null;
         var _loc2_:BodyListItem = this.bodies.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.body;
            if(_loc3_.movable && !_loc3_.frozen)
            {
               _loc3_.integratePosition(param1);
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      private function postPhysics() : void
      {
         var _loc2_:Body = null;
         var _loc1_:BodyListItem = this.bodies.head;
         while(_loc1_ != null)
         {
            _loc2_ = _loc1_.body;
            _loc2_.clearAccumulators();
            _loc2_.calcDerivedData();
            if(_loc2_.canFreeze)
            {
               if(_loc2_.state.velocity.length() < this.linSpeedFreezeLimit && _loc2_.state.rotation.length() < this.angSpeedFreezeLimit)
               {
                  if(!_loc2_.frozen)
                  {
                     ++_loc2_.freezeCounter;
                     if(_loc2_.freezeCounter >= this.freezeSteps)
                     {
                        _loc2_.frozen = true;
                     }
                  }
               }
               else
               {
                  _loc2_.freezeCounter = 0;
                  _loc2_.frozen = false;
               }
            }
            _loc1_ = _loc1_.next;
         }
      }
      
      public function update(param1:int) : void
      {
         ++this.frame;
         this.time += param1;
         var _loc2_:Number = 0.001 * param1;
         this.applyForces(_loc2_);
         this.detectCollisions(_loc2_);
         this.preProcessContacts(_loc2_);
         this.processContacts(_loc2_,false);
         this.intergateVelocities(_loc2_);
         this.processContacts(_loc2_,true);
         this.integratePositions(_loc2_);
         this.postPhysics();
      }
   }
}

