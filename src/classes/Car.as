package classes
{
   import alternativa.physics.collision.primitives.CollisionBox;
   import alternativa.physics.Body;
   import alternativa.physics.PhysicsUtils;
   import alternativa.math.Matrix3;
   import alternativa.math.Matrix4;
   import alternativa.math.Quaternion;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.IBodyCollisionPredicate;
   import alternativa.engine3d.loaders.ParserA3D;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.core.View;
   import flash.display.BitmapData;
   import flash.display3D.textures.Texture;
   import flash.geom.Matrix3D;
   import flash.geom.Orientation3D;
   import flash.geom.Vector3D;
   import flash.utils.ByteArray;
   
   public class Car extends Body implements IBodyCollisionPredicate
   {
      
      public static var bodyOpacity3D:Texture;
      
      public static var bodyDiffuse3D:Texture;
      
      private static var halfSize:Vector3;
      
      private static var parser:ParserA3D;
      
      public static var wheelSpecular3D:Texture;
      
      public static var wheelOpacity3D:Texture;
      
      public static var bodySpecular3D:Texture;
      
      public static var wheelDiffuse3D:Texture;
      
      [Embed(source="/_assets/car.a3d", mimeType="application/octet-stream")]
      private static const CAR_MODEL:Class;
      
      private static var position:Vector3 = new Vector3();
      
      private static var eulerAngles:Vector3 = new Vector3();
      
      private static var orientation:Quaternion = new Quaternion();
      
      private static var translation:Vector3D = new Vector3D();
      
      private static var rotation:Vector3D = new Vector3D();
      
      private static var scale:Vector3D = new Vector3D(1,1,1);
      
      private static var matrixComponents:Vector.<Vector3D> = Vector.<Vector3D>([translation,rotation,scale]);
      
      private static var matrix:Matrix3D = new Matrix3D();
      
      protected var frontLeftWheel:Wheel;
      
      public var horn:Boolean = false;
      
      public var skin:Object3DContainer = new Object3DContainer();
      
      public var leftPressed:Boolean;
      
      public var carSound:CarSound;
      
      private var matrix3:Matrix3 = new Matrix3();
      
      private var wheelZ:Number = 0;
      
      public var rightPressed:Boolean;
      
      public var shadow:Mesh;
      
      private var positionCallback:Function;
      
      public var suspensionParams:SuspensionParams = SuspensionParams.defaultParams;
      
      private var targetSteeringAngle:Number = 0;
      
      public var tailLights:Mesh;
      
      public var maxSpeed:Number = 250;
      
      public var upPressed:Boolean;
      
      public var remote:Boolean;
      
      public var speed:Number = 0;
      
      private var steeringAngle:Number = 0;
      
      public var rearLeftWheelMesh:Mesh;
      
      private var maxSteeringAngle:Number = 0.5235987755982988;
      
      public var rearRightWheelMesh:Mesh;
      
      private var name_4G:Object;
      
      private var lastTiltAngle:Number = 0;
      
      public var frontLeftWheelMesh:Mesh;
      
      public var downPressed:Boolean;
      
      public var bodyMaterial:CarMaterial;
      
      protected var rearLeftWheel:Wheel;
      
      public var frontRightWheelMesh:Mesh;
      
      public var carID:String;
      
      protected var rearRightWheel:Wheel;
      
      public var steering:Number = 0;
      
      public var handBrake:Boolean = false;
      
      public var numBodyCollisions:int;
      
      protected var frontRightWheel:Wheel;
      
      public function Car(param1:View, param2:int, param3:Boolean, param4:Number = 1000, param5:Number = 20000)
      {
         var _loc15_:ByteArray = null;
         var _loc16_:Object3D = null;
         var _loc17_:Mesh = null;
         super(1 / param4,Matrix3.IDENTITY);
         this.remote = param3;
         if(parser == null)
         {
            _loc15_ = new CAR_MODEL();
            _loc15_.uncompress();
            parser = new ParserA3D(param1.context3d);
            parser.parseByteArray(_loc15_);
            for each(_loc16_ in parser.objects)
            {
               _loc17_ = _loc16_ as Mesh;
               if(_loc17_ != null)
               {
                  if(_loc17_.name == "Body")
                  {
                     halfSize = new Vector3((_loc17_.boundMaxX - _loc17_.boundMinX) / 2,(_loc17_.boundMaxY - _loc17_.boundMinY) / 2,(_loc17_.boundMaxZ - _loc17_.boundMinZ) / 2 / 2);
                  }
                  ResourceUtils.uploadGeometry(param1,_loc17_.geometry,true);
               }
            }
         }
         if(wheelOpacity3D == null)
         {
            wheelOpacity3D = ResourceUtils.createTexture(param1,new BitmapData(1,1,false,16777215),true);
         }
         var _loc6_:Mesh = parser.getObjectByName("Body").clone() as Mesh;
         this.bodyMaterial = new CarMaterial(param1,bodyDiffuse3D,bodyOpacity3D,bodySpecular3D,true,param2);
         _loc6_.material = this.bodyMaterial;
         this.skin.addChild(_loc6_);
         var _loc7_:Mesh = parser.getObjectByName("left_window").clone() as Mesh;
         var _loc8_:Mesh = parser.getObjectByName("right_window").clone() as Mesh;
         var _loc9_:Mesh = parser.getObjectByName("back_window").clone() as Mesh;
         var _loc10_:Mesh = parser.getObjectByName("front_window").clone() as Mesh;
         _loc7_.material = new CarMaterial(param1,bodyDiffuse3D,bodyOpacity3D,bodySpecular3D,true);
         _loc8_.material = new CarMaterial(param1,bodyDiffuse3D,bodyOpacity3D,bodySpecular3D,true);
         _loc9_.material = new CarMaterial(param1,bodyDiffuse3D,bodyOpacity3D,bodySpecular3D,true);
         _loc10_.material = new CarMaterial(param1,bodyDiffuse3D,bodyOpacity3D,bodySpecular3D,true);
         this.skin.addChild(_loc7_);
         this.skin.addChild(_loc8_);
         this.skin.addChild(_loc9_);
         this.skin.addChild(_loc10_);
         var _loc11_:Mesh = parser.getObjectByName("left_fara").clone() as Mesh;
         var _loc12_:Mesh = parser.getObjectByName("right_fara").clone() as Mesh;
         _loc11_.material = new CarMaterial(param1,bodyDiffuse3D,bodyOpacity3D,bodySpecular3D,true);
         _loc12_.material = new CarMaterial(param1,bodyDiffuse3D,bodyOpacity3D,bodySpecular3D,true);
         this.skin.addChild(_loc11_);
         this.skin.addChild(_loc12_);
         this.tailLights = parser.getObjectByName("Taillgts_On").clone() as Mesh;
         this.tailLights.material = new UnlitMaterial(param1,bodyDiffuse3D,bodyOpacity3D);
         this.tailLights.visible = false;
         this.skin.addChild(this.tailLights);
         this.frontLeftWheelMesh = parser.getObjectByName("Wheel3").clone() as Mesh;
         this.frontRightWheelMesh = parser.getObjectByName("Wheel4").clone() as Mesh;
         this.rearRightWheelMesh = parser.getObjectByName("Wheel2").clone() as Mesh;
         this.rearLeftWheelMesh = parser.getObjectByName("Wheel1").clone() as Mesh;
         this.frontLeftWheelMesh.material = new CarMaterial(param1,wheelDiffuse3D,wheelOpacity3D,wheelSpecular3D,false);
         this.frontRightWheelMesh.material = new CarMaterial(param1,wheelDiffuse3D,wheelOpacity3D,wheelSpecular3D,false);
         this.rearRightWheelMesh.material = new CarMaterial(param1,wheelDiffuse3D,wheelOpacity3D,wheelSpecular3D,false);
         this.rearLeftWheelMesh.material = new CarMaterial(param1,wheelDiffuse3D,wheelOpacity3D,wheelSpecular3D,false);
         this.skin.addChild(this.frontLeftWheelMesh);
         this.skin.addChild(this.frontRightWheelMesh);
         this.skin.addChild(this.rearRightWheelMesh);
         this.skin.addChild(this.rearLeftWheelMesh);
         this.wheelZ = this.frontLeftWheelMesh.z;
         this.shadow = new Mesh();
         this.shadow.material = new CarShadowMaterial(param1);
         this.shadow.geometry = new Geometry();
         this.shadow.geometry.addVerticesAndFaces(Vector.<Number>([-30,30,0,-30,-30,0,30,-30,0,30,30,0]),Vector.<Number>([0,0,0,0.0625,0.0625,0.0625,0.0625,0]),Vector.<uint>([0,1,2,0,2,3]));
         this.shadow.z = -4;
         PhysicsUtils.getBoxInvInertia(param4,halfSize,invInertia);
         addCollisionPrimitive(new CollisionBox(halfSize,1));
         addCollisionPrimitive(new CollisionBox(new Vector3(halfSize.x,halfSize.y * 0.9,halfSize.z),1),new Matrix4(1,0,0,0,0,1,0,0,0,0,1,halfSize.z * 2));
         this.frontLeftWheel = new Wheel(this,new Vector3(-halfSize.x * 0.95,halfSize.y * 0.55,-halfSize.z * 0.95),Vector3.DOWN,param5);
         this.frontRightWheel = new Wheel(this,new Vector3(halfSize.x * 0.95,halfSize.y * 0.55,-halfSize.z * 0.95),Vector3.DOWN,param5);
         var _loc14_:Number = param5;
         this.rearRightWheel = new Wheel(this,new Vector3(halfSize.x * 0.95,-halfSize.y * 0.7,-halfSize.z * 0.95),Vector3.DOWN,_loc14_);
         this.rearRightWheel.hasHandBrake = true;
         this.rearLeftWheel = new Wheel(this,new Vector3(-halfSize.x * 0.95,-halfSize.y * 0.7,-halfSize.z * 0.95),Vector3.DOWN,_loc14_);
         this.rearLeftWheel.hasHandBrake = true;
         material.friction = 0.05;
      }
      
      private function limitTilt(param1:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Vector3 = null;
         var _loc5_:Number = NaN;
         var _loc6_:Vector3 = null;
         var _loc2_:Number = Math.acos(baseMatrix.k);
         if(_loc2_ > Math.PI / 3)
         {
            _loc3_ = (_loc2_ - this.lastTiltAngle) / param1;
            if(_loc3_ > 0)
            {
               _loc4_ = new Vector3(-baseMatrix.g,baseMatrix.c,0).normalize();
               _loc5_ = _loc4_.dot(state.rotation);
               _loc4_.scale(_loc5_);
               _loc6_ = new Vector3().diff(state.rotation,_loc4_);
               _loc4_.normalize().scale(-1);
               state.rotation.copy(_loc6_).add(_loc4_);
            }
         }
         this.lastTiltAngle = _loc2_;
      }
      
      public function disableBodyCollisions() : void
      {
         postCollisionPredicate = this;
      }
      
      public function get relativeSpeed() : Number
      {
         var _loc1_:Number = 0;
         _loc1_ += this.frontLeftWheel.wheelSpeed;
         _loc1_ += this.frontRightWheel.wheelSpeed;
         _loc1_ += this.rearLeftWheel.wheelSpeed;
         _loc1_ += this.rearRightWheel.wheelSpeed;
         return _loc1_ / 4 / this.maxSpeed;
      }
      
      public function getState() : Object
      {
         var _loc1_:Object = new Object();
         _loc1_.x = state.pos.x;
         _loc1_.y = state.pos.y;
         _loc1_.z = state.pos.z;
         _loc1_.rx = state.rotation.x;
         _loc1_.ry = state.rotation.y;
         _loc1_.rz = state.rotation.z;
         _loc1_.ow = state.orientation.w;
         _loc1_.ox = state.orientation.x;
         _loc1_.oy = state.orientation.y;
         _loc1_.oz = state.orientation.z;
         _loc1_.vx = state.velocity.x;
         _loc1_.vy = state.velocity.y;
         _loc1_.vz = state.velocity.z;
         return _loc1_;
      }
      
      public function setPositionCallback(param1:Function) : void
      {
         this.positionCallback = param1;
      }
      
      override public function beforePhysicsStep(param1:Number) : void
      {
         var _loc2_:Number = this.steering;
         if(_loc2_ > 1)
         {
            _loc2_ = 1;
         }
         if(_loc2_ < -1)
         {
            _loc2_ = -1;
         }
         this.targetSteeringAngle = -_loc2_ * this.maxSteeringAngle;
         if(this.targetSteeringAngle > 0)
         {
            this.steeringAngle += 0.03;
            if(this.steeringAngle > this.targetSteeringAngle)
            {
               this.steeringAngle = this.targetSteeringAngle;
            }
         }
         else if(this.targetSteeringAngle < 0)
         {
            this.steeringAngle -= 0.03;
            if(this.steeringAngle < this.targetSteeringAngle)
            {
               this.steeringAngle = this.targetSteeringAngle;
            }
         }
         else
         {
            this.steeringAngle *= 0.8;
         }
         this.frontLeftWheel.setSteeringAngle(this.steeringAngle);
         this.frontRightWheel.setSteeringAngle(this.steeringAngle);
         this.frontLeftWheelMesh.rotationZ = this.steeringAngle;
         this.frontRightWheelMesh.rotationZ = this.steeringAngle;
         var _loc4_:Number = 1 / invMass;
         var _loc5_:Number = _loc4_ * world._gravityMagnitude;
         var _loc6_:Number = _loc5_ / (4 * (this.suspensionParams.rayLength - this.suspensionParams.restLength));
         this.frontLeftWheel.castRay(this.suspensionParams.rayLength);
         this.frontLeftWheel.addForce(param1,_loc6_);
         this.frontRightWheel.castRay(this.suspensionParams.rayLength);
         this.frontRightWheel.addForce(param1,_loc6_);
         this.rearRightWheel.castRay(this.suspensionParams.rayLength);
         this.rearRightWheel.addForce(param1,_loc6_);
         this.rearLeftWheel.castRay(this.suspensionParams.rayLength);
         this.rearLeftWheel.addForce(param1,_loc6_);
         this.frontLeftWheelMesh.rotationX -= param1 * this.frontLeftWheel.wheelSpeed / 3.5;
         this.frontRightWheelMesh.rotationX -= param1 * this.frontRightWheel.wheelSpeed / 3.5;
         if(!this.handBrake)
         {
            this.rearRightWheelMesh.rotationX -= param1 * this.rearRightWheel.wheelSpeed / 3.5;
            this.rearLeftWheelMesh.rotationX -= param1 * this.rearLeftWheel.wheelSpeed / 3.5;
         }
         this.updateWheelMesh(this.frontLeftWheelMesh,this.frontLeftWheel);
         this.updateWheelMesh(this.frontRightWheelMesh,this.frontRightWheel);
         this.updateWheelMesh(this.rearRightWheelMesh,this.rearRightWheel);
         this.updateWheelMesh(this.rearLeftWheelMesh,this.rearLeftWheel);
         var _loc8_:Object = this.getState();
         if(_loc8_ != null)
         {
            if(this.positionCallback != null)
            {
               this.positionCallback.call(this,_loc8_);
            }
         }
         this.limitTilt(param1);
      }
      
      public function updateSkin() : void
      {
         translation.x = state.pos.x;
         translation.y = state.pos.y;
         translation.z = state.pos.z;
         rotation.x = state.orientation.x;
         rotation.y = state.orientation.y;
         rotation.z = state.orientation.z;
         rotation.w = state.orientation.w;
         matrix.recompose(matrixComponents,Orientation3D.QUATERNION);
         this.skin.matrix = matrix;
         this.shadow.x = this.skin.x;
         this.shadow.y = this.skin.y;
         this.shadow.z = 0.1;
         this.shadow.rotationZ = this.skin.rotationZ;
      }
      
      public function name_5o(param1:Camera3D) : void
      {
      }
      
      public function updateBodyCollisions() : void
      {
         if(postCollisionPredicate != null)
         {
            if(this.numBodyCollisions == 0)
            {
               postCollisionPredicate = null;
            }
            else
            {
               this.numBodyCollisions = 0;
            }
         }
      }
      
      public function reset() : void
      {
         var _loc1_:Vector3 = null;
         var _loc2_:Vector3 = null;
         var _loc3_:Number = NaN;
         var _loc4_:Quaternion = null;
         this.lastTiltAngle = 0;
         state.orientation.reset();
         if(baseMatrix.b != 0 && baseMatrix.f != 0)
         {
            _loc1_ = new Vector3(baseMatrix.b,baseMatrix.f,0);
            _loc1_.normalize();
            _loc2_ = new Vector3();
            _loc2_.cross2(Vector3.Y_AXIS,_loc1_).normalize();
            _loc3_ = Math.acos(_loc1_.dot(Vector3.Y_AXIS));
            _loc4_ = Quaternion.createFromAxisAngle(_loc2_,_loc3_);
            _loc4_.normalize();
            state.orientation.copy(_loc4_);
         }
      }
      
      private function normalizeAngle(param1:Number) : Number
      {
         while(param1 > Math.PI)
         {
            param1 -= 2 * Math.PI;
         }
         while(param1 < -Math.PI)
         {
            param1 += 2 * Math.PI;
         }
         return param1;
      }
      
      private function updateWheelMesh(param1:Mesh, param2:Wheel) : void
      {
         if(param2.collided)
         {
            param1.z = this.wheelZ - param2.rayHit.t + this.suspensionParams.restLength;
         }
         else
         {
            param1.z += (this.wheelZ - param1.z) * 0.1;
         }
      }
      
      public function considerBodies(param1:Body, param2:Body) : Boolean
      {
         ++this.numBodyCollisions;
         return false;
      }
      
      public function interpolateSkin(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Vector3 = null;
         var _loc5_:Vector3 = null;
         interpolateSLERP(param1,position,orientation);
         orientation.toMatrix3(this.matrix3);
         position.x += this.matrix3.c * halfSize.z;
         position.y += this.matrix3.g * halfSize.z;
         position.z += this.matrix3.k * halfSize.z;
         if(this.remote)
         {
            orientation.getEulerAngles(eulerAngles);
            _loc3_ = 0.2;
            _loc4_ = prevState.velocity;
            this.skin.x += _loc4_.x * param2 + (position.x - this.skin.x) * _loc3_;
            this.skin.y += _loc4_.y * param2 + (position.y - this.skin.y) * _loc3_;
            this.skin.z += _loc4_.z * param2 + (position.z - this.skin.z) * _loc3_;
            _loc5_ = prevState.rotation;
            this.skin.rotationX += _loc5_.x * param2 + this.getAngleDifference(eulerAngles.x,this.skin.rotationX) * _loc3_;
            this.skin.rotationX = this.normalizeAngle(this.skin.rotationX);
            this.skin.rotationY += _loc5_.y * param2 + this.getAngleDifference(eulerAngles.y,this.skin.rotationY) * _loc3_;
            this.skin.rotationY = this.normalizeAngle(this.skin.rotationY);
            this.skin.rotationZ += _loc5_.z * param2 + this.getAngleDifference(eulerAngles.z,this.skin.rotationZ) * _loc3_;
            this.skin.rotationZ = this.normalizeAngle(this.skin.rotationZ);
         }
         else
         {
            translation.x = position.x;
            translation.y = position.y;
            translation.z = position.z;
            rotation.x = orientation.x;
            rotation.y = orientation.y;
            rotation.z = orientation.z;
            rotation.w = orientation.w;
            matrix.recompose(matrixComponents,Orientation3D.QUATERNION);
            this.skin.matrix = matrix;
         }
         this.shadow.x = this.skin.x;
         this.shadow.y = this.skin.y;
         this.shadow.z = 0.1;
         this.shadow.rotationZ = this.skin.rotationZ;
         (this.shadow.material as CarShadowMaterial).rotation = this.skin.rotationZ;
      }
      
      private function getAngleDifference(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = param1 - param2;
         if(_loc3_ > Math.PI)
         {
            return _loc3_ - 2 * Math.PI;
         }
         if(_loc3_ < -Math.PI)
         {
            return _loc3_ + 2 * Math.PI;
         }
         return _loc3_;
      }
   }
}

