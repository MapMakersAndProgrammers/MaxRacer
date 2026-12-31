package alternativa.engine3d.core
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class Wrapper
   {
      
      alternativa3d static var §_-Cr§:Wrapper;
      
      alternativa3d var §_-CC§:Vertex;
      
      alternativa3d var next:Wrapper;
      
      public function Wrapper()
      {
         super();
      }
      
      alternativa3d static function §_-9-§() : Wrapper
      {
         var _loc1_:Wrapper = null;
         if(alternativa3d::§_-Cr§ != null)
         {
            _loc1_ = alternativa3d::§_-Cr§;
            §_-Cr§ = alternativa3d::§_-Cr§.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new Wrapper();
      }
      
      alternativa3d function §_-9-§() : Wrapper
      {
         var _loc1_:Wrapper = null;
         if(alternativa3d::§_-Cr§ != null)
         {
            _loc1_ = alternativa3d::§_-Cr§;
            §_-Cr§ = alternativa3d::§_-Cr§.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new Wrapper();
      }
   }
}

