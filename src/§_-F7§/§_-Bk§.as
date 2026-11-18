package §_-F7§
{
   import §_-8r§.§_-H9§;
   import §_-C4§.§_-3N§;
   
   public class §_-Bk§
   {
      
      public var primitive:§_-3N§;
      
      public var pos:§_-H9§ = new §_-H9§();
      
      public var §_-4c§:§_-H9§ = new §_-H9§();
      
      public var t:Number = 0;
      
      public function §_-Bk§()
      {
         super();
      }
      
      public function copy(param1:§_-Bk§) : void
      {
         this.primitive = param1.primitive;
         this.pos.copy(param1.pos);
         this.§_-4c§.copy(param1.§_-4c§);
         this.t = param1.t;
      }
   }
}

