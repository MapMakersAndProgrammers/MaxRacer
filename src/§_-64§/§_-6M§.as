package §_-64§
{
   import alternativa.math.Quaternion;
   import alternativa.math.Vector3;
   
   public class §_-6M§
   {
      
      public var pos:Vector3 = new Vector3();
      
      public var orientation:Quaternion = new Quaternion();
      
      public var velocity:Vector3 = new Vector3();
      
      public var rotation:Vector3 = new Vector3();
      
      public function §_-6M§()
      {
         super();
      }
      
      public function copy(param1:§_-6M§) : void
      {
         this.pos.copy(param1.pos);
         this.orientation.copy(param1.orientation);
         this.velocity.copy(param1.velocity);
         this.rotation.copy(param1.rotation);
      }
   }
}

