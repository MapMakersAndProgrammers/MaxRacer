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
      
      public static var §_-5f§:Texture;
      
      public static var §_-AK§:Texture;
      
      private static var §_-Eg§:Vector3;
      
      private static var §_-KN§:ParserA3D;
      
      public static var §_-Dp§:Texture;
      
      public static var §_-Ew§:Texture;
      
      public static var §_-6d§:Texture;
      
      public static var §_-CM§:Texture;
      
      [Embed(source="/_assets/car.a3d", mimeType="application/octet-stream")]
      private static const §_-Dy§:Class;
      
      private static var position:Vector3 = new Vector3();
      
      private static var §_-1U§:Vector3 = new Vector3();
      
      private static var orientation:Quaternion = new Quaternion();
      
      private static var §_-J8§:Vector3D = new Vector3D();
      
      private static var rotation:Vector3D = new Vector3D();
      
      private static var scale:Vector3D = new Vector3D(1,1,1);
      
      private static var §_-8i§:Vector.<Vector3D> = Vector.<Vector3D>([§_-J8§,rotation,scale]);
      
      private static var matrix:Matrix3D = new Matrix3D();
      
      protected var §_-0K§:Wheel;
      
      public var §_-Ac§:Boolean = false;
      
      public var skin:Object3DContainer = new Object3DContainer();
      
      public var §_-Ju§:Boolean;
      
      public var §_-5M§:CarSound;
      
      private var matrix3:Matrix3 = new Matrix3();
      
      private var §_-HB§:Number = 0;
      
      public var §_-NF§:Boolean;
      
      public var §_-2E§:Mesh;
      
      private var §get §:Function;
      
      public var §_-CI§:SuspensionParams = SuspensionParams.§_-FF§;
      
      private var §_-M8§:Number = 0;
      
      public var §_-9a§:Mesh;
      
      public var §_-9o§:Number = 250;
      
      public var §_-M§:Boolean;
      
      public var §_-5B§:Boolean;
      
      public var speed:Number = 0;
      
      private var §_-8K§:Number = 0;
      
      public var §_-Mc§:Mesh;
      
      private var §_-8O§:Number = 0.5235987755982988;
      
      public var §_-IH§:Mesh;
      
      private var §_-4G§:Object;
      
      private var §_-CL§:Number = 0;
      
      public var §_-G-§:Mesh;
      
      public var §_-7o§:Boolean;
      
      public var §_-S§:CarMaterial;
      
      protected var §_-AL§:Wheel;
      
      public var §_-3U§:Mesh;
      
      public var §_-KK§:String;
      
      protected var § each§:Wheel;
      
      public var §_-Jg§:Number = 0;
      
      public var §_-N2§:Boolean = false;
      
      public var §_-6-§:int;
      
      protected var §_-1J§:Wheel;
      
      public function Car(param1:View, param2:int, param3:Boolean, param4:Number = 1000, param5:Number = 20000)
      {
         var _loc15_:ByteArray = null;
         var _loc16_:Object3D = null;
         var _loc17_:Mesh = null;
         super(1 / param4,Matrix3.IDENTITY);
         this.§_-5B§ = param3;
         if(§_-KN§ == null)
         {
            _loc15_ = new §_-Dy§();
            _loc15_.uncompress();
            §_-KN§ = new ParserA3D(param1.context3d);
            §_-KN§.parseByteArray(_loc15_);
            for each(_loc16_ in §_-KN§.objects)
            {
               _loc17_ = _loc16_ as Mesh;
               if(_loc17_ != null)
               {
                  if(_loc17_.name == "Body")
                  {
                     §_-Eg§ = new Vector3((_loc17_.boundMaxX - _loc17_.boundMinX) / 2,(_loc17_.boundMaxY - _loc17_.boundMinY) / 2,(_loc17_.boundMaxZ - _loc17_.boundMinZ) / 2 / 2);
                  }
                  ResourceUtils.§_-AQ§(param1,_loc17_.geometry,true);
               }
            }
         }
         if(§_-Ew§ == null)
         {
            §_-Ew§ = ResourceUtils.§_-M7§(param1,new BitmapData(1,1,false,16777215),true);
         }
         var _loc6_:Mesh = §_-KN§.getObjectByName("Body").clone() as Mesh;
         this.§_-S§ = new CarMaterial(param1,§_-AK§,§_-5f§,§_-6d§,true,param2);
         _loc6_.material = this.§_-S§;
         this.skin.addChild(_loc6_);
         var _loc7_:Mesh = §_-KN§.getObjectByName("left_window").clone() as Mesh;
         var _loc8_:Mesh = §_-KN§.getObjectByName("right_window").clone() as Mesh;
         var _loc9_:Mesh = §_-KN§.getObjectByName("back_window").clone() as Mesh;
         var _loc10_:Mesh = §_-KN§.getObjectByName("front_window").clone() as Mesh;
         _loc7_.material = new CarMaterial(param1,§_-AK§,§_-5f§,§_-6d§,true);
         _loc8_.material = new CarMaterial(param1,§_-AK§,§_-5f§,§_-6d§,true);
         _loc9_.material = new CarMaterial(param1,§_-AK§,§_-5f§,§_-6d§,true);
         _loc10_.material = new CarMaterial(param1,§_-AK§,§_-5f§,§_-6d§,true);
         this.skin.addChild(_loc7_);
         this.skin.addChild(_loc8_);
         this.skin.addChild(_loc9_);
         this.skin.addChild(_loc10_);
         var _loc11_:Mesh = §_-KN§.getObjectByName("left_fara").clone() as Mesh;
         var _loc12_:Mesh = §_-KN§.getObjectByName("right_fara").clone() as Mesh;
         _loc11_.material = new CarMaterial(param1,§_-AK§,§_-5f§,§_-6d§,true);
         _loc12_.material = new CarMaterial(param1,§_-AK§,§_-5f§,§_-6d§,true);
         this.skin.addChild(_loc11_);
         this.skin.addChild(_loc12_);
         this.§_-9a§ = §_-KN§.getObjectByName("Taillgts_On").clone() as Mesh;
         this.§_-9a§.material = new UnlitMaterial(param1,§_-AK§,§_-5f§);
         this.§_-9a§.visible = false;
         this.skin.addChild(this.§_-9a§);
         this.§_-G-§ = §_-KN§.getObjectByName("Wheel3").clone() as Mesh;
         this.§_-3U§ = §_-KN§.getObjectByName("Wheel4").clone() as Mesh;
         this.§_-IH§ = §_-KN§.getObjectByName("Wheel2").clone() as Mesh;
         this.§_-Mc§ = §_-KN§.getObjectByName("Wheel1").clone() as Mesh;
         this.§_-G-§.material = new CarMaterial(param1,§_-CM§,§_-Ew§,§_-Dp§,false);
         this.§_-3U§.material = new CarMaterial(param1,§_-CM§,§_-Ew§,§_-Dp§,false);
         this.§_-IH§.material = new CarMaterial(param1,§_-CM§,§_-Ew§,§_-Dp§,false);
         this.§_-Mc§.material = new CarMaterial(param1,§_-CM§,§_-Ew§,§_-Dp§,false);
         this.skin.addChild(this.§_-G-§);
         this.skin.addChild(this.§_-3U§);
         this.skin.addChild(this.§_-IH§);
         this.skin.addChild(this.§_-Mc§);
         this.§_-HB§ = this.§_-G-§.z;
         this.§_-2E§ = new Mesh();
         this.§_-2E§.material = new CarShadowMaterial(param1);
         this.§_-2E§.geometry = new Geometry();
         this.§_-2E§.geometry.addVerticesAndFaces(Vector.<Number>([-30,30,0,-30,-30,0,30,-30,0,30,30,0]),Vector.<Number>([0,0,0,0.0625,0.0625,0.0625,0.0625,0]),Vector.<uint>([0,1,2,0,2,3]));
         this.§_-2E§.z = -4;
         PhysicsUtils.getBoxInvInertia(param4,§_-Eg§,invInertia);
         addCollisionPrimitive(new CollisionBox(§_-Eg§,1));
         addCollisionPrimitive(new CollisionBox(new Vector3(§_-Eg§.x,§_-Eg§.y * 0.9,§_-Eg§.z),1),new Matrix4(1,0,0,0,0,1,0,0,0,0,1,§_-Eg§.z * 2));
         this.§_-0K§ = new Wheel(this,new Vector3(-§_-Eg§.x * 0.95,§_-Eg§.y * 0.55,-§_-Eg§.z * 0.95),Vector3.DOWN,param5);
         this.§_-1J§ = new Wheel(this,new Vector3(§_-Eg§.x * 0.95,§_-Eg§.y * 0.55,-§_-Eg§.z * 0.95),Vector3.DOWN,param5);
         var _loc14_:Number = param5;
         this.§ each§ = new Wheel(this,new Vector3(§_-Eg§.x * 0.95,-§_-Eg§.y * 0.7,-§_-Eg§.z * 0.95),Vector3.DOWN,_loc14_);
         this.§ each§.§_-Er§ = true;
         this.§_-AL§ = new Wheel(this,new Vector3(-§_-Eg§.x * 0.95,-§_-Eg§.y * 0.7,-§_-Eg§.z * 0.95),Vector3.DOWN,_loc14_);
         this.§_-AL§.§_-Er§ = true;
         material.friction = 0.05;
      }
      
      private function §_-HZ§(param1:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Vector3 = null;
         var _loc5_:Number = NaN;
         var _loc6_:Vector3 = null;
         var _loc2_:Number = Math.acos(baseMatrix.k);
         if(_loc2_ > Math.PI / 3)
         {
            _loc3_ = (_loc2_ - this.§_-CL§) / param1;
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
         this.§_-CL§ = _loc2_;
      }
      
      public function §_-MN§() : void
      {
         postCollisionPredicate = this;
      }
      
      public function get §_-G6§() : Number
      {
         var _loc1_:Number = 0;
         _loc1_ += this.§_-0K§.§_-63§;
         _loc1_ += this.§_-1J§.§_-63§;
         _loc1_ += this.§_-AL§.§_-63§;
         _loc1_ += this.§ each§.§_-63§;
         return _loc1_ / 4 / this.§_-9o§;
      }
      
      public function §_-IN§() : Object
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
      
      public function §_-GH§(param1:Function) : void
      {
         this.§get § = param1;
      }
      
      override public function beforePhysicsStep(param1:Number) : void
      {
         var _loc2_:Number = this.§_-Jg§;
         if(_loc2_ > 1)
         {
            _loc2_ = 1;
         }
         if(_loc2_ < -1)
         {
            _loc2_ = -1;
         }
         this.§_-M8§ = -_loc2_ * this.§_-8O§;
         if(this.§_-M8§ > 0)
         {
            this.§_-8K§ += 0.03;
            if(this.§_-8K§ > this.§_-M8§)
            {
               this.§_-8K§ = this.§_-M8§;
            }
         }
         else if(this.§_-M8§ < 0)
         {
            this.§_-8K§ -= 0.03;
            if(this.§_-8K§ < this.§_-M8§)
            {
               this.§_-8K§ = this.§_-M8§;
            }
         }
         else
         {
            this.§_-8K§ *= 0.8;
         }
         this.§_-0K§.§_-K8§(this.§_-8K§);
         this.§_-1J§.§_-K8§(this.§_-8K§);
         this.§_-G-§.rotationZ = this.§_-8K§;
         this.§_-3U§.rotationZ = this.§_-8K§;
         var _loc4_:Number = 1 / invMass;
         var _loc5_:Number = _loc4_ * world._gravityMagnitude;
         var _loc6_:Number = _loc5_ / (4 * (this.§_-CI§.§_-AW§ - this.§_-CI§.§_-Kl§));
         this.§_-0K§.§_-Hj§(this.§_-CI§.§_-AW§);
         this.§_-0K§.addForce(param1,_loc6_);
         this.§_-1J§.§_-Hj§(this.§_-CI§.§_-AW§);
         this.§_-1J§.addForce(param1,_loc6_);
         this.§ each§.§_-Hj§(this.§_-CI§.§_-AW§);
         this.§ each§.addForce(param1,_loc6_);
         this.§_-AL§.§_-Hj§(this.§_-CI§.§_-AW§);
         this.§_-AL§.addForce(param1,_loc6_);
         this.§_-G-§.rotationX -= param1 * this.§_-0K§.§_-63§ / 3.5;
         this.§_-3U§.rotationX -= param1 * this.§_-1J§.§_-63§ / 3.5;
         if(!this.§_-N2§)
         {
            this.§_-IH§.rotationX -= param1 * this.§ each§.§_-63§ / 3.5;
            this.§_-Mc§.rotationX -= param1 * this.§_-AL§.§_-63§ / 3.5;
         }
         this.§_-n§(this.§_-G-§,this.§_-0K§);
         this.§_-n§(this.§_-3U§,this.§_-1J§);
         this.§_-n§(this.§_-IH§,this.§ each§);
         this.§_-n§(this.§_-Mc§,this.§_-AL§);
         var _loc8_:Object = this.§_-IN§();
         if(_loc8_ != null)
         {
            if(this.§get § != null)
            {
               this.§get §.call(this,_loc8_);
            }
         }
         this.§_-HZ§(param1);
      }
      
      public function §_-Fl§() : void
      {
         §_-J8§.x = state.pos.x;
         §_-J8§.y = state.pos.y;
         §_-J8§.z = state.pos.z;
         rotation.x = state.orientation.x;
         rotation.y = state.orientation.y;
         rotation.z = state.orientation.z;
         rotation.w = state.orientation.w;
         matrix.recompose(§_-8i§,Orientation3D.QUATERNION);
         this.skin.matrix = matrix;
         this.§_-2E§.x = this.skin.x;
         this.§_-2E§.y = this.skin.y;
         this.§_-2E§.z = 0.1;
         this.§_-2E§.rotationZ = this.skin.rotationZ;
      }
      
      public function §_-5o§(param1:Camera3D) : void
      {
      }
      
      public function §_-4o§() : void
      {
         if(postCollisionPredicate != null)
         {
            if(this.§_-6-§ == 0)
            {
               postCollisionPredicate = null;
            }
            else
            {
               this.§_-6-§ = 0;
            }
         }
      }
      
      public function reset() : void
      {
         var _loc1_:Vector3 = null;
         var _loc2_:Vector3 = null;
         var _loc3_:Number = NaN;
         var _loc4_:Quaternion = null;
         this.§_-CL§ = 0;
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
      
      private function §_-Hi§(param1:Number) : Number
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
      
      private function §_-n§(param1:Mesh, param2:Wheel) : void
      {
         if(param2.§_-IY§)
         {
            param1.z = this.§_-HB§ - param2.§_-MT§.t + this.§_-CI§.§_-Kl§;
         }
         else
         {
            param1.z += (this.§_-HB§ - param1.z) * 0.1;
         }
      }
      
      public function considerBodies(param1:Body, param2:Body) : Boolean
      {
         ++this.§_-6-§;
         return false;
      }
      
      public function §_-J1§(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Vector3 = null;
         var _loc5_:Vector3 = null;
         interpolateSLERP(param1,position,orientation);
         orientation.toMatrix3(this.matrix3);
         position.x += this.matrix3.c * §_-Eg§.z;
         position.y += this.matrix3.g * §_-Eg§.z;
         position.z += this.matrix3.k * §_-Eg§.z;
         if(this.§_-5B§)
         {
            orientation.getEulerAngles(§_-1U§);
            _loc3_ = 0.2;
            _loc4_ = prevState.velocity;
            this.skin.x += _loc4_.x * param2 + (position.x - this.skin.x) * _loc3_;
            this.skin.y += _loc4_.y * param2 + (position.y - this.skin.y) * _loc3_;
            this.skin.z += _loc4_.z * param2 + (position.z - this.skin.z) * _loc3_;
            _loc5_ = prevState.rotation;
            this.skin.rotationX += _loc5_.x * param2 + this.§_-IT§(§_-1U§.x,this.skin.rotationX) * _loc3_;
            this.skin.rotationX = this.§_-Hi§(this.skin.rotationX);
            this.skin.rotationY += _loc5_.y * param2 + this.§_-IT§(§_-1U§.y,this.skin.rotationY) * _loc3_;
            this.skin.rotationY = this.§_-Hi§(this.skin.rotationY);
            this.skin.rotationZ += _loc5_.z * param2 + this.§_-IT§(§_-1U§.z,this.skin.rotationZ) * _loc3_;
            this.skin.rotationZ = this.§_-Hi§(this.skin.rotationZ);
         }
         else
         {
            §_-J8§.x = position.x;
            §_-J8§.y = position.y;
            §_-J8§.z = position.z;
            rotation.x = orientation.x;
            rotation.y = orientation.y;
            rotation.z = orientation.z;
            rotation.w = orientation.w;
            matrix.recompose(§_-8i§,Orientation3D.QUATERNION);
            this.skin.matrix = matrix;
         }
         this.§_-2E§.x = this.skin.x;
         this.§_-2E§.y = this.skin.y;
         this.§_-2E§.z = 0.1;
         this.§_-2E§.rotationZ = this.skin.rotationZ;
         (this.§_-2E§.material as CarShadowMaterial).rotation = this.skin.rotationZ;
      }
      
      private function §_-IT§(param1:Number, param2:Number) : Number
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

