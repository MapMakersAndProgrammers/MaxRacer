package classes
{
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.core.View;
   import flash.display3D.textures.Texture;
   
   public class SkyBox extends Object3DContainer
   {
      
      public static var bottomTexture:Texture;
      
      public static var frontTexture:Texture;
      
      public static var backTexture:Texture;
      
      public static var leftTexture:Texture;
      
      public static var rightTexture:Texture;
      
      public static var topTexture:Texture;
      
      public function SkyBox(param1:View, param2:Number)
      {
         var _loc3_:Mesh = null;
         var _loc4_:Geometry = null;
         super();
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([-param2,-param2,param2,-param2,-param2,-param2,-param2,param2,-param2,-param2,param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,leftTexture);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([param2,param2,param2,param2,param2,-param2,param2,-param2,-param2,param2,-param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,rightTexture);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([param2,-param2,param2,param2,-param2,-param2,-param2,-param2,-param2,-param2,-param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,backTexture);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([-param2,param2,param2,-param2,param2,-param2,param2,param2,-param2,param2,param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,frontTexture);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([-param2,param2,-param2,-param2,-param2,-param2,param2,-param2,-param2,param2,param2,-param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,bottomTexture);
         addChild(_loc3_);
         _loc3_ = new Mesh();
         _loc4_ = new Geometry();
         _loc4_.addVerticesAndFaces(Vector.<Number>([-param2,-param2,param2,-param2,param2,param2,param2,param2,param2,param2,-param2,param2]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         _loc3_.geometry = _loc4_;
         _loc3_.material = new UnlitMaterial(param1,topTexture);
         addChild(_loc3_);
      }
   }
}

