package §_-64§
{
   import §_-8r§.§_-4W§;
   import §_-8r§.§_-H9§;
   
   public class §_-6M§
   {
      
      public var pos:§_-H9§ = new §_-H9§();
      
      public var orientation:§_-4W§ = new §_-4W§();
      
      public var velocity:§_-H9§ = new §_-H9§();
      
      public var rotation:§_-H9§ = new §_-H9§();
      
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

