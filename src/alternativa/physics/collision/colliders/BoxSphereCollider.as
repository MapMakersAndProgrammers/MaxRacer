package alternativa.physics.collision.colliders
{
   import alternativa.physics.collision.primitives.CollisionBox;
   import alternativa.physics.collision.primitives.CollisionSphere;
   import alternativa.physics.Contact;
   import alternativa.physics.ContactPoint;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.ICollider;
   
   public class BoxSphereCollider implements ICollider
   {
      
      private var §_-70§:Vector3 = new Vector3();
      
      private var §_-Cn§:Vector3 = new Vector3();
      
      private var §_-JT§:Vector3 = new Vector3();
      
      private var §_-2r§:Vector3 = new Vector3();
      
      public function BoxSphereCollider()
      {
         super();
      }
      
      public function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:Contact) : Boolean
      {
         var _loc5_:CollisionBox = null;
         var _loc4_:CollisionSphere = param1 as CollisionSphere;
         if(_loc4_ == null)
         {
            _loc4_ = param2 as CollisionSphere;
            _loc5_ = param1 as CollisionBox;
         }
         else
         {
            _loc5_ = param2 as CollisionBox;
         }
         _loc4_.transform.getAxis(3,this.§_-2r§);
         _loc5_.transform.getAxis(3,this.§_-JT§);
         _loc5_.transform.transformPointTransposed(this.§_-2r§,this.§_-70§);
         var _loc6_:Vector3 = _loc5_.§_-3D§;
         var _loc7_:Number = _loc6_.x + _loc4_.r;
         var _loc8_:Number = _loc6_.y + _loc4_.r;
         var _loc9_:Number = _loc6_.z + _loc4_.r;
         if(this.§_-70§.x > _loc7_ || this.§_-70§.x < -_loc7_ || this.§_-70§.y > _loc8_ || this.§_-70§.y < -_loc8_ || this.§_-70§.z > _loc9_ || this.§_-70§.z < -_loc9_)
         {
            return false;
         }
         if(this.§_-70§.x > _loc6_.x)
         {
            this.§_-Cn§.x = _loc6_.x;
         }
         else if(this.§_-70§.x < -_loc6_.x)
         {
            this.§_-Cn§.x = -_loc6_.x;
         }
         else
         {
            this.§_-Cn§.x = this.§_-70§.x;
         }
         if(this.§_-70§.y > _loc6_.y)
         {
            this.§_-Cn§.y = _loc6_.y;
         }
         else if(this.§_-70§.y < -_loc6_.y)
         {
            this.§_-Cn§.y = -_loc6_.y;
         }
         else
         {
            this.§_-Cn§.y = this.§_-70§.y;
         }
         if(this.§_-70§.z > _loc6_.z)
         {
            this.§_-Cn§.z = _loc6_.z;
         }
         else if(this.§_-70§.z < -_loc6_.z)
         {
            this.§_-Cn§.z = -_loc6_.z;
         }
         else
         {
            this.§_-Cn§.z = this.§_-70§.z;
         }
         var _loc10_:Number = this.§_-70§.subtract(this.§_-Cn§).lengthSqr();
         if(_loc10_ > _loc4_.r * _loc4_.r)
         {
            return false;
         }
         param3.body1 = _loc4_.body;
         param3.body2 = _loc5_.body;
         param3.normal.copy(this.§_-Cn§).transform4(_loc5_.transform).subtract(this.§_-2r§).normalize().reverse();
         param3.pcount = 1;
         var _loc11_:ContactPoint = param3.points[0];
         _loc11_.penetration = _loc4_.r - Math.sqrt(_loc10_);
         _loc11_.pos.copy(param3.normal).scale(-_loc4_.r).add(this.§_-2r§);
         _loc11_.r1.diff(_loc11_.pos,this.§_-2r§);
         _loc11_.r2.diff(_loc11_.pos,this.§_-JT§);
         return true;
      }
      
      public function haveCollision(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean
      {
         var _loc4_:CollisionBox = null;
         var _loc3_:CollisionSphere = param1 as CollisionSphere;
         if(_loc3_ == null)
         {
            _loc3_ = param2 as CollisionSphere;
            _loc4_ = param1 as CollisionBox;
         }
         else
         {
            _loc4_ = param2 as CollisionBox;
         }
         _loc3_.transform.getAxis(3,this.§_-2r§);
         _loc4_.transform.getAxis(3,this.§_-JT§);
         _loc4_.transform.transformPointTransposed(this.§_-2r§,this.§_-70§);
         var _loc5_:Vector3 = _loc4_.§_-3D§;
         var _loc6_:Number = _loc5_.x + _loc3_.r;
         var _loc7_:Number = _loc5_.y + _loc3_.r;
         var _loc8_:Number = _loc5_.z + _loc3_.r;
         if(this.§_-70§.x > _loc6_ || this.§_-70§.x < -_loc6_ || this.§_-70§.y > _loc7_ || this.§_-70§.y < -_loc7_ || this.§_-70§.z > _loc8_ || this.§_-70§.z < -_loc8_)
         {
            return false;
         }
         if(this.§_-70§.x > _loc5_.x)
         {
            this.§_-Cn§.x = _loc5_.x;
         }
         else if(this.§_-70§.x < -_loc5_.x)
         {
            this.§_-Cn§.x = -_loc5_.x;
         }
         else
         {
            this.§_-Cn§.x = this.§_-70§.x;
         }
         if(this.§_-70§.y > _loc5_.y)
         {
            this.§_-Cn§.y = _loc5_.y;
         }
         else if(this.§_-70§.y < -_loc5_.y)
         {
            this.§_-Cn§.y = -_loc5_.y;
         }
         else
         {
            this.§_-Cn§.y = this.§_-70§.y;
         }
         if(this.§_-70§.z > _loc5_.z)
         {
            this.§_-Cn§.z = _loc5_.z;
         }
         else if(this.§_-70§.z < -_loc5_.z)
         {
            this.§_-Cn§.z = -_loc5_.z;
         }
         else
         {
            this.§_-Cn§.z = this.§_-70§.z;
         }
         var _loc9_:Number = this.§_-70§.subtract(this.§_-Cn§).lengthSqr();
         return _loc9_ <= _loc3_.r * _loc3_.r;
      }
   }
}

