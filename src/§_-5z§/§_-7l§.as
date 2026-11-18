package §_-5z§
{
   import §_-9S§.§_-Ip§;
   
   use namespace collada;
   
   public class §_-7l§ extends §_-Jq§
   {
      
      public var material:§_-Ip§;
      
      public var §_-Ou§:String;
      
      public var §_-FB§:Boolean = false;
      
      public function §_-7l§(param1:XML, param2:§_-5Y§)
      {
         super(param1,param2);
      }
      
      override protected function parseImplementation() : Boolean
      {
         var _loc1_:§_-Bb§ = §_-6v§.findEffect(this.§_-2Q§);
         if(_loc1_ != null)
         {
            _loc1_.§_-JN§();
            this.material = _loc1_.§_-GM§(this.§_-7L§());
            this.§_-Ou§ = _loc1_.§_-Ou§;
            if(this.material != null)
            {
               this.material.name = name;
            }
            return true;
         }
         return false;
      }
      
      private function §_-7L§() : Object
      {
         var _loc3_:XML = null;
         var _loc4_:§_-3g§ = null;
         var _loc1_:Object = new Object();
         var _loc2_:XMLList = data.instance_effect.setparam;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new §_-3g§(_loc3_,§_-6v§);
            _loc1_[_loc4_.ref] = _loc4_;
         }
         return _loc1_;
      }
      
      private function get §_-2Q§() : XML
      {
         return data.instance_effect.@url[0];
      }
   }
}

