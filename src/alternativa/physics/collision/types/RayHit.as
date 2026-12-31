package alternativa.physics.collision.types
{
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class RayHit
   {
      
      public var primitive:CollisionPrimitive;
      
      public var pos:Vector3 = new Vector3();
      
      public var normal:Vector3 = new Vector3();
      
      public var t:Number = 0;
      
      public function RayHit()
      {
         super();
      }
      
      public function copy(source:RayHit) : void
      {
         this.primitive = source.primitive;
         this.pos.copy(source.pos);
         this.normal.copy(source.normal);
         this.t = source.t;
      }
   }
}

