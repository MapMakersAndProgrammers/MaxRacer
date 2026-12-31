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
      
      private var center:Vector3 = new Vector3();
      
      private var closestPt:Vector3 = new Vector3();
      
      private var bPos:Vector3 = new Vector3();
      
      private var sPos:Vector3 = new Vector3();
      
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
         _loc4_.transform.getAxis(3,this.sPos);
         _loc5_.transform.getAxis(3,this.bPos);
         _loc5_.transform.transformPointTransposed(this.sPos,this.center);
         var _loc6_:Vector3 = _loc5_.hs;
         var _loc7_:Number = _loc6_.x + _loc4_.r;
         var _loc8_:Number = _loc6_.y + _loc4_.r;
         var _loc9_:Number = _loc6_.z + _loc4_.r;
         if(this.center.x > _loc7_ || this.center.x < -_loc7_ || this.center.y > _loc8_ || this.center.y < -_loc8_ || this.center.z > _loc9_ || this.center.z < -_loc9_)
         {
            return false;
         }
         if(this.center.x > _loc6_.x)
         {
            this.closestPt.x = _loc6_.x;
         }
         else if(this.center.x < -_loc6_.x)
         {
            this.closestPt.x = -_loc6_.x;
         }
         else
         {
            this.closestPt.x = this.center.x;
         }
         if(this.center.y > _loc6_.y)
         {
            this.closestPt.y = _loc6_.y;
         }
         else if(this.center.y < -_loc6_.y)
         {
            this.closestPt.y = -_loc6_.y;
         }
         else
         {
            this.closestPt.y = this.center.y;
         }
         if(this.center.z > _loc6_.z)
         {
            this.closestPt.z = _loc6_.z;
         }
         else if(this.center.z < -_loc6_.z)
         {
            this.closestPt.z = -_loc6_.z;
         }
         else
         {
            this.closestPt.z = this.center.z;
         }
         var _loc10_:Number = this.center.subtract(this.closestPt).lengthSqr();
         if(_loc10_ > _loc4_.r * _loc4_.r)
         {
            return false;
         }
         param3.body1 = _loc4_.body;
         param3.body2 = _loc5_.body;
         param3.normal.copy(this.closestPt).transform4(_loc5_.transform).subtract(this.sPos).normalize().reverse();
         param3.pcount = 1;
         var _loc11_:ContactPoint = param3.points[0];
         _loc11_.penetration = _loc4_.r - Math.sqrt(_loc10_);
         _loc11_.pos.copy(param3.normal).scale(-_loc4_.r).add(this.sPos);
         _loc11_.r1.diff(_loc11_.pos,this.sPos);
         _loc11_.r2.diff(_loc11_.pos,this.bPos);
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
         _loc3_.transform.getAxis(3,this.sPos);
         _loc4_.transform.getAxis(3,this.bPos);
         _loc4_.transform.transformPointTransposed(this.sPos,this.center);
         var _loc5_:Vector3 = _loc4_.hs;
         var _loc6_:Number = _loc5_.x + _loc3_.r;
         var _loc7_:Number = _loc5_.y + _loc3_.r;
         var _loc8_:Number = _loc5_.z + _loc3_.r;
         if(this.center.x > _loc6_ || this.center.x < -_loc6_ || this.center.y > _loc7_ || this.center.y < -_loc7_ || this.center.z > _loc8_ || this.center.z < -_loc8_)
         {
            return false;
         }
         if(this.center.x > _loc5_.x)
         {
            this.closestPt.x = _loc5_.x;
         }
         else if(this.center.x < -_loc5_.x)
         {
            this.closestPt.x = -_loc5_.x;
         }
         else
         {
            this.closestPt.x = this.center.x;
         }
         if(this.center.y > _loc5_.y)
         {
            this.closestPt.y = _loc5_.y;
         }
         else if(this.center.y < -_loc5_.y)
         {
            this.closestPt.y = -_loc5_.y;
         }
         else
         {
            this.closestPt.y = this.center.y;
         }
         if(this.center.z > _loc5_.z)
         {
            this.closestPt.z = _loc5_.z;
         }
         else if(this.center.z < -_loc5_.z)
         {
            this.closestPt.z = -_loc5_.z;
         }
         else
         {
            this.closestPt.z = this.center.z;
         }
         var _loc9_:Number = this.center.subtract(this.closestPt).lengthSqr();
         return _loc9_ <= _loc3_.r * _loc3_.r;
      }
   }
}

