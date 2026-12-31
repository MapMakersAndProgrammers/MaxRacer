package alternativa.engine3d.core
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class Wrapper
   {
      
      alternativa3d static var collector:Wrapper;
      
      alternativa3d var vertex:Vertex;
      
      alternativa3d var next:Wrapper;
      
      public function Wrapper()
      {
         super();
      }
      
      alternativa3d static function create() : Wrapper
      {
         var _loc1_:Wrapper = null;
         if(alternativa3d::collector != null)
         {
            _loc1_ = alternativa3d::collector;
            collector = alternativa3d::collector.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new Wrapper();
      }
      
      alternativa3d function create() : Wrapper
      {
         var _loc1_:Wrapper = null;
         if(alternativa3d::collector != null)
         {
            _loc1_ = alternativa3d::collector;
            collector = alternativa3d::collector.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new Wrapper();
      }
   }
}

