package alternativa.physics.collision.colliders
{
   import alternativa.physics.collision.primitives.CollisionSphere;
   import alternativa.physics.Contact;
   import alternativa.physics.ContactPoint;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.ICollider;
   
   public class SphereSphereCollider implements ICollider
   {
      
      private var p1:Vector3 = new Vector3();
      
      private var p2:Vector3 = new Vector3();
      
      public function SphereSphereCollider()
      {
         super();
      }
      
      public function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:Contact) : Boolean
      {
         var _loc4_:CollisionSphere = null;
         var _loc5_:CollisionSphere = null;
         var _loc8_:Number = NaN;
         if(param1.body != null)
         {
            _loc4_ = param1 as CollisionSphere;
            _loc5_ = param2 as CollisionSphere;
         }
         else
         {
            _loc4_ = param2 as CollisionSphere;
            _loc5_ = param1 as CollisionSphere;
         }
         _loc4_.transform.getAxis(3,this.p1);
         _loc5_.transform.getAxis(3,this.p2);
         var _loc6_:Number = this.p1.x - this.p2.x;
         var _loc7_:Number = this.p1.y - this.p2.y;
         _loc8_ = this.p1.z - this.p2.z;
         var _loc9_:Number = _loc6_ * _loc6_ + _loc7_ * _loc7_ + _loc8_ * _loc8_;
         var _loc10_:Number = _loc4_.r + _loc5_.r;
         if(_loc9_ > _loc10_ * _loc10_)
         {
            return false;
         }
         _loc9_ = Math.sqrt(_loc9_);
         _loc6_ /= _loc9_;
         _loc7_ /= _loc9_;
         _loc8_ /= _loc9_;
         param3.body1 = _loc4_.body;
         param3.body2 = _loc5_.body;
         param3.§_-4c§.x = _loc6_;
         param3.§_-4c§.y = _loc7_;
         param3.§_-4c§.z = _loc8_;
         param3.§_-0Q§ = 1;
         var _loc11_:ContactPoint = param3.§_-BR§[0];
         _loc11_.penetration = _loc10_ - _loc9_;
         _loc11_.pos.x = this.p1.x - _loc6_ * _loc4_.r;
         _loc11_.pos.y = this.p1.y - _loc7_ * _loc4_.r;
         _loc11_.pos.z = this.p1.z - _loc8_ * _loc4_.r;
         _loc11_.r1.diff(_loc11_.pos,this.p1);
         _loc11_.r2.diff(_loc11_.pos,this.p2);
         return true;
      }
      
      public function haveCollision(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean
      {
         return false;
      }
   }
}

