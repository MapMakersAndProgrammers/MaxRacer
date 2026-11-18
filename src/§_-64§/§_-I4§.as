package §_-64§
{
   import §_-8r§.§_-H9§;
   
   public class §_-I4§
   {
      
      public var pos:§_-H9§ = new §_-H9§();
      
      public var penetration:Number;
      
      public var feature1:int;
      
      public var feature2:int;
      
      public var §_-7s§:Number;
      
      public var §_-9G§:Number;
      
      public var §_-9d§:Number;
      
      public var angularInertia1:Number;
      
      public var angularInertia2:Number;
      
      public var r1:§_-H9§ = new §_-H9§();
      
      public var r2:§_-H9§ = new §_-H9§();
      
      public var §_-2K§:Number;
      
      public var §_-Jl§:Boolean;
      
      public function §_-I4§()
      {
         super();
      }
      
      public function copyFrom(param1:§_-I4§) : void
      {
         this.pos.copy(param1.pos);
         this.penetration = param1.penetration;
         this.feature1 = param1.feature1;
         this.feature2 = param1.feature2;
         this.r1.copy(param1.r1);
         this.r2.copy(param1.r2);
      }
   }
}

