package alternativa.physics
{
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class CollisionPrimitiveListItem
   {
      
      private static var poolTop:CollisionPrimitiveListItem;
      
      public var primitive:CollisionPrimitive;
      
      public var next:CollisionPrimitiveListItem;
      
      public var prev:CollisionPrimitiveListItem;
      
      public function CollisionPrimitiveListItem(param1:CollisionPrimitive)
      {
         super();
         this.primitive = param1;
      }
      
      public static function create(param1:CollisionPrimitive) : CollisionPrimitiveListItem
      {
         var _loc2_:CollisionPrimitiveListItem = null;
         if(poolTop == null)
         {
            _loc2_ = new CollisionPrimitiveListItem(param1);
         }
         else
         {
            _loc2_ = poolTop;
            _loc2_.primitive = param1;
            poolTop = _loc2_.next;
            _loc2_.next = null;
         }
         return _loc2_;
      }
      
      public static function clearPool() : void
      {
         var _loc1_:CollisionPrimitiveListItem = poolTop;
         while(_loc1_ != null)
         {
            poolTop = _loc1_.next;
            _loc1_.next = null;
            _loc1_ = poolTop;
         }
      }
      
      public function dispose() : void
      {
         this.primitive = null;
         this.prev = null;
         this.next = poolTop;
         poolTop = this;
      }
   }
}

