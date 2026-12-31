package alternativa.physics
{
   import alternativa.math.Quaternion;
   import alternativa.math.Vector3;
   
   public class BodyState
   {
      
      public var pos:Vector3 = new Vector3();
      
      public var orientation:Quaternion = new Quaternion();
      
      public var velocity:Vector3 = new Vector3();
      
      public var rotation:Vector3 = new Vector3();
      
      public function BodyState()
      {
         super();
      }
      
      public function copy(param1:BodyState) : void
      {
         this.pos.copy(param1.pos);
         this.orientation.copy(param1.orientation);
         this.velocity.copy(param1.velocity);
         this.rotation.copy(param1.rotation);
      }
   }
}

