package alternativa.engine3d.loaders.collada
{
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Vertex;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.alternativa3d;
   
   use namespace collada;
   use namespace alternativa3d;
   
   public class DaeGeometry extends DaeElement
   {
      
      private var §_-F4§:Vector.<DaePrimitive>;
      
      private var vertices:DaeVertices;
      
      public function DaeGeometry(param1:XML, param2:DaeDocument)
      {
         super(param1,param2);
         this.§_-I1§();
      }
      
      public function §_-IK§(param1:Object) : Mesh
      {
         var _loc2_:Geometry = null;
         var _loc3_:Mesh = null;
         if(data.mesh.length() > 0)
         {
            _loc2_ = new Geometry();
            this.§_-KC§(_loc2_,param1);
            this.§_-C5§(_loc2_);
            _loc3_ = new Mesh();
            _loc3_.geometry = _loc2_;
            _loc3_.material = this.§catch§(param1);
            _loc3_.calculateBounds();
            return _loc3_;
         }
         return null;
      }
      
      public function §_-C5§(param1:Geometry) : void
      {
         var _loc2_:Vertex = null;
         for each(_loc2_ in param1._vertices)
         {
            _loc2_.index = 0;
            _loc2_._attributes = null;
            _loc2_.value = null;
         }
      }
      
      override protected function parseImplementation() : Boolean
      {
         if(this.vertices != null)
         {
            return this.§_-7E§();
         }
         return false;
      }
      
      private function §_-I1§() : void
      {
         var _loc1_:XML = data.mesh.vertices[0];
         if(_loc1_ != null)
         {
            this.vertices = new DaeVertices(_loc1_,§_-6v§);
            §_-6v§.vertices[this.vertices.id] = this.vertices;
         }
      }
      
      public function §_-KC§(param1:Geometry, param2:Object) : Vector.<Vertex>
      {
         var _loc7_:DaePrimitive = null;
         this.vertices.§_-JN§();
         var _loc3_:Vector.<Vertex> = this.vertices.§_-KC§(param1);
         var _loc4_:Vector.<DaeVertex> = new Vector.<DaeVertex>(_loc3_.length);
         var _loc5_:int = 0;
         var _loc6_:int = int(this.§_-F4§.length);
         while(_loc5_ < _loc6_)
         {
            _loc7_ = this.§_-F4§[_loc5_];
            _loc7_.§_-JN§();
            if(_loc7_.§_-Mk§(this.vertices))
            {
               _loc7_.§_-KC§(param1,_loc3_,_loc4_,param2[_loc7_.materialSymbol]);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public function §_-LJ§(param1:Object) : Vector.<Mesh>
      {
         var _loc2_:Vector.<Mesh> = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Geometry = null;
         var _loc6_:Vector.<Vertex> = null;
         var _loc7_:Vector.<DaeVertex> = null;
         var _loc8_:DaePrimitive = null;
         var _loc9_:DaeInstanceMaterial = null;
         var _loc10_:Mesh = null;
         if(data.mesh.length() > 0)
         {
            _loc2_ = new Vector.<Mesh>();
            this.vertices.§_-JN§();
            _loc3_ = 0;
            _loc4_ = int(this.§_-F4§.length);
            while(_loc3_ < _loc4_)
            {
               _loc5_ = new Geometry();
               _loc6_ = this.vertices.§_-KC§(_loc5_);
               _loc7_ = new Vector.<DaeVertex>(_loc6_.length);
               _loc8_ = this.§_-F4§[_loc3_];
               _loc8_.§_-JN§();
               _loc9_ = null;
               if(_loc8_.§_-Mk§(this.vertices))
               {
                  _loc9_ = param1[_loc8_.materialSymbol];
                  _loc8_.§_-KC§(_loc5_,_loc6_,_loc7_,_loc9_);
                  this.§_-C5§(_loc5_);
                  _loc10_ = new Mesh();
                  _loc10_.geometry = _loc5_;
                  _loc10_.material = _loc9_ == null ? null : _loc9_.material.material;
                  _loc10_.calculateBounds();
                  _loc2_.push(_loc10_);
               }
               _loc3_++;
            }
            return _loc2_;
         }
         return null;
      }
      
      public function §catch§(param1:Object) : Material
      {
         var _loc2_:DaeInstanceMaterial = null;
         var _loc3_:DaeMaterial = null;
         if(this.§_-F4§.length > 0)
         {
            _loc2_ = param1[this.§_-F4§[0].materialSymbol];
            _loc3_ = _loc2_ == null ? null : _loc2_.material;
            if(_loc3_ != null)
            {
               _loc3_.§_-JN§();
               return _loc3_.material;
            }
         }
         return null;
      }
      
      private function §_-7E§() : Boolean
      {
         var _loc4_:XML = null;
         this.§_-F4§ = new Vector.<DaePrimitive>();
         var _loc1_:XMLList = data.mesh.children();
         var _loc2_:int = 0;
         var _loc3_:int = _loc1_.length();
         while(_loc2_ < _loc3_)
         {
            _loc4_ = _loc1_[_loc2_];
            switch(_loc4_.localName())
            {
               case "polygons":
               case "polylist":
               case "triangles":
               case "trifans":
               case "tristrips":
                  this.§_-F4§.push(new DaePrimitive(_loc4_,§_-6v§));
            }
            _loc2_++;
         }
         return true;
      }
   }
}

