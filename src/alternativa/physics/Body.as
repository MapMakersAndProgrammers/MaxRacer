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
      
      public static var §_-2p§:Number = 0.997;
      
      public static var §_-Mn§:Number = 0.997;
      
      private static var §_-Bu§:Vector3 = new Vector3();
      
      private static var §_-Db§:Vector3 = new Vector3();
      
      private static var §_-At§:Quaternion = new Quaternion();
      
      public var id:int;
      
      public var name:String;
      
      public var §_-5t§:PhysicsScene;
      
      public var §_-HJ§:Boolean = true;
      
      public var §_-GS§:Boolean = false;
      
      public var §_-8u§:int;
      
      public var §_-87§:Boolean = false;
      
      public var §_-1c§:Boolean = true;
      
      public var §_-H7§:BoundBox = new BoundBox();
      
      public var §_-Eo§:IBodyCollisionPredicate;
      
      public var §_-6D§:BodyState = new BodyState();
      
      public var §_-82§:BodyState = new BodyState();
      
      public var §_-Kk§:Vector3 = new Vector3();
      
      public var §_-A7§:Vector3 = new Vector3();
      
      public var material:BodyMaterial = new BodyMaterial();
      
      public var §_-Fq§:Number = 1;
      
      public var §_-NO§:Matrix3 = new Matrix3();
      
      public var §_-MP§:Matrix3 = new Matrix3();
      
      public var §_-K-§:Matrix3 = new Matrix3();
      
      public const §_-7H§:int = 20;
      
      public var §_-31§:Vector.<Contact> = new Vector.<Contact>(this.§_-7H§);
      
      public var §_-F0§:int;
      
      public var §_-2o§:CollisionPrimitiveList;
      
      public var §_-4x§:Vector3 = new Vector3();
      
      public var §_-D8§:Vector3 = new Vector3();
      
      public function Body(param1:Number, param2:Matrix3)
      {
         super();
         this.§_-Fq§ = param1;
         this.§_-NO§.copy(param2);
      }
      
      public function §_-Kc§(param1:CollisionPrimitive, param2:Matrix4 = null) : void
      {
         if(param1 == null)
         {
            throw new ArgumentError("Primitive cannot be null");
         }
         if(this.§_-2o§ == null)
         {
            this.§_-2o§ = new CollisionPrimitiveList();
         }
         this.§_-2o§.append(param1);
         param1.§_-Ca§(this,param2);
      }
      
      public function §_-3Q§(param1:CollisionPrimitive) : void
      {
         if(this.§_-2o§ == null)
         {
            return;
         }
         param1.§_-Ca§(null);
         this.§_-2o§.§_-Be§(param1);
         if(this.§_-2o§.§_-6K§ == 0)
         {
            this.§_-2o§ = null;
         }
      }
      
      public function final(param1:Number, param2:Vector3, param3:Quaternion) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = 1 - param1;
         param2.x = this.§_-82§.pos.x * _loc4_ + this.§_-6D§.pos.x * param1;
         param2.y = this.§_-82§.pos.y * _loc4_ + this.§_-6D§.pos.y * param1;
         param2.z = this.§_-82§.pos.z * _loc4_ + this.§_-6D§.pos.z * param1;
         param3.w = this.§_-82§.orientation.w * _loc4_ + this.§_-6D§.orientation.w * param1;
         param3.x = this.§_-82§.orientation.x * _loc4_ + this.§_-6D§.orientation.x * param1;
         param3.y = this.§_-82§.orientation.y * _loc4_ + this.§_-6D§.orientation.y * param1;
         param3.z = this.§_-82§.orientation.z * _loc4_ + this.§_-6D§.orientation.z * param1;
      }
      
      public function §_-Iw§(param1:Number, param2:Vector3, param3:Quaternion) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = 1 - param1;
         param2.x = this.§_-82§.pos.x * _loc4_ + this.§_-6D§.pos.x * param1;
         param2.y = this.§_-82§.pos.y * _loc4_ + this.§_-6D§.pos.y * param1;
         param2.z = this.§_-82§.pos.z * _loc4_ + this.§_-6D§.pos.z * param1;
         param3.§_-Ed§(this.§_-82§.orientation,this.§_-6D§.orientation,param1);
      }
      
      public function §_-Od§(param1:Number, param2:Matrix4) : void
      {
         var _loc3_:Number = NaN;
         _loc3_ = 1 - param1;
         param2.d = this.§_-82§.pos.x * _loc3_ + this.§_-6D§.pos.x * param1;
         param2.h = this.§_-82§.pos.y * _loc3_ + this.§_-6D§.pos.y * param1;
         param2.l = this.§_-82§.pos.z * _loc3_ + this.§_-6D§.pos.z * param1;
         §_-At§.w = this.§_-82§.orientation.w * _loc3_ + this.§_-6D§.orientation.w * param1;
         §_-At§.x = this.§_-82§.orientation.x * _loc3_ + this.§_-6D§.orientation.x * param1;
         §_-At§.y = this.§_-82§.orientation.y * _loc3_ + this.§_-6D§.orientation.y * param1;
         §_-At§.z = this.§_-82§.orientation.z * _loc3_ + this.§_-6D§.orientation.z * param1;
         §_-At§.normalize();
         §_-At§.toMatrix4(param2);
      }
      
      public function §_-KE§(param1:Number, param2:Matrix4) : void
      {
         var _loc3_:Number = 1 - param1;
         param2.d = this.§_-82§.pos.x * _loc3_ + this.§_-6D§.pos.x * param1;
         param2.h = this.§_-82§.pos.y * _loc3_ + this.§_-6D§.pos.y * param1;
         param2.l = this.§_-82§.pos.z * _loc3_ + this.§_-6D§.pos.z * param1;
         §_-At§.§_-Ed§(this.§_-82§.orientation,this.§_-6D§.orientation,param1);
         §_-At§.normalize();
         §_-At§.toMatrix4(param2);
      }
      
      public function §_-3q§(param1:Vector3) : void
      {
         this.§_-6D§.pos.copy(param1);
      }
      
      public function §_-2B§(param1:Number, param2:Number, param3:Number) : void
      {
         this.§_-6D§.pos.reset(param1,param2,param3);
      }
      
      public function §_-JZ§(param1:Vector3) : void
      {
         this.§_-6D§.velocity.copy(param1);
      }
      
      public function §_-Ko§(param1:Number, param2:Number, param3:Number) : void
      {
         this.§_-6D§.velocity.reset(param1,param2,param3);
      }
      
      public function §_-IR§(param1:Vector3) : void
      {
         this.§_-6D§.rotation.copy(param1);
      }
      
      public function §_-BQ§(param1:Number, param2:Number, param3:Number) : void
      {
         this.§_-6D§.rotation.reset(param1,param2,param3);
      }
      
      public function §_-8X§(param1:Quaternion) : void
      {
         this.§_-6D§.orientation.copy(param1);
      }
      
      public function §_-Ee§(param1:Vector3, param2:Vector3, param3:Number) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = param3 * this.§_-Fq§;
         this.§_-6D§.velocity.x += _loc4_ * param2.x;
         this.§_-6D§.velocity.y += _loc4_ * param2.y;
         this.§_-6D§.velocity.z += _loc4_ * param2.z;
         var _loc5_:Number = (param1.y * param2.z - param1.z * param2.y) * param3;
         var _loc6_:Number = (param1.z * param2.x - param1.x * param2.z) * param3;
         var _loc7_:Number = (param1.x * param2.y - param1.y * param2.x) * param3;
         this.§_-6D§.rotation.x += this.§_-MP§.a * _loc5_ + this.§_-MP§.b * _loc6_ + this.§_-MP§.c * _loc7_;
         this.§_-6D§.rotation.y += this.§_-MP§.e * _loc5_ + this.§_-MP§.f * _loc6_ + this.§_-MP§.g * _loc7_;
         this.§_-6D§.rotation.z += this.§_-MP§.i * _loc5_ + this.§_-MP§.j * _loc6_ + this.§_-MP§.k * _loc7_;
      }
      
      public function §_-OI§(param1:Vector3) : void
      {
         this.§_-4x§.add(param1);
      }
      
      public function §_-45§(param1:Number, param2:Number, param3:Number) : void
      {
         this.§_-4x§.x += param1;
         this.§_-4x§.y += param2;
         this.§_-4x§.z += param3;
      }
      
      public function §_-Ir§(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number) : void
      {
         this.§_-4x§.x += param4;
         this.§_-4x§.y += param5;
         this.§_-4x§.z += param6;
         var _loc7_:Vector3 = this.§_-6D§.pos;
         var _loc8_:Number = param1 - _loc7_.x;
         var _loc9_:Number = param2 - _loc7_.y;
         var _loc10_:Number = param3 - _loc7_.z;
         this.§_-D8§.x += _loc9_ * param6 - _loc10_ * param5;
         this.§_-D8§.y += _loc10_ * param4 - _loc8_ * param6;
         this.§_-D8§.z += _loc8_ * param5 - _loc9_ * param4;
      }
      
      public function §_-5q§(param1:Vector3, param2:Vector3) : void
      {
         this.§_-4x§.add(param2);
         this.§_-D8§.add(§_-Bu§.diff(param1,this.§_-6D§.pos).§_-CH§(param2));
      }
      
      public function § do§(param1:Vector3, param2:Vector3, param3:Number) : void
      {
         §_-Db§.x = param3 * param2.x;
         §_-Db§.y = param3 * param2.y;
         §_-Db§.z = param3 * param2.z;
         this.§_-4x§.add(§_-Db§);
         this.§_-D8§.add(§_-Bu§.diff(param1,this.§_-6D§.pos).§_-CH§(§_-Db§));
      }
      
      public function §_-Ei§(param1:Vector3, param2:Vector3) : void
      {
         this.§_-K-§.transformVector(param1,§_-Bu§);
         this.§_-K-§.transformVector(param2,§_-Db§);
         this.§_-4x§.add(§_-Db§);
         this.§_-D8§.add(§_-Bu§.§_-CH§(§_-Db§));
      }
      
      public function §_-7S§(param1:Vector3, param2:Vector3) : void
      {
         this.§_-K-§.transformVector(param1,§_-Bu§);
         this.§_-4x§.add(param2);
         this.§_-D8§.add(§_-Bu§.§_-CH§(param2));
      }
      
      public function beforePhysicsStep(param1:Number) : void
      {
      }
      
      public function §_-A§(param1:Vector3) : void
      {
         this.§_-D8§.add(param1);
      }
      
      internal function §_-6F§() : void
      {
         this.§_-4x§.x = this.§_-4x§.y = this.§_-4x§.z = 0;
         this.§_-D8§.x = this.§_-D8§.y = this.§_-D8§.z = 0;
      }
      
      internal function §_-9O§() : void
      {
         this.§_-Kk§.x = this.§_-4x§.x * this.§_-Fq§;
         this.§_-Kk§.y = this.§_-4x§.y * this.§_-Fq§;
         this.§_-Kk§.z = this.§_-4x§.z * this.§_-Fq§;
         this.§_-A7§.x = this.§_-MP§.a * this.§_-D8§.x + this.§_-MP§.b * this.§_-D8§.y + this.§_-MP§.c * this.§_-D8§.z;
         this.§_-A7§.y = this.§_-MP§.e * this.§_-D8§.x + this.§_-MP§.f * this.§_-D8§.y + this.§_-MP§.g * this.§_-D8§.z;
         this.§_-A7§.z = this.§_-MP§.i * this.§_-D8§.x + this.§_-MP§.j * this.§_-D8§.y + this.§_-MP§.k * this.§_-D8§.z;
      }
      
      public function §_-AI§() : void
      {
         var _loc1_:CollisionPrimitiveListItem = null;
         var _loc2_:CollisionPrimitive = null;
         this.§_-6D§.orientation.toMatrix3(this.§_-K-§);
         this.§_-MP§.copy(this.§_-NO§).append(this.§_-K-§).§_-L8§(this.§_-K-§);
         if(this.§_-2o§ != null)
         {
            this.§_-H7§.§_-8b§();
            _loc1_ = this.§_-2o§.head;
            while(_loc1_ != null)
            {
               _loc2_ = _loc1_.primitive;
               _loc2_.transform.§_-55§(this.§_-K-§,this.§_-6D§.pos);
               if(_loc2_.§_-9q§ != null)
               {
                  _loc2_.transform.prepend(_loc2_.§_-9q§);
               }
               _loc2_.calculateAABB();
               this.§_-H7§.§_-BG§(_loc2_.§_-H7§);
               _loc1_ = _loc1_.next;
            }
         }
      }
      
      public function §_-NS§() : void
      {
         this.§_-82§.copy(this.§_-6D§);
      }
      
      internal function §_-6S§() : void
      {
         this.§_-6D§.copy(this.§_-82§);
      }
      
      internal function §_-DT§(param1:Number) : void
      {
         this.§_-6D§.velocity.x += this.§_-Kk§.x * param1;
         this.§_-6D§.velocity.y += this.§_-Kk§.y * param1;
         this.§_-6D§.velocity.z += this.§_-Kk§.z * param1;
         this.§_-6D§.rotation.x += this.§_-A7§.x * param1;
         this.§_-6D§.rotation.y += this.§_-A7§.y * param1;
         this.§_-6D§.rotation.z += this.§_-A7§.z * param1;
         this.§_-6D§.velocity.x *= §_-2p§;
         this.§_-6D§.velocity.y *= §_-2p§;
         this.§_-6D§.velocity.z *= §_-2p§;
         this.§_-6D§.rotation.x *= §_-Mn§;
         this.§_-6D§.rotation.y *= §_-Mn§;
         this.§_-6D§.rotation.z *= §_-Mn§;
      }
      
      internal function §_-4F§(param1:Number) : void
      {
         this.§_-6D§.pos.x += this.§_-6D§.velocity.x * param1;
         this.§_-6D§.pos.y += this.§_-6D§.velocity.y * param1;
         this.§_-6D§.pos.z += this.§_-6D§.velocity.z * param1;
         this.§_-6D§.orientation.§_-4Q§(this.§_-6D§.rotation,param1);
      }
   }
}

