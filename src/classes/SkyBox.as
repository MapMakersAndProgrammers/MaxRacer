package classes
{
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.core.View;
   import flash.display3D.textures.Texture;
   
   public class SkyBox extends Object3DContainer
   {
      
      public static var §_-9R§:Texture;
      
      public static var §_-NA§:Texture;
      
      public static var §_-6O§:Texture;
      
      public static var §_-GZ§:Texture;
      
      public static var §_-B8§:Texture;
      
      public static var §_-4n§:Texture;
      
      public function SkyBox(param1:View, param2:Number)
      {
         var _loc3_:Mesh = null;
         var _loc4_:Geometry = null;
         super();
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([-param2,-param2,param2,-param2,-param2,-param2,-param2,param2,-param2,-param2,param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,§_-GZ§);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([param2,param2,param2,param2,param2,-param2,param2,-param2,-param2,param2,-param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,§_-B8§);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([param2,-param2,param2,param2,-param2,-param2,-param2,-param2,-param2,-param2,-param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,§_-6O§);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([-param2,param2,param2,-param2,param2,-param2,param2,param2,-param2,param2,param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,§_-NA§);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([-param2,param2,-param2,-param2,-param2,-param2,param2,-param2,-param2,param2,param2,-param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,§_-9R§);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([-param2,-param2,param2,-param2,param2,param2,param2,param2,param2,param2,-param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,§_-4n§);
         addChild(_loc3_);
      }
   }
}

