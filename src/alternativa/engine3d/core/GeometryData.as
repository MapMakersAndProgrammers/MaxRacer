package alternativa.engine3d.core
{
   public class GeometryData
   {
      
      public var dwordsPerVertex:int;
      
      public var numTriangles:int;
      
      public var numJointsInGeometry:int;
      
      public var numAdditionalUVChannels:int;
      
      public var additionalUVs:Vector.<Number>;
      
      public var faces:Vector.<uint>;
      
      public var vertices:Vector.<Number>;
      
      public var numVertices:int;
      
      public function GeometryData()
      {
         super();
      }
   }
}

