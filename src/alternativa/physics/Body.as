package alternativa.physics
{
   import alternativa.math.Matrix3;
   import alternativa.math.Matrix4;
   import alternativa.math.Quaternion;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.IBodyCollisionPredicate;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.types.BoundBox;
   
   public class Body
   {
      
      public static var linDamping:Number = 0.997;
      
      public static var rotDamping:Number = 0.997;
      
      private static var _r:Vector3 = new Vector3();
      
      private static var _f:Vector3 = new Vector3();
      
      private static var _q:Quaternion = new Quaternion();
      
      public var id:int;
      
      public var name:String;
      
      public var world:PhysicsScene;
      
      public var movable:Boolean = true;
      
      public var canFreeze:Boolean = false;
      
      public var freezeCounter:int;
      
      public var frozen:Boolean = false;
      
      public var useGravity:Boolean = true;
      
      public var aabb:BoundBox = new BoundBox();
      
      public var postCollisionPredicate:IBodyCollisionPredicate;
      
      public var state:BodyState = new BodyState();
      
      public var prevState:BodyState = new BodyState();
      
      public var accel:Vector3 = new Vector3();
      
      public var angleAccel:Vector3 = new Vector3();
      
      public var material:BodyMaterial = new BodyMaterial();
      
      public var invMass:Number = 1;
      
      public var invInertia:Matrix3 = new Matrix3();
      
      public var invInertiaWorld:Matrix3 = new Matrix3();
      
      public var baseMatrix:Matrix3 = new Matrix3();
      
      public const MAX_CONTACTS:int = 20;
      
      public var contacts:Vector.<Contact> = new Vector.<Contact>(this.MAX_CONTACTS);
      
      public var contactsNum:int;
      
      public var collisionPrimitives:CollisionPrimitiveList;
      
      public var forceAccum:Vector3 = new Vector3();
      
      public var torqueAccum:Vector3 = new Vector3();
      
      public function Body(param1:Number, param2:Matrix3)
      {
         super();
         this.invMass = param1;
         this.invInertia.copy(param2);
      }
      
      public function addCollisionPrimitive(param1:CollisionPrimitive, param2:Matrix4 = null) : void
      {
         if(param1 == null)
         {
            throw new ArgumentError("Primitive cannot be null");
         }
         if(this.collisionPrimitives == null)
         {
            this.collisionPrimitives = new CollisionPrimitiveList();
         }
         this.collisionPrimitives.append(param1);
         param1.setBody(this,param2);
      }
      
      public function removeCollisionPrimitive(param1:CollisionPrimitive) : void
      {
         if(this.collisionPrimitives == null)
         {
            return;
         }
         param1.setBody(null);
         this.collisionPrimitives.remove(param1);
         if(this.collisionPrimitives.size == 0)
         {
            this.collisionPrimitives = null;
         }
      }
      
      public function interpolate(param1:Number, param2:Vector3, param3:Quaternion) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = 1 - param1;
         param2.x = this.prevState.pos.x * _loc4_ + this.state.pos.x * param1;
         param2.y = this.prevState.pos.y * _loc4_ + this.state.pos.y * param1;
         param2.z = this.prevState.pos.z * _loc4_ + this.state.pos.z * param1;
         param3.w = this.prevState.orientation.w * _loc4_ + this.state.orientation.w * param1;
         param3.x = this.prevState.orientation.x * _loc4_ + this.state.orientation.x * param1;
         param3.y = this.prevState.orientation.y * _loc4_ + this.state.orientation.y * param1;
         param3.z = this.prevState.orientation.z * _loc4_ + this.state.orientation.z * param1;
      }
      
      public function interpolateSLERP(param1:Number, param2:Vector3, param3:Quaternion) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = 1 - param1;
         param2.x = this.prevState.pos.x * _loc4_ + this.state.pos.x * param1;
         param2.y = this.prevState.pos.y * _loc4_ + this.state.pos.y * param1;
         param2.z = this.prevState.pos.z * _loc4_ + this.state.pos.z * param1;
         param3.slerp(this.prevState.orientation,this.state.orientation,param1);
      }
      
      public function interpolateToMatrix(param1:Number, param2:Matrix4) : void
      {
         var _loc3_:Number = NaN;
         _loc3_ = 1 - param1;
         param2.d = this.prevState.pos.x * _loc3_ + this.state.pos.x * param1;
         param2.h = this.prevState.pos.y * _loc3_ + this.state.pos.y * param1;
         param2.l = this.prevState.pos.z * _loc3_ + this.state.pos.z * param1;
         _q.w = this.prevState.orientation.w * _loc3_ + this.state.orientation.w * param1;
         _q.x = this.prevState.orientation.x * _loc3_ + this.state.orientation.x * param1;
         _q.y = this.prevState.orientation.y * _loc3_ + this.state.orientation.y * param1;
         _q.z = this.prevState.orientation.z * _loc3_ + this.state.orientation.z * param1;
         _q.normalize();
         _q.toMatrix4(param2);
      }
      
      public function interpolateToMatrixSLERP(param1:Number, param2:Matrix4) : void
      {
         var _loc3_:Number = 1 - param1;
         param2.d = this.prevState.pos.x * _loc3_ + this.state.pos.x * param1;
         param2.h = this.prevState.pos.y * _loc3_ + this.state.pos.y * param1;
         param2.l = this.prevState.pos.z * _loc3_ + this.state.pos.z * param1;
         _q.slerp(this.prevState.orientation,this.state.orientation,param1);
         _q.normalize();
         _q.toMatrix4(param2);
      }
      
      public function setPosition(param1:Vector3) : void
      {
         this.state.pos.copy(param1);
      }
      
      public function setPositionXYZ(param1:Number, param2:Number, param3:Number) : void
      {
         this.state.pos.reset(param1,param2,param3);
      }
      
      public function setVelocity(param1:Vector3) : void
      {
         this.state.velocity.copy(param1);
      }
      
      public function setVelocityXYZ(param1:Number, param2:Number, param3:Number) : void
      {
         this.state.velocity.reset(param1,param2,param3);
      }
      
      public function setRotation(param1:Vector3) : void
      {
         this.state.rotation.copy(param1);
      }
      
      public function setRotationXYZ(param1:Number, param2:Number, param3:Number) : void
      {
         this.state.rotation.reset(param1,param2,param3);
      }
      
      public function setOrientation(param1:Quaternion) : void
      {
         this.state.orientation.copy(param1);
      }
      
      public function applyRelPosWorldImpulse(param1:Vector3, param2:Vector3, param3:Number) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = param3 * this.invMass;
         this.state.velocity.x += _loc4_ * param2.x;
         this.state.velocity.y += _loc4_ * param2.y;
         this.state.velocity.z += _loc4_ * param2.z;
         var _loc5_:Number = (param1.y * param2.z - param1.z * param2.y) * param3;
         var _loc6_:Number = (param1.z * param2.x - param1.x * param2.z) * param3;
         var _loc7_:Number = (param1.x * param2.y - param1.y * param2.x) * param3;
         this.state.rotation.x += this.invInertiaWorld.a * _loc5_ + this.invInertiaWorld.b * _loc6_ + this.invInertiaWorld.c * _loc7_;
         this.state.rotation.y += this.invInertiaWorld.e * _loc5_ + this.invInertiaWorld.f * _loc6_ + this.invInertiaWorld.g * _loc7_;
         this.state.rotation.z += this.invInertiaWorld.i * _loc5_ + this.invInertiaWorld.j * _loc6_ + this.invInertiaWorld.k * _loc7_;
      }
      
      public function addForce(param1:Vector3) : void
      {
         this.forceAccum.add(param1);
      }
      
      public function addForceXYZ(param1:Number, param2:Number, param3:Number) : void
      {
         this.forceAccum.x += param1;
         this.forceAccum.y += param2;
         this.forceAccum.z += param3;
      }
      
      public function addWorldForceXYZ(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number) : void
      {
         this.forceAccum.x += param4;
         this.forceAccum.y += param5;
         this.forceAccum.z += param6;
         var _loc7_:Vector3 = this.state.pos;
         var _loc8_:Number = param1 - _loc7_.x;
         var _loc9_:Number = param2 - _loc7_.y;
         var _loc10_:Number = param3 - _loc7_.z;
         this.torqueAccum.x += _loc9_ * param6 - _loc10_ * param5;
         this.torqueAccum.y += _loc10_ * param4 - _loc8_ * param6;
         this.torqueAccum.z += _loc8_ * param5 - _loc9_ * param4;
      }
      
      public function addWorldForce(param1:Vector3, param2:Vector3) : void
      {
         this.forceAccum.add(param2);
         this.torqueAccum.add(_r.diff(param1,this.state.pos).cross(param2));
      }
      
      public function addWorldForceScaled(param1:Vector3, param2:Vector3, param3:Number) : void
      {
         _f.x = param3 * param2.x;
         _f.y = param3 * param2.y;
         _f.z = param3 * param2.z;
         this.forceAccum.add(_f);
         this.torqueAccum.add(_r.diff(param1,this.state.pos).cross(_f));
      }
      
      public function addLocalForce(param1:Vector3, param2:Vector3) : void
      {
         this.baseMatrix.transformVector(param1,_r);
         this.baseMatrix.transformVector(param2,_f);
         this.forceAccum.add(_f);
         this.torqueAccum.add(_r.cross(_f));
      }
      
      public function addWorldForceAtLocalPoint(param1:Vector3, param2:Vector3) : void
      {
         this.baseMatrix.transformVector(param1,_r);
         this.forceAccum.add(param2);
         this.torqueAccum.add(_r.cross(param2));
      }
      
      public function beforePhysicsStep(param1:Number) : void
      {
      }
      
      public function addTorque(param1:Vector3) : void
      {
         this.torqueAccum.add(param1);
      }
      
      internal function clearAccumulators() : void
      {
         this.forceAccum.x = this.forceAccum.y = this.forceAccum.z = 0;
         this.torqueAccum.x = this.torqueAccum.y = this.torqueAccum.z = 0;
      }
      
      internal function calcAccelerations() : void
      {
         this.accel.x = this.forceAccum.x * this.invMass;
         this.accel.y = this.forceAccum.y * this.invMass;
         this.accel.z = this.forceAccum.z * this.invMass;
         this.angleAccel.x = this.invInertiaWorld.a * this.torqueAccum.x + this.invInertiaWorld.b * this.torqueAccum.y + this.invInertiaWorld.c * this.torqueAccum.z;
         this.angleAccel.y = this.invInertiaWorld.e * this.torqueAccum.x + this.invInertiaWorld.f * this.torqueAccum.y + this.invInertiaWorld.g * this.torqueAccum.z;
         this.angleAccel.z = this.invInertiaWorld.i * this.torqueAccum.x + this.invInertiaWorld.j * this.torqueAccum.y + this.invInertiaWorld.k * this.torqueAccum.z;
      }
      
      public function calcDerivedData() : void
      {
         var _loc1_:CollisionPrimitiveListItem = null;
         var _loc2_:CollisionPrimitive = null;
         this.state.orientation.toMatrix3(this.baseMatrix);
         this.invInertiaWorld.copy(this.invInertia).append(this.baseMatrix).prependTransposed(this.baseMatrix);
         if(this.collisionPrimitives != null)
         {
            this.aabb.infinity();
            _loc1_ = this.collisionPrimitives.head;
            while(_loc1_ != null)
            {
               _loc2_ = _loc1_.primitive;
               _loc2_.transform.setFromMatrix3(this.baseMatrix,this.state.pos);
               if(_loc2_.localTransform != null)
               {
                  _loc2_.transform.prepend(_loc2_.localTransform);
               }
               _loc2_.calculateAABB();
               this.aabb.addBoundBox(_loc2_.aabb);
               _loc1_ = _loc1_.next;
            }
         }
      }
      
      public function saveState() : void
      {
         this.prevState.copy(this.state);
      }
      
      internal function restoreState() : void
      {
         this.state.copy(this.prevState);
      }
      
      internal function integrateVelocity(param1:Number) : void
      {
         this.state.velocity.x += this.accel.x * param1;
         this.state.velocity.y += this.accel.y * param1;
         this.state.velocity.z += this.accel.z * param1;
         this.state.rotation.x += this.angleAccel.x * param1;
         this.state.rotation.y += this.angleAccel.y * param1;
         this.state.rotation.z += this.angleAccel.z * param1;
         this.state.velocity.x *= linDamping;
         this.state.velocity.y *= linDamping;
         this.state.velocity.z *= linDamping;
         this.state.rotation.x *= rotDamping;
         this.state.rotation.y *= rotDamping;
         this.state.rotation.z *= rotDamping;
      }
      
      internal function integratePosition(param1:Number) : void
      {
         this.state.pos.x += this.state.velocity.x * param1;
         this.state.pos.y += this.state.velocity.y * param1;
         this.state.pos.z += this.state.velocity.z * param1;
         this.state.orientation.addScaledVector(this.state.rotation,param1);
      }
   }
}

