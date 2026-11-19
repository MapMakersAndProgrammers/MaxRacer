package alternativa.physics.collision.types
{
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class RayHit
   {
      
      public var primitive:CollisionPrimitive;
      
      public var pos:Vector3 = new Vector3();
      
      public var §_-4c§:Vector3 = new Vector3();
      
      public var t:Number = 0;
      
      public function RayHit()
      {
         super();
      }
      
      public function copy(param1:RayHit) : void
      {
         this.primitive = param1.primitive;
         this.pos.copy(param1.pos);
         this.§_-4c§.copy(param1.§_-4c§);
         this.t = param1.t;
      }
   }
}

