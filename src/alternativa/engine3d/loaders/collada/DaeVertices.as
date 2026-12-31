package alternativa.engine3d.loaders.collada
{
   import alternativa.engine3d.core.Vertex;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   use namespace collada;
   
   public class DaeVertices extends DaeElement
   {
      
      private var positions:DaeSource;
      
      public function DaeVertices(data:XML, document:DaeDocument)
      {
         super(data,document);
      }
      
      override protected function parseImplementation() : Boolean
      {
         var inputXML:XML = null;
         inputXML = data.input.(@semantic == "POSITION")[0];
         if(inputXML != null)
         {
            this.positions = new DaeInput(inputXML,document).prepareSource(3);
            if(this.positions != null)
            {
               return true;
            }
         }
         return false;
      }
      
      public function fillInMesh(geometry:Geometry) : Vector.<Vertex>
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Vertex = null;
         var _loc2_:int = this.positions.stride;
         var _loc3_:Vector.<Number> = this.positions.numbers;
         var _loc4_:int = this.positions.numbers.length / _loc2_;
         var _loc5_:Vector.<Vertex> = new Vector.<Vertex>(_loc4_);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc7_ = _loc2_ * _loc6_;
            _loc8_ = geometry.addVertex(_loc3_[_loc7_],_loc3_[int(_loc7_ + 1)],_loc3_[int(_loc7_ + 2)],0,0,_loc6_);
            _loc8_.index = _loc6_;
            _loc5_[_loc6_] = _loc8_;
            _loc6_++;
         }
         geometry.vertexIdCounter = _loc4_ - 1;
         return _loc5_;
      }
   }
}

