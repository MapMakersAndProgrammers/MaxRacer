package §_-5z§
{
   use namespace collada;
   
   public class §_-ON§ extends §_-Jq§
   {
      
      public function §_-ON§(param1:XML, param2:§_-5Y§)
      {
         super(param1,param2);
      }
      
      public function get init_from() : String
      {
         var _loc2_:XML = null;
         var _loc1_:XML = data.init_from[0];
         if(_loc1_ != null)
         {
            if(§_-6v§.versionMajor > 4)
            {
               _loc2_ = _loc1_.ref[0];
               return _loc2_ == null ? null : _loc2_.text().toString();
            }
            return _loc1_.text().toString();
         }
         return null;
      }
   }
}

