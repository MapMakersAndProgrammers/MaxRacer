package alternativa.physics
{
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class CollisionPrimitiveListItem
   {
      
      private static var §_-EQ§:CollisionPrimitiveListItem;
      
      public var primitive:CollisionPrimitive;
      
      public var next:CollisionPrimitiveListItem;
      
      public var §_-0Y§:CollisionPrimitiveListItem;
      
      public function CollisionPrimitiveListItem(param1:CollisionPrimitive)
      {
         super();
         this.primitive = param1;
      }
      
      public static function §_-9-§(param1:CollisionPrimitive) : CollisionPrimitiveListItem
      {
         var _loc2_:CollisionPrimitiveListItem = null;
         if(§_-EQ§ == null)
         {
            _loc2_ = new CollisionPrimitiveListItem(param1);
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
         var _loc1_:CollisionPrimitiveListItem = §_-EQ§;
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

