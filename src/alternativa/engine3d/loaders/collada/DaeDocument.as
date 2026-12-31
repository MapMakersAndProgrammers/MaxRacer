package alternativa.engine3d.loaders.collada
{
   use namespace collada;
   
   public class DaeDocument
   {
      
      internal var arrays:Object;
      
      internal var §_-1y§:Object;
      
      public var versionMajor:uint;
      
      public var scene:DaeVisualScene;
      
      internal var §_-Ik§:Object;
      
      internal var §_-G8§:Object;
      
      internal var lights:Object;
      
      internal var logger:DaeLogger;
      
      private var data:XML;
      
      internal var §_-8x§:Object;
      
      public var materials:Object;
      
      internal var nodes:Object;
      
      internal var images:Object;
      
      internal var vertices:Object;
      
      public var §_-6y§:uint;
      
      internal var §_-Fx§:Object;
      
      public function DaeDocument(param1:XML)
      {
         super();
         this.data = param1;
         var _loc2_:Array = this.data.@version[0].toString().split(/[.,]/);
         this.versionMajor = parseInt(_loc2_[1],10);
         this.§_-6y§ = parseInt(_loc2_[2],10);
         this.logger = new DaeLogger();
         this.§_-IS§();
         this.§_-4Y§();
         this.registerInstanceControllers();
         this.§_-22§();
      }
      
      public function findMaterial(param1:XML) : DaeMaterial
      {
         return this.materials[this.§_-92§(param1)];
      }
      
      public function findImageByID(param1:String) : DaeImage
      {
         return this.images[param1];
      }
      
      public function findGeometry(param1:XML) : DaeGeometry
      {
         return this.§_-Ik§[this.§_-92§(param1)];
      }
      
      public function findController(param1:XML) : DaeController
      {
         return this.§_-G8§[this.§_-92§(param1)];
      }
      
      public function findSampler(param1:XML) : DaeSampler
      {
         return this.§_-8x§[this.§_-92§(param1)];
      }
      
      public function findVertices(param1:XML) : DaeVertices
      {
         return this.vertices[this.§_-92§(param1)];
      }
      
      public function findNode(param1:XML) : DaeNode
      {
         return this.nodes[this.§_-92§(param1)];
      }
      
      private function §_-IS§() : void
      {
         var _loc1_:XML = null;
         var _loc2_:DaeSource = null;
         var _loc3_:DaeLight = null;
         var _loc4_:DaeImage = null;
         var _loc5_:DaeEffect = null;
         var _loc6_:DaeMaterial = null;
         var _loc7_:DaeGeometry = null;
         var _loc8_:DaeController = null;
         var _loc9_:DaeNode = null;
         this.§_-Fx§ = new Object();
         this.arrays = new Object();
         for each(_loc1_ in this.data..source)
         {
            _loc2_ = new DaeSource(_loc1_,this);
            if(_loc2_.id != null)
            {
               this.§_-Fx§[_loc2_.id] = _loc2_;
            }
         }
         this.lights = new Object();
         for each(_loc1_ in this.data.library_lights.light)
         {
            _loc3_ = new DaeLight(_loc1_,this);
            if(_loc3_.id != null)
            {
               this.lights[_loc3_.id] = _loc3_;
            }
         }
         this.images = new Object();
         for each(_loc1_ in this.data.library_images.image)
         {
            _loc4_ = new DaeImage(_loc1_,this);
            if(_loc4_.id != null)
            {
               this.images[_loc4_.id] = _loc4_;
            }
         }
         this.§_-1y§ = new Object();
         for each(_loc1_ in this.data.library_effects.effect)
         {
            _loc5_ = new DaeEffect(_loc1_,this);
            if(_loc5_.id != null)
            {
               this.§_-1y§[_loc5_.id] = _loc5_;
            }
         }
         this.materials = new Object();
         for each(_loc1_ in this.data.library_materials.material)
         {
            _loc6_ = new DaeMaterial(_loc1_,this);
            if(_loc6_.id != null)
            {
               this.materials[_loc6_.id] = _loc6_;
            }
         }
         this.§_-Ik§ = new Object();
         this.vertices = new Object();
         for each(_loc1_ in this.data.library_geometries.geometry)
         {
            _loc7_ = new DaeGeometry(_loc1_,this);
            if(_loc7_.id != null)
            {
               this.§_-Ik§[_loc7_.id] = _loc7_;
            }
         }
         this.§_-G8§ = new Object();
         for each(_loc1_ in this.data.library_controllers.controller)
         {
            _loc8_ = new DaeController(_loc1_,this);
            if(_loc8_.id != null)
            {
               this.§_-G8§[_loc8_.id] = _loc8_;
            }
         }
         this.nodes = new Object();
         for each(_loc1_ in this.data.library_nodes.node)
         {
            _loc9_ = new DaeNode(_loc1_,this);
            if(_loc9_.id != null)
            {
               this.nodes[_loc9_.id] = _loc9_;
            }
         }
      }
      
      public function findEffect(param1:XML) : DaeEffect
      {
         return this.§_-1y§[this.§_-92§(param1)];
      }
      
      private function §_-92§(param1:XML) : String
      {
         var _loc2_:String = param1.toString();
         if(_loc2_.charAt(0) == "#")
         {
            return _loc2_.substr(1);
         }
         this.logger.§_-B-§(param1);
         return null;
      }
      
      private function §_-4Y§() : void
      {
         var _loc3_:XML = null;
         var _loc4_:DaeVisualScene = null;
         var _loc1_:XML = this.data.scene.instance_visual_scene.@url[0];
         var _loc2_:String = this.§_-92§(_loc1_);
         for each(_loc3_ in this.data.library_visual_scenes.visual_scene)
         {
            _loc4_ = new DaeVisualScene(_loc3_,this);
            if(_loc4_.id == _loc2_)
            {
               this.scene = _loc4_;
            }
         }
         if(_loc2_ != null && this.scene == null)
         {
            this.logger.logNotFoundError(_loc1_);
         }
      }
      
      private function registerInstanceControllers() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(this.scene != null)
         {
            _loc1_ = 0;
            _loc2_ = int(this.scene.nodes.length);
            while(_loc1_ < _loc2_)
            {
               this.scene.nodes[_loc1_].registerInstanceControllers();
               _loc1_++;
            }
         }
      }
      
      public function findImage(param1:XML) : DaeImage
      {
         return this.images[this.§_-92§(param1)];
      }
      
      private function §_-22§() : void
      {
         var _loc1_:XML = null;
         var _loc2_:DaeSampler = null;
         var _loc3_:DaeChannel = null;
         var _loc4_:DaeNode = null;
         this.§_-8x§ = new Object();
         for each(_loc1_ in this.data.library_animations..sampler)
         {
            _loc2_ = new DaeSampler(_loc1_,this);
            if(_loc2_.id != null)
            {
               this.§_-8x§[_loc2_.id] = _loc2_;
            }
         }
         for each(_loc1_ in this.data.library_animations..channel)
         {
            _loc3_ = new DaeChannel(_loc1_,this);
            _loc4_ = _loc3_.node;
            if(_loc4_ != null)
            {
               _loc4_.§_-0v§(_loc3_);
            }
         }
      }
      
      public function findArray(param1:XML) : DaeArray
      {
         return this.arrays[this.§_-92§(param1)];
      }
      
      public function findLight(param1:XML) : DaeLight
      {
         return this.lights[this.§_-92§(param1)];
      }
      
      public function findSource(param1:XML) : DaeSource
      {
         return this.§_-Fx§[this.§_-92§(param1)];
      }
      
      public function findNodeByID(param1:String) : DaeNode
      {
         return this.nodes[param1];
      }
   }
}

