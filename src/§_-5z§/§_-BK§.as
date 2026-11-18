package §_-5z§
{
   use namespace collada;
   
   public class §_-BK§ extends §_-Jq§
   {
      
      public var nodes:Vector.<§_-8e§>;
      
      public function §_-BK§(param1:XML, param2:§_-5Y§)
      {
         super(param1,param2);
         this.§_-4f§();
      }
      
      public function §_-4f§() : void
      {
         var _loc4_:§_-8e§ = null;
         var _loc1_:XMLList = data.node;
         var _loc2_:int = _loc1_.length();
         this.nodes = new Vector.<§_-8e§>(_loc2_);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new §_-8e§(_loc1_[_loc3_],§_-6v§,this);
            if(_loc4_.id != null)
            {
               §_-6v§.nodes[_loc4_.id] = _loc4_;
            }
            this.nodes[_loc3_] = _loc4_;
            _loc3_++;
         }
      }
   }
}

