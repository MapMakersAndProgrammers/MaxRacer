package §_-64§
{
   import alternativa.math.Vector3;
   
   public class §_-HX§
   {
      
      public var body1:Body;
      
      public var body2:Body;
      
      public var §_-8w§:Number;
      
      public var friction:Number;
      
      public var §_-4c§:Vector3 = new Vector3();
      
      public var §_-BR§:Vector.<§_-I4§>;
      
      public var §_-0Q§:int;
      
      public var §_-Ar§:Number = 0;
      
      public var §_-Jl§:Boolean;
      
      public var next:§_-HX§;
      
      public var index:int;
      
      private const §_-5X§:int = 8;
      
      public function §_-HX§(param1:int)
      {
         this.§_-BR§ = new Vector.<§_-I4§>(this.§_-5X§,true);
         super();
         this.index = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this.§_-5X§)
         {
            this.§_-BR§[_loc2_] = new §_-I4§();
            _loc2_++;
         }
      }
   }
}

