package alternativa.engine3d.loaders.collada
{
   use namespace collada;
   
   public class DaeInput extends DaeElement
   {
      
      public function DaeInput(param1:XML, param2:DaeDocument)
      {
         super(param1,param2);
      }
      
      public function prepareSource(param1:int) : DaeSource
      {
         var _loc2_:DaeSource = §_-6v§.findSource(this.source);
         if(_loc2_ != null)
         {
            _loc2_.§_-JN§();
            if(_loc2_.numbers != null && _loc2_.stride >= param1)
            {
               return _loc2_;
            }
         }
         else
         {
            §_-6v§.logger.logNotFoundError(data.@source[0]);
         }
         return null;
      }
      
      public function get source() : XML
      {
         return data.@source[0];
      }
      
      public function get §_-57§() : int
      {
         var _loc1_:XML = data.@set[0];
         return _loc1_ == null ? 0 : int(parseInt(_loc1_.toString(),10));
      }
      
      public function get offset() : int
      {
         var _loc1_:XML = data.@offset[0];
         return _loc1_ == null ? 0 : int(parseInt(_loc1_.toString(),10));
      }
      
      public function get semantic() : String
      {
         var _loc1_:XML = data.@semantic[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
   }
}

