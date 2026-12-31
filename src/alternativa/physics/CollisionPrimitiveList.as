package alternativa.physics
{
   import alternativa.physics.collision.CollisionPrimitive;
   
   public class CollisionPrimitiveList
   {
      
      public var head:CollisionPrimitiveListItem;
      
      public var tail:CollisionPrimitiveListItem;
      
      public var size:int;
      
      public function CollisionPrimitiveList()
      {
         super();
      }
      
      public function append(primitive:CollisionPrimitive) : void
      {
         var _loc2_:CollisionPrimitiveListItem = CollisionPrimitiveListItem.create(primitive);
         if(this.head == null)
         {
            this.head = this.tail = _loc2_;
         }
         else
         {
            this.tail.next = _loc2_;
            _loc2_.prev = this.tail;
            this.tail = _loc2_;
         }
         ++this.size;
      }
      
      public function remove(primitve:CollisionPrimitive) : void
      {
         var _loc2_:CollisionPrimitiveListItem = this.findItem(primitve);
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_ == this.head)
         {
            if(this.size == 1)
            {
               this.head = this.tail = null;
            }
            else
            {
               this.head = _loc2_.next;
               this.head.prev = null;
            }
         }
         else if(_loc2_ == this.tail)
         {
            this.tail = this.tail.prev;
            this.tail.next = null;
         }
         else
         {
            _loc2_.prev.next = _loc2_.next;
            _loc2_.next.prev = _loc2_.prev;
         }
         _loc2_.dispose();
         --this.size;
      }
      
      public function findItem(primitive:CollisionPrimitive) : CollisionPrimitiveListItem
      {
         var _loc2_:CollisionPrimitiveListItem = this.head;
         while(_loc2_ != null && _loc2_.primitive != primitive)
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
         this.tail = null;
         this.size = 0;
      }
   }
}

