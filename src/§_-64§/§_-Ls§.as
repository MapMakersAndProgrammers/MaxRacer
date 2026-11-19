package §_-64§
{
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class §_-Ls§
   {
      
      private static var §_-EQ§:§_-Ls§;
      
      public var primitive:CollisionPrimitive;
      
      public var next:§_-Ls§;
      
      public var §_-0Y§:§_-Ls§;
      
      public function §_-Ls§(param1:CollisionPrimitive)
      {
         super();
         this.primitive = param1;
      }
      
      public static function §_-9-§(param1:CollisionPrimitive) : §_-Ls§
      {
         var _loc2_:§_-Ls§ = null;
         if(§_-EQ§ == null)
         {
            _loc2_ = new §_-Ls§(param1);
         }
         else
         {
            _loc2_ = §_-EQ§;
            _loc2_.primitive = param1;
            §_-EQ§ = _loc2_.next;
            _loc2_.next = null;
         }
         return _loc2_;
      }
      
      public static function §_-C7§() : void
      {
         var _loc1_:§_-Ls§ = §_-EQ§;
         while(_loc1_ != null)
         {
            §_-EQ§ = _loc1_.next;
            _loc1_.next = null;
            _loc1_ = §_-EQ§;
         }
      }
      
      public function dispose() : void
      {
         this.primitive = null;
         this.§_-0Y§ = null;
         this.next = §_-EQ§;
         §_-EQ§ = this;
      }
   }
}

