package alternativa.physics
{
   public class BodyListItem
   {
      
      private static var §_-EQ§:BodyListItem;
      
      public var body:Body;
      
      public var next:BodyListItem;
      
      public var §_-0Y§:BodyListItem;
      
      public function BodyListItem(param1:Body)
      {
         super();
         this.body = param1;
      }
      
      public static function §_-9-§(param1:Body) : BodyListItem
      {
         var _loc2_:BodyListItem = null;
         if(§_-EQ§ == null)
         {
            _loc2_ = new BodyListItem(param1);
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
         var _loc1_:BodyListItem = §_-EQ§;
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

