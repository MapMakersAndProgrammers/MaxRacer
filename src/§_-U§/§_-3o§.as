package §_-U§
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class §_-3o§
   {
      
      alternativa3d static var §_-Cr§:§_-3o§;
      
      alternativa3d var §_-CC§:§_-1§;
      
      alternativa3d var next:§_-3o§;
      
      public function §_-3o§()
      {
         super();
      }
      
      alternativa3d static function §_-9-§() : §_-3o§
      {
         var _loc1_:§_-3o§ = null;
         if(alternativa3d::§_-Cr§ != null)
         {
            _loc1_ = alternativa3d::§_-Cr§;
            §_-Cr§ = alternativa3d::§_-Cr§.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new §_-3o§();
      }
      
      alternativa3d function §_-9-§() : §_-3o§
      {
         var _loc1_:§_-3o§ = null;
         if(alternativa3d::§_-Cr§ != null)
         {
            _loc1_ = alternativa3d::§_-Cr§;
            §_-Cr§ = alternativa3d::§_-Cr§.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new §_-3o§();
      }
   }
}

