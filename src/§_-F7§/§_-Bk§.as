package §_-F7§
{
   import alternativa.math.Vector3;
   import §_-C4§.§_-3N§;
   
   public class §_-Bk§
   {
      
      public var primitive:§_-3N§;
      
      public var pos:Vector3 = new Vector3();
      
      public var §_-4c§:Vector3 = new Vector3();
      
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

