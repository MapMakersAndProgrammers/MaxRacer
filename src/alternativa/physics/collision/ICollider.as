package alternativa.physics.collision
{
   import alternativa.physics.Contact;
   
   public interface ICollider
   {
      
      function getContact(prim1:CollisionPrimitive, prim2:CollisionPrimitive, contact:Contact) : Boolean;
      
      function haveCollision(prim1:CollisionPrimitive, prim2:CollisionPrimitive) : Boolean;
   }
}

