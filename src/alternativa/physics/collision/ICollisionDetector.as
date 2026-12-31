package alternativa.physics.collision
{
   import alternativa.physics.Contact;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.types.RayHit;
   
   public interface ICollisionDetector
   {
      
      function getAllContacts(contacts:Contact) : Contact;
      
      function raycast(origin:Vector3, direction:Vector3, collisionGroup:int, maxTime:Number, predicate:IRayCollisionPredicate, result:RayHit) : Boolean;
      
      function raycastStatic(origin:Vector3, direction:Vector3, collisionGroup:int, maxTime:Number, predicate:IRayCollisionPredicate, result:RayHit) : Boolean;
      
      function getContact(prim1:CollisionPrimitive, prim2:CollisionPrimitive, contact:Contact) : Boolean;
      
      function testCollision(prim1:CollisionPrimitive, prim2:CollisionPrimitive) : Boolean;
   }
}

