package §_-5z§
{
   use namespace collada;
   
   public class §_-8J§ extends §_-Jq§
   {
      
      public function §_-8J§(param1:XML, param2:§_-5Y§)
      {
         super(param1,param2);
      }
      
      public function get symbol() : String
      {
         var _loc1_:XML = data.@symbol[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
      
      private function get target() : XML
      {
         return data.@target[0];
      }
      
      public function §_-E8§(param1:String) : int
      {
         var bindVertexInputXML:XML = null;
         var setNumXML:XML = null;
         var semantic:String = param1;
         bindVertexInputXML = data.bind_vertex_input.(@semantic == semantic)[0];
         if(bindVertexInputXML == null)
         {
            return 0;
         }
         setNumXML = bindVertexInputXML.@input_set[0];
         return setNumXML == null ? 0 : int(parseInt(setNumXML.toString(),10));
      }
      
      public function get material() : §_-7l§
      {
         var _loc1_:§_-7l§ = §_-6v§.findMaterial(this.target);
         if(_loc1_ == null)
         {
            §_-6v§.logger.logNotFoundError(this.target);
         }
         return _loc1_;
      }
   }
}

