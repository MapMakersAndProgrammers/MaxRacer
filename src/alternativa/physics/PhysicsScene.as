package alternativa.physics
{
   import alternativa.math.Matrix3;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.KdTreeCollisionDetector;
   import alternativa.physics.collision.ICollisionDetector;
   import alternativa.physics.constraints.Constraint;
   
   public class PhysicsScene
   {
      
      private static var §_-JE§:int;
      
      public const §_-7H§:int = 1000;
      
      public var §_-1M§:int = 10;
      
      public var §_-FK§:Number = 0.1;
      
      public var §_-M0§:Number = 0.5;
      
      public var §_-F9§:int = 5;
      
      public var §_-MW§:int = 5;
      
      public var §_-4T§:Boolean = false;
      
      public var §_-Fg§:int = 10;
      
      public var §_-Bf§:Number = 1;
      
      public var §_-Fp§:Number = 0.01;
      
      public var §_-ET§:Vector3 = new Vector3(0,0,-9.8);
      
      public var _gravityMagnitude:Number = 9.8;
      
      public var collisionDetector:ICollisionDetector;
      
      public var §_-Ef§:BodyList = new BodyList();
      
      public var §_-31§:Contact;
      
      public var §_-Kj§:Vector.<Constraint> = new Vector.<Constraint>();
      
      public var §_-7Y§:int;
      
      public var §_-Hc§:int;
      
      public var time:int;
      
      private var §_-EN§:Contact;
      
      private var §_-Oe§:Vector3 = new Vector3();
      
      private var §_-4§:Vector3 = new Vector3();
      
      public function PhysicsScene()
      {
         super();
         this.§_-31§ = new Contact(0);
         var _loc1_:Contact = this.§_-31§;
         var _loc2_:int = 1;
         while(_loc2_ < this.§_-7H§)
         {
            _loc1_.next = new Contact(_loc2_);
            _loc1_ = _loc1_.next;
            _loc2_++;
         }
         this.collisionDetector = new KdTreeCollisionDetector();
      }
      
      public function get §_-I8§() : Vector3
      {
         return this.§_-ET§.clone();
      }
      
      public function set §_-I8§(param1:Vector3) : void
      {
         this.§_-ET§.copy(param1);
         this._gravityMagnitude = this.§_-ET§.length();
      }
      
      public function §_-Fk§(param1:Body) : void
      {
         param1.id = §_-JE§++;
         param1.§_-5t§ = this;
         this.§_-Ef§.append(param1);
      }
      
      public function §_-3x§(param1:Body) : void
      {
         if(this.§_-Ef§.§_-Be§(param1))
         {
            param1.§_-5t§ = null;
         }
      }
      
      public function §_-0J§(param1:Constraint) : void
      {
         this.§_-Kj§[this.§_-7Y§++] = param1;
         param1.§_-5t§ = this;
      }
      
      public function §_-3n§(param1:Constraint) : Boolean
      {
         var _loc2_:int = this.§_-Kj§.indexOf(param1);
         if(_loc2_ < 0)
         {
            return false;
         }
         this.§_-Kj§.splice(_loc2_,1);
         --this.§_-7Y§;
         param1.§_-5t§ = null;
         return true;
      }
      
      private function §_-6m§(param1:Number) : void
      {
         var _loc3_:Body = null;
         var _loc2_:BodyListItem = this.§_-Ef§.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.body;
            _loc3_.beforePhysicsStep(param1);
            _loc3_.§_-9O§();
            if(_loc3_.§_-1c§ && _loc3_.§_-HJ§ && !_loc3_.§_-87§)
            {
               _loc3_.§_-Kk§.x += this.§_-ET§.x;
               _loc3_.§_-Kk§.y += this.§_-ET§.y;
               _loc3_.§_-Kk§.z += this.§_-ET§.z;
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      private function §_-7r§(param1:Number) : void
      {
         var _loc4_:Body = null;
         var _loc5_:Body = null;
         var _loc6_:Body = null;
         var _loc7_:int = 0;
         var _loc8_:ContactPoint = null;
         var _loc9_:Vector3 = null;
         var _loc2_:BodyListItem = this.§_-Ef§.head;
         while(_loc2_ != null)
         {
            _loc4_ = _loc2_.body;
            if(!_loc4_.§_-87§)
            {
               _loc4_.§_-F0§ = 0;
               _loc4_.§_-NS§();
               if(this.§_-4T§)
               {
                  _loc4_.§_-DT§(param1);
                  _loc4_.§_-4F§(param1);
               }
               _loc4_.§_-AI§();
            }
            _loc2_ = _loc2_.next;
         }
         this.§_-EN§ = this.collisionDetector.§_-E6§(this.§_-31§);
         var _loc3_:Contact = this.§_-31§;
         while(_loc3_ != this.§_-EN§)
         {
            _loc5_ = _loc3_.body1;
            _loc6_ = _loc3_.body2;
            _loc7_ = 0;
            while(_loc7_ < _loc3_.§_-0Q§)
            {
               _loc8_ = _loc3_.§_-BR§[_loc7_];
               _loc9_ = _loc5_.§_-6D§.pos;
               _loc8_.r1.x = _loc8_.pos.x - _loc9_.x;
               _loc8_.r1.y = _loc8_.pos.y - _loc9_.y;
               _loc8_.r1.z = _loc8_.pos.z - _loc9_.z;
               if(_loc6_ != null)
               {
                  _loc9_ = _loc6_.§_-6D§.pos;
                  _loc8_.r2.x = _loc8_.pos.x - _loc9_.x;
                  _loc8_.r2.y = _loc8_.pos.y - _loc9_.y;
                  _loc8_.r2.z = _loc8_.pos.z - _loc9_.z;
               }
               _loc7_++;
            }
            _loc3_ = _loc3_.next;
         }
         if(this.§_-4T§)
         {
            _loc2_ = this.§_-Ef§.head;
            while(_loc2_ != null)
            {
               _loc4_ = _loc2_.body;
               if(!_loc4_.§_-87§)
               {
                  _loc4_.§_-6S§();
                  _loc4_.§_-AI§();
               }
               _loc2_ = _loc2_.next;
            }
         }
      }
      
      private function §_-7p§(param1:Number) : void
      {
         var _loc4_:Body = null;
         var _loc5_:Body = null;
         var _loc6_:int = 0;
         var _loc7_:ContactPoint = null;
         var _loc8_:Constraint = null;
         var _loc2_:Contact = this.§_-31§;
         while(_loc2_ != this.§_-EN§)
         {
            _loc4_ = _loc2_.body1;
            _loc5_ = _loc2_.body2;
            if(_loc4_.§_-87§)
            {
               _loc4_.§_-87§ = false;
               _loc4_.§_-8u§ = 0;
            }
            if(_loc5_ != null && _loc5_.§_-87§)
            {
               _loc5_.§_-87§ = false;
               _loc5_.§_-8u§ = 0;
            }
            _loc2_.§_-8w§ = _loc4_.material.§_-8w§;
            if(_loc5_ != null && _loc5_.material.§_-8w§ < _loc2_.§_-8w§)
            {
               _loc2_.§_-8w§ = _loc5_.material.§_-8w§;
            }
            _loc2_.friction = _loc4_.material.friction;
            if(_loc5_ != null && _loc5_.material.friction < _loc2_.friction)
            {
               _loc2_.friction = _loc5_.material.friction;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc2_.§_-0Q§)
            {
               _loc7_ = _loc2_.§_-BR§[_loc6_];
               _loc7_.§_-2K§ = 0;
               _loc7_.§_-9d§ = 0;
               if(_loc4_.§_-HJ§)
               {
                  _loc7_.angularInertia1 = this.§_-4§.cross2(_loc7_.r1,_loc2_.§_-4c§).transform3(_loc4_.§_-MP§).§_-CH§(_loc7_.r1).§_-MS§(_loc2_.§_-4c§);
                  _loc7_.§_-9d§ += _loc4_.§_-Fq§ + _loc7_.angularInertia1;
               }
               if(_loc5_ != null && _loc5_.§_-HJ§)
               {
                  _loc7_.angularInertia2 = this.§_-4§.cross2(_loc7_.r2,_loc2_.§_-4c§).transform3(_loc5_.§_-MP§).§_-CH§(_loc7_.r2).§_-MS§(_loc2_.§_-4c§);
                  _loc7_.§_-9d§ += _loc5_.§_-Fq§ + _loc7_.angularInertia2;
               }
               this.§_-N9§(_loc4_,_loc5_,_loc7_,this.§_-4§);
               _loc7_.§_-7s§ = this.§_-4§.§_-MS§(_loc2_.§_-4c§);
               if(_loc7_.§_-7s§ < 0)
               {
                  _loc7_.§_-7s§ = -_loc2_.§_-8w§ * _loc7_.§_-7s§;
               }
               _loc7_.§_-9G§ = _loc7_.penetration > this.§_-FK§ ? (_loc7_.penetration - this.§_-FK§) / (this.§_-1M§ * param1) : 0;
               if(_loc7_.§_-9G§ > this.§_-M0§)
               {
                  _loc7_.§_-9G§ = this.§_-M0§;
               }
               _loc6_++;
            }
            _loc2_ = _loc2_.next;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.§_-7Y§)
         {
            _loc8_ = this.§_-Kj§[_loc3_];
            _loc8_.§_-6p§(param1);
            _loc3_++;
         }
      }
      
      private function §_-Ht§(param1:Number, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc7_:Contact = null;
         var _loc8_:Constraint = null;
         var _loc3_:int = param2 ? this.§_-MW§ : this.§_-F9§;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = !_loc5_;
            _loc7_ = this.§_-31§;
            while(_loc7_ != this.§_-EN§)
            {
               this.§_-1k§(_loc7_,param2,_loc5_);
               _loc7_ = _loc7_.next;
            }
            _loc4_ = 0;
            while(_loc4_ < this.§_-7Y§)
            {
               _loc8_ = this.§_-Kj§[_loc4_];
               _loc8_.§_-NQ§(param1);
               _loc4_++;
            }
            _loc6_++;
         }
      }
      
      private function §_-1k§(param1:Contact, param2:Boolean, param3:Boolean) : void
      {
         var _loc7_:* = 0;
         var _loc4_:Body = param1.body1;
         var _loc5_:Body = param1.body2;
         var _loc6_:Vector3 = param1.§_-4c§;
         if(param3)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.§_-0Q§)
            {
               this.§_-G7§(_loc7_,_loc4_,_loc5_,param1,_loc6_,param2);
               _loc7_++;
            }
         }
         else
         {
            _loc7_ = int(param1.§_-0Q§ - 1);
            while(_loc7_ >= 0)
            {
               this.§_-G7§(_loc7_,_loc4_,_loc5_,param1,_loc6_,param2);
               _loc7_--;
            }
         }
      }
      
      private function §_-G7§(param1:int, param2:Body, param3:Body, param4:Contact, param5:Vector3, param6:Boolean) : void
      {
         var _loc18_:Vector3 = null;
         var _loc19_:Matrix3 = null;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc7_:ContactPoint = param4.§_-BR§[param1];
         if(!param6)
         {
            _loc7_.§_-Jl§ = true;
         }
         var _loc8_:Number = 0;
         this.§_-N9§(param2,param3,_loc7_,this.§_-4§);
         var _loc9_:Vector3 = param4.§_-4c§;
         var _loc10_:Number = this.§_-4§.x * _loc9_.x + this.§_-4§.y * _loc9_.y + this.§_-4§.z * _loc9_.z;
         if(param6)
         {
            _loc25_ = _loc7_.§_-9G§;
            if(_loc10_ < _loc25_)
            {
               _loc7_.§_-Jl§ = false;
            }
            else if(_loc7_.§_-Jl§)
            {
               return;
            }
            _loc8_ = _loc25_;
         }
         else
         {
            _loc8_ = _loc7_.§_-7s§;
         }
         var _loc11_:Number = _loc8_ - _loc10_;
         var _loc12_:Number = _loc11_ / _loc7_.§_-9d§;
         var _loc13_:Number = _loc7_.§_-2K§ + _loc12_;
         if(_loc13_ < 0)
         {
            _loc13_ = 0;
         }
         var _loc14_:Number = _loc13_ - _loc7_.§_-2K§;
         _loc7_.§_-2K§ = _loc13_;
         if(param2.§_-HJ§)
         {
            param2.§_-Ee§(_loc7_.r1,param5,_loc14_);
         }
         if(param3 != null && param3.§_-HJ§)
         {
            param3.§_-Ee§(_loc7_.r2,param5,-_loc14_);
         }
         this.§_-N9§(param2,param3,_loc7_,this.§_-4§);
         var _loc15_:Number = 0;
         var _loc16_:Number = this.§_-4§.x * _loc9_.x + this.§_-4§.y * _loc9_.y + this.§_-4§.z * _loc9_.z;
         this.§_-4§.x -= _loc16_ * _loc9_.x;
         this.§_-4§.y -= _loc16_ * _loc9_.y;
         this.§_-4§.z -= _loc16_ * _loc9_.z;
         var _loc17_:Number = this.§_-4§.length();
         if(_loc17_ < 0.001)
         {
            return;
         }
         this.§_-Oe§.x = -this.§_-4§.x;
         this.§_-Oe§.y = -this.§_-4§.y;
         this.§_-Oe§.z = -this.§_-4§.z;
         this.§_-Oe§.normalize();
         if(param2.§_-HJ§)
         {
            _loc18_ = _loc7_.r1;
            _loc19_ = param2.§_-MP§;
            this.§_-4§.x = _loc18_.y * this.§_-Oe§.z - _loc18_.z * this.§_-Oe§.y;
            this.§_-4§.y = _loc18_.z * this.§_-Oe§.x - _loc18_.x * this.§_-Oe§.z;
            this.§_-4§.z = _loc18_.x * this.§_-Oe§.y - _loc18_.y * this.§_-Oe§.x;
            _loc20_ = _loc19_.a * this.§_-4§.x + _loc19_.b * this.§_-4§.y + _loc19_.c * this.§_-4§.z;
            _loc21_ = _loc19_.e * this.§_-4§.x + _loc19_.f * this.§_-4§.y + _loc19_.g * this.§_-4§.z;
            _loc22_ = _loc19_.i * this.§_-4§.x + _loc19_.j * this.§_-4§.y + _loc19_.k * this.§_-4§.z;
            this.§_-4§.x = _loc21_ * _loc18_.z - _loc22_ * _loc18_.y;
            this.§_-4§.y = _loc22_ * _loc18_.x - _loc20_ * _loc18_.z;
            this.§_-4§.z = _loc20_ * _loc18_.y - _loc21_ * _loc18_.x;
            _loc15_ += param2.§_-Fq§ + this.§_-4§.x * this.§_-Oe§.x + this.§_-4§.y * this.§_-Oe§.y + this.§_-4§.z * this.§_-Oe§.z;
         }
         if(param3 != null && param3.§_-HJ§)
         {
            _loc18_ = _loc7_.r2;
            _loc19_ = param3.§_-MP§;
            this.§_-4§.x = _loc18_.y * this.§_-Oe§.z - _loc18_.z * this.§_-Oe§.y;
            this.§_-4§.y = _loc18_.z * this.§_-Oe§.x - _loc18_.x * this.§_-Oe§.z;
            this.§_-4§.z = _loc18_.x * this.§_-Oe§.y - _loc18_.y * this.§_-Oe§.x;
            _loc20_ = _loc19_.a * this.§_-4§.x + _loc19_.b * this.§_-4§.y + _loc19_.c * this.§_-4§.z;
            _loc21_ = _loc19_.e * this.§_-4§.x + _loc19_.f * this.§_-4§.y + _loc19_.g * this.§_-4§.z;
            _loc22_ = _loc19_.i * this.§_-4§.x + _loc19_.j * this.§_-4§.y + _loc19_.k * this.§_-4§.z;
            this.§_-4§.x = _loc21_ * _loc18_.z - _loc22_ * _loc18_.y;
            this.§_-4§.y = _loc22_ * _loc18_.x - _loc20_ * _loc18_.z;
            this.§_-4§.z = _loc20_ * _loc18_.y - _loc21_ * _loc18_.x;
            _loc15_ += param3.§_-Fq§ + this.§_-4§.x * this.§_-Oe§.x + this.§_-4§.y * this.§_-Oe§.y + this.§_-4§.z * this.§_-Oe§.z;
         }
         var _loc23_:Number = _loc17_ / _loc15_;
         var _loc24_:Number = param4.friction * _loc7_.§_-2K§;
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
         if(param2.§_-HJ§)
         {
            param2.§_-Ee§(_loc7_.r1,this.§_-Oe§,_loc23_);
         }
         if(param3 != null && param3.§_-HJ§)
         {
            param3.§_-Ee§(_loc7_.r2,this.§_-Oe§,-_loc23_);
         }
      }
      
      private function §_-N9§(param1:Body, param2:Body, param3:ContactPoint, param4:Vector3) : void
      {
         var _loc5_:Vector3 = param1.§_-6D§.rotation;
         var _loc6_:Vector3 = param3.r1;
         var _loc7_:Number = _loc5_.y * _loc6_.z - _loc5_.z * _loc6_.y;
         var _loc8_:Number = _loc5_.z * _loc6_.x - _loc5_.x * _loc6_.z;
         var _loc9_:Number = _loc5_.x * _loc6_.y - _loc5_.y * _loc6_.x;
         _loc6_ = param1.§_-6D§.velocity;
         param4.x = _loc6_.x + _loc7_;
         param4.y = _loc6_.y + _loc8_;
         param4.z = _loc6_.z + _loc9_;
         if(param2 != null)
         {
            _loc5_ = param2.§_-6D§.rotation;
            _loc6_ = param3.r2;
            _loc7_ = _loc5_.y * _loc6_.z - _loc5_.z * _loc6_.y;
            _loc8_ = _loc5_.z * _loc6_.x - _loc5_.x * _loc6_.z;
            _loc9_ = _loc5_.x * _loc6_.y - _loc5_.y * _loc6_.x;
            _loc6_ = param2.§_-6D§.velocity;
            param4.x -= _loc6_.x + _loc7_;
            param4.y -= _loc6_.y + _loc8_;
            param4.z -= _loc6_.z + _loc9_;
         }
      }
      
      private function §_-Ej§(param1:Number) : void
      {
         var _loc2_:BodyListItem = this.§_-Ef§.head;
         while(_loc2_ != null)
         {
            _loc2_.body.§_-DT§(param1);
            _loc2_ = _loc2_.next;
         }
      }
      
      private function §_-CP§(param1:Number) : void
      {
         var _loc3_:Body = null;
         var _loc2_:BodyListItem = this.§_-Ef§.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.body;
            if(_loc3_.§_-HJ§ && !_loc3_.§_-87§)
            {
               _loc3_.§_-4F§(param1);
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      private function §_-LO§() : void
      {
         var _loc2_:Body = null;
         var _loc1_:BodyListItem = this.§_-Ef§.head;
         while(_loc1_ != null)
         {
            _loc2_ = _loc1_.body;
            _loc2_.§_-6F§();
            _loc2_.§_-AI§();
            if(_loc2_.§_-GS§)
            {
               if(_loc2_.§_-6D§.velocity.length() < this.§_-Bf§ && _loc2_.§_-6D§.rotation.length() < this.§_-Fp§)
               {
                  if(!_loc2_.§_-87§)
                  {
                     ++_loc2_.§_-8u§;
                     if(_loc2_.§_-8u§ >= this.§_-Fg§)
                     {
                        _loc2_.§_-87§ = true;
                     }
                  }
               }
               else
               {
                  _loc2_.§_-8u§ = 0;
                  _loc2_.§_-87§ = false;
               }
            }
            _loc1_ = _loc1_.next;
         }
      }
      
      public function update(param1:int) : void
      {
         ++this.§_-Hc§;
         this.time += param1;
         var _loc2_:Number = 0.001 * param1;
         this.§_-6m§(_loc2_);
         this.§_-7r§(_loc2_);
         this.§_-7p§(_loc2_);
         this.§_-Ht§(_loc2_,false);
         this.§_-Ej§(_loc2_);
         this.§_-Ht§(_loc2_,true);
         this.§_-CP§(_loc2_);
         this.§_-LO§();
      }
   }
}

