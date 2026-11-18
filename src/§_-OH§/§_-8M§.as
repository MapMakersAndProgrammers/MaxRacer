package §_-OH§
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class §_-8M§ extends §_-G4§
   {
      
      alternativa3d var §_-L7§:Number = 0;
      
      alternativa3d var next:§_-8M§;
      
      public function §_-8M§()
      {
         super();
      }
      
      override alternativa3d function get nextKeyFrame() : §_-G4§
      {
         return this.next;
      }
      
      public function final(param1:§_-8M§, param2:§_-8M§, param3:Number) : void
      {
         this.§_-L7§ = (1 - param3) * param1.§_-L7§ + param3 * param2.§_-L7§;
      }
      
      override public function get value() : Object
      {
         return this.§_-L7§;
      }
      
      override public function set value(param1:Object) : void
      {
         this.§_-L7§ = Number(param1);
      }
      
      override alternativa3d function set nextKeyFrame(param1:§_-G4§) : void
      {
         this.next = §_-8M§(param1);
      }
   }
}

