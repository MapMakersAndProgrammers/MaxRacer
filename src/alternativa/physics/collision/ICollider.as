package alternativa.physics.collision
{
   import §_-64§.§_-HX§;
   
   public interface ICollider
   {
      
      function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:§_-HX§) : Boolean;
      
      function haveCollision(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean;
   }
}

