package §_-64§
{
   public class §_-3F§
   {
      
      private static var §_-EQ§:§_-3F§;
      
      public var body:Body;
      
      public var next:§_-3F§;
      
      public var §_-0Y§:§_-3F§;
      
      public function §_-3F§(param1:Body)
      {
         super();
         this.body = param1;
      }
      
      public static function §_-9-§(param1:Body) : §_-3F§
      {
         var _loc2_:§_-3F§ = null;
         if(§_-EQ§ == null)
         {
            _loc2_ = new §_-3F§(param1);
         }
         else
         {
            _loc2_ = §_-EQ§;
            §_-EQ§ = _loc2_.next;
            _loc2_.next = null;
            _loc2_.body = param1;
         }
         return _loc2_;
      }
      
      public static function §_-C7§() : void
      {
         var _loc1_:§_-3F§ = §_-EQ§;
         while(_loc1_ != null)
         {
            §_-EQ§ = _loc1_.next;
            _loc1_.next = null;
            _loc1_ = §_-EQ§;
         }
      }
      
      public function dispose() : void
      {
         this.body = null;
         this.§_-0Y§ = null;
         this.next = §_-EQ§;
         §_-EQ§ = this;
      }
   }
}

