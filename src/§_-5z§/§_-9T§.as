package §_-5z§
{
   use namespace collada;
   
   public class §_-9T§ extends §_-Jq§
   {
      
      public var §_-BJ§:Array;
      
      public function §_-9T§(param1:XML, param2:§_-5Y§)
      {
         super(param1,param2);
      }
      
      public function get type() : String
      {
         return String(data.localName());
      }
      
      override protected function parseImplementation() : Boolean
      {
         var _loc2_:int = 0;
         this.§_-BJ§ = §_-4B§(data);
         var _loc1_:XML = data.@count[0];
         if(_loc1_ != null)
         {
            _loc2_ = parseInt(_loc1_.toString(),10);
            if(this.§_-BJ§.length < _loc2_)
            {
               §_-6v§.logger.logNotEnoughDataError(data.@count[0]);
               return false;
            }
            this.§_-BJ§.length = _loc2_;
            return true;
         }
         return false;
      }
   }
}

