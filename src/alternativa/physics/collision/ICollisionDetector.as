package alternativa.physics.collision
{
   import §_-64§.§_-HX§;
   import alternativa.math.Vector3;
   import §_-F7§.§_-Bk§;
   
   public interface ICollisionDetector
   {
      
      function §_-E6§(param1:§_-HX§) : §_-HX§;
      
      function raycast(param1:Vector3, param2:Vector3, param3:int, param4:Number, param5:§_-7c§, param6:§_-Bk§) : Boolean;
      
      function §_-IW§(param1:Vector3, param2:Vector3, param3:int, param4:Number, param5:§_-7c§, param6:§_-Bk§) : Boolean;
      
      function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:§_-HX§) : Boolean;
      
      function §_-2J§(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean;
   }
}

