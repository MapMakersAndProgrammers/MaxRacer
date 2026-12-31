package alternativa.physics
{
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class CollisionPrimitiveList
   {
      
      public var head:CollisionPrimitiveListItem;
      
      public var §_-I7§:CollisionPrimitiveListItem;
      
      public var §_-6K§:int;
      
      public function CollisionPrimitiveList()
      {
         super();
      }
      
      public function append(param1:CollisionPrimitive) : void
      {
         var _loc2_:CollisionPrimitiveListItem = CollisionPrimitiveListItem.§_-9-§(param1);
         if(this.head == null)
         {
            this.head = this.§_-I7§ = _loc2_;
         }
         else
         {
            this.§_-I7§.next = _loc2_;
            _loc2_.§_-0Y§ = this.§_-I7§;
            this.§_-I7§ = _loc2_;
         }
         ++this.§_-6K§;
      }
      
      public function §_-Be§(param1:CollisionPrimitive) : void
      {
         var _loc2_:CollisionPrimitiveListItem = this.§_-5W§(param1);
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_ == this.head)
         {
            if(this.§_-6K§ == 1)
            {
               this.head = this.§_-I7§ = null;
            }
            else
            {
               this.head = _loc2_.next;
               this.head.§_-0Y§ = null;
            }
         }
         else if(_loc2_ == this.§_-I7§)
         {
            this.§_-I7§ = this.§_-I7§.§_-0Y§;
            this.§_-I7§.next = null;
         }
         else
         {
            _loc2_.§_-0Y§.next = _loc2_.next;
            _loc2_.next.§_-0Y§ = _loc2_.§_-0Y§;
         }
         _loc2_.dispose();
         --this.§_-6K§;
      }
      
      public function §_-5W§(param1:CollisionPrimitive) : CollisionPrimitiveListItem
      {
         var _loc2_:CollisionPrimitiveListItem = this.head;
         while(_loc2_ != null && _loc2_.primitive != param1)
         {
            _loc2_ = _loc2_.next;
         }
         return _loc2_;
      }
      
      public function clear() : void
      {
         var _loc1_:CollisionPrimitiveListItem = null;
         while(this.head != null)
         {
            _loc1_ = this.head;
            this.head = this.head.next;
            _loc1_.dispose();
         }
         this.§_-I7§ = null;
         this.§_-6K§ = 0;
      }
   }
}

