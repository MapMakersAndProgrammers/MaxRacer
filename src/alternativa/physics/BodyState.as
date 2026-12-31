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
      
      public function copy(state:BodyState) : void
      {
         this.pos.copy(state.pos);
         this.orientation.copy(state.orientation);
         this.velocity.copy(state.velocity);
         this.rotation.copy(state.rotation);
      }
   }
}

