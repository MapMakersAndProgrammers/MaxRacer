package alternativa.engine3d.core
{
   import flash.geom.Vector3D;
   
   public class RayIntersectionData
   {
      
      public var point:Vector3D;
      
      public var time:Number;
      
      public var face:Face;
      
      public var object:Object3D;
      
      public function RayIntersectionData()
      {
         super();
      }
   }
}

