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
      
      public function Body(invMass:Number, invInertia:Matrix3)
      {
         super();
         this.invMass = invMass;
         this.invInertia.copy(invInertia);
      }
      
      public function addCollisionPrimitive(primitive:CollisionPrimitive, localTransform:Matrix4 = null) : void
      {
         if(primitive == null)
         {
            throw new ArgumentError("Primitive cannot be null");
         }
         if(this.collisionPrimitives == null)
         {
            this.collisionPrimitives = new CollisionPrimitiveList();
         }
         this.collisionPrimitives.append(primitive);
         primitive.setBody(this,localTransform);
      }
      
      public function removeCollisionPrimitive(primitive:CollisionPrimitive) : void
      {
         if(this.collisionPrimitives == null)
         {
            return;
         }
         primitive.setBody(null);
         this.collisionPrimitives.remove(primitive);
         if(this.collisionPrimitives.size == 0)
         {
            this.collisionPrimitives = null;
         }
      }
      
      public function interpolate(t:Number, pos:Vector3, orientation:Quaternion) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = 1 - t;
         pos.x = this.prevState.pos.x * _loc4_ + this.state.pos.x * t;
         pos.y = this.prevState.pos.y * _loc4_ + this.state.pos.y * t;
         pos.z = this.prevState.pos.z * _loc4_ + this.state.pos.z * t;
         orientation.w = this.prevState.orientation.w * _loc4_ + this.state.orientation.w * t;
         orientation.x = this.prevState.orientation.x * _loc4_ + this.state.orientation.x * t;
         orientation.y = this.prevState.orientation.y * _loc4_ + this.state.orientation.y * t;
         orientation.z = this.prevState.orientation.z * _loc4_ + this.state.orientation.z * t;
      }
      
      public function interpolateSLERP(t:Number, pos:Vector3, orientation:Quaternion) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = 1 - t;
         pos.x = this.prevState.pos.x * _loc4_ + this.state.pos.x * t;
         pos.y = this.prevState.pos.y * _loc4_ + this.state.pos.y * t;
         pos.z = this.prevState.pos.z * _loc4_ + this.state.pos.z * t;
         orientation.slerp(this.prevState.orientation,this.state.orientation,t);
      }
      
      public function interpolateToMatrix(t:Number, m:Matrix4) : void
      {
         var _loc3_:Number = NaN;
         _loc3_ = 1 - t;
         m.d = this.prevState.pos.x * _loc3_ + this.state.pos.x * t;
         m.h = this.prevState.pos.y * _loc3_ + this.state.pos.y * t;
         m.l = this.prevState.pos.z * _loc3_ + this.state.pos.z * t;
         _q.w = this.prevState.orientation.w * _loc3_ + this.state.orientation.w * t;
         _q.x = this.prevState.orientation.x * _loc3_ + this.state.orientation.x * t;
         _q.y = this.prevState.orientation.y * _loc3_ + this.state.orientation.y * t;
         _q.z = this.prevState.orientation.z * _loc3_ + this.state.orientation.z * t;
         _q.normalize();
         _q.toMatrix4(m);
      }
      
      public function interpolateToMatrixSLERP(t:Number, m:Matrix4) : void
      {
         var _loc3_:Number = 1 - t;
         m.d = this.prevState.pos.x * _loc3_ + this.state.pos.x * t;
         m.h = this.prevState.pos.y * _loc3_ + this.state.pos.y * t;
         m.l = this.prevState.pos.z * _loc3_ + this.state.pos.z * t;
         _q.slerp(this.prevState.orientation,this.state.orientation,t);
         _q.normalize();
         _q.toMatrix4(m);
      }
      
      public function setPosition(pos:Vector3) : void
      {
         this.state.pos.copy(pos);
      }
      
      public function setPositionXYZ(x:Number, y:Number, z:Number) : void
      {
         this.state.pos.reset(x,y,z);
      }
      
      public function setVelocity(vel:Vector3) : void
      {
         this.state.velocity.copy(vel);
      }
      
      public function setVelocityXYZ(x:Number, y:Number, z:Number) : void
      {
         this.state.velocity.reset(x,y,z);
      }
      
      public function setRotation(rot:Vector3) : void
      {
         this.state.rotation.copy(rot);
      }
      
      public function setRotationXYZ(x:Number, y:Number, z:Number) : void
      {
         this.state.rotation.reset(x,y,z);
      }
      
      public function setOrientation(q:Quaternion) : void
      {
         this.state.orientation.copy(q);
      }
      
      public function applyRelPosWorldImpulse(r:Vector3, dir:Vector3, magnitude:Number) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = magnitude * this.invMass;
         this.state.velocity.x += _loc4_ * dir.x;
         this.state.velocity.y += _loc4_ * dir.y;
         this.state.velocity.z += _loc4_ * dir.z;
         var _loc5_:Number = (r.y * dir.z - r.z * dir.y) * magnitude;
         var _loc6_:Number = (r.z * dir.x - r.x * dir.z) * magnitude;
         var _loc7_:Number = (r.x * dir.y - r.y * dir.x) * magnitude;
         this.state.rotation.x += this.invInertiaWorld.a * _loc5_ + this.invInertiaWorld.b * _loc6_ + this.invInertiaWorld.c * _loc7_;
         this.state.rotation.y += this.invInertiaWorld.e * _loc5_ + this.invInertiaWorld.f * _loc6_ + this.invInertiaWorld.g * _loc7_;
         this.state.rotation.z += this.invInertiaWorld.i * _loc5_ + this.invInertiaWorld.j * _loc6_ + this.invInertiaWorld.k * _loc7_;
      }
      
      public function addForce(f:Vector3) : void
      {
         this.forceAccum.add(f);
      }
      
      public function addForceXYZ(fx:Number, fy:Number, fz:Number) : void
      {
         this.forceAccum.x += fx;
         this.forceAccum.y += fy;
         this.forceAccum.z += fz;
      }
      
      public function addWorldForceXYZ(px:Number, py:Number, pz:Number, fx:Number, fy:Number, fz:Number) : void
      {
         this.forceAccum.x += fx;
         this.forceAccum.y += fy;
         this.forceAccum.z += fz;
         var _loc7_:Vector3 = this.state.pos;
         var _loc8_:Number = px - _loc7_.x;
         var _loc9_:Number = py - _loc7_.y;
         var _loc10_:Number = pz - _loc7_.z;
         this.torqueAccum.x += _loc9_ * fz - _loc10_ * fy;
         this.torqueAccum.y += _loc10_ * fx - _loc8_ * fz;
         this.torqueAccum.z += _loc8_ * fy - _loc9_ * fx;
      }
      
      public function addWorldForce(pos:Vector3, force:Vector3) : void
      {
         this.forceAccum.add(force);
         this.torqueAccum.add(_r.diff(pos,this.state.pos).cross(force));
      }
      
      public function addWorldForceScaled(pos:Vector3, force:Vector3, scale:Number) : void
      {
         _f.x = scale * force.x;
         _f.y = scale * force.y;
         _f.z = scale * force.z;
         this.forceAccum.add(_f);
         this.torqueAccum.add(_r.diff(pos,this.state.pos).cross(_f));
      }
      
      public function addLocalForce(pos:Vector3, force:Vector3) : void
      {
         this.baseMatrix.transformVector(pos,_r);
         this.baseMatrix.transformVector(force,_f);
         this.forceAccum.add(_f);
         this.torqueAccum.add(_r.cross(_f));
      }
      
      public function addWorldForceAtLocalPoint(localPos:Vector3, worldForce:Vector3) : void
      {
         this.baseMatrix.transformVector(localPos,_r);
         this.forceAccum.add(worldForce);
         this.torqueAccum.add(_r.cross(worldForce));
      }
      
      public function beforePhysicsStep(dt:Number) : void
      {
      }
      
      public function addTorque(t:Vector3) : void
      {
         this.torqueAccum.add(t);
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
      
      internal function integrateVelocity(dt:Number) : void
      {
         this.state.velocity.x += this.accel.x * dt;
         this.state.velocity.y += this.accel.y * dt;
         this.state.velocity.z += this.accel.z * dt;
         this.state.rotation.x += this.angleAccel.x * dt;
         this.state.rotation.y += this.angleAccel.y * dt;
         this.state.rotation.z += this.angleAccel.z * dt;
         this.state.velocity.x *= linDamping;
         this.state.velocity.y *= linDamping;
         this.state.velocity.z *= linDamping;
         this.state.rotation.x *= rotDamping;
         this.state.rotation.y *= rotDamping;
         this.state.rotation.z *= rotDamping;
      }
      
      internal function integratePosition(dt:Number) : void
      {
         this.state.pos.x += this.state.velocity.x * dt;
         this.state.pos.y += this.state.velocity.y * dt;
         this.state.pos.z += this.state.velocity.z * dt;
         this.state.orientation.addScaledVector(this.state.rotation,dt);
      }
   }
}

