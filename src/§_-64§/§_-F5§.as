package §_-64§
{
   public class §_-F5§
   {
      
      public var head:§_-3F§;
      
      public var §_-I7§:§_-3F§;
      
      public var §_-6K§:int;
      
      public function §_-F5§()
      {
         super();
      }
      
      public function append(param1:Body) : void
      {
         var _loc2_:§_-3F§ = §_-3F§.§_-9-§(param1);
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
      
      public function §_-Be§(param1:Body) : Boolean
      {
         var _loc2_:§_-3F§ = this.§_-5W§(param1);
         if(_loc2_ == null)
         {
            return false;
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
            this.§_-I7§ = _loc2_.§_-0Y§;
            this.§_-I7§.next = null;
         }
         else
         {
            _loc2_.§_-0Y§.next = _loc2_.next;
            _loc2_.next.§_-0Y§ = _loc2_.§_-0Y§;
         }
         _loc2_.dispose();
         --this.§_-6K§;
         return true;
      }
      
      public function §_-5W§(param1:Body) : §_-3F§
      {
         var _loc2_:§_-3F§ = this.head;
         while(_loc2_ != null && _loc2_.body != param1)
         {
            _loc2_ = _loc2_.next;
         }
         return _loc2_;
      }
   }
}

