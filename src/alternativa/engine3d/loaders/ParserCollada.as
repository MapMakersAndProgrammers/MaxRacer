package alternativa.engine3d.loaders
{
   import alternativa.engine3d.lights.Light3D;
   import alternativa.engine3d.loaders.collada.DaeDocument;
   import alternativa.engine3d.loaders.collada.DaeMaterial;
   import alternativa.engine3d.loaders.collada.DaeNode;
   import alternativa.engine3d.loaders.collada.DaeObject;
   import alternativa.engine3d.materials.TextureMaterial;
   import alternativa.engine3d.materials.CommonMaterial;
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.animation.AnimationClip;
   import alternativa.engine3d.animation.keys.Track;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.alternativa3d;
   import flash.utils.Dictionary;
   
   use namespace alternativa3d;
   
   public class ParserCollada
   {
      
      private var layers:Dictionary;
      
      public var parents:Vector.<Object3D>;
      
      public var objects:Vector.<Object3D>;
      
      public var textureMaterials:Vector.<TextureMaterial>;
      
      public var lights:Vector.<Light3D>;
      
      public var materials:Vector.<Material>;
      
      public var animations:Vector.<AnimationClip>;
      
      public var hierarchy:Vector.<Object3D>;
      
      public function ParserCollada()
      {
         super();
      }
      
      public static function parseAnimation(data:XML) : AnimationClip
      {
         var _loc2_:DaeDocument = new DaeDocument(data);
         var _loc3_:AnimationClip = new AnimationClip();
         collectAnimation(_loc3_,_loc2_.scene.nodes);
         return _loc3_.numTracks > 0 ? _loc3_ : null;
      }
      
      private static function collectAnimation(clip:AnimationClip, nodes:Vector.<DaeNode>) : void
      {
         var _loc5_:DaeNode = null;
         var _loc6_:AnimationClip = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Track = null;
         var _loc3_:int = 0;
         var _loc4_:int = int(nodes.length);
         while(_loc3_ < _loc4_)
         {
            _loc5_ = nodes[_loc3_];
            _loc6_ = _loc5_.parseAnimation();
            if(_loc6_ != null)
            {
               _loc7_ = 0;
               _loc8_ = _loc6_.numTracks;
               while(_loc7_ < _loc8_)
               {
                  _loc9_ = _loc6_.getTrackAt(_loc7_);
                  clip.addTrack(_loc9_);
                  _loc7_++;
               }
            }
            else
            {
               clip.addTrack(_loc5_.createStaticTransformTrack());
            }
            collectAnimation(clip,_loc5_.nodes);
            _loc3_++;
         }
      }
      
      private function addObject(animatedObject:DaeObject, parent:Object3D, layer:String) : Object3D
      {
         var _loc4_:Object3D = animatedObject.object as Object3D;
         this.objects.push(_loc4_);
         this.parents.push(parent);
         if(parent == null)
         {
            this.hierarchy.push(_loc4_);
         }
         var _loc5_:Object3DContainer = parent as Object3DContainer;
         if(_loc5_ != null)
         {
            _loc5_.addChild(_loc4_);
         }
         if(_loc4_ is Light3D)
         {
            this.lights.push(Light3D(_loc4_));
         }
         if(animatedObject.animation != null)
         {
            this.animations.push(animatedObject.animation);
         }
         if(layer)
         {
            this.layers[_loc4_] = layer;
         }
         return _loc4_;
      }
      
      private function addObjects(animatedObjects:Vector.<DaeObject>, parent:Object3D, layer:String) : Object3D
      {
         var _loc4_:Object3D = this.addObject(animatedObjects[0],parent,layer);
         var _loc5_:int = 1;
         var _loc6_:int = int(animatedObjects.length);
         while(_loc5_ < _loc6_)
         {
            this.addObject(animatedObjects[_loc5_],parent,layer);
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function clean() : void
      {
         this.objects = null;
         this.parents = null;
         this.hierarchy = null;
         this.lights = null;
         this.animations = null;
         this.materials = null;
         this.textureMaterials = null;
         this.layers = null;
      }
      
      private function hasSignifiantChildren(param1:DaeNode, param2:Boolean) : Boolean
      {
         var _loc6_:DaeNode = null;
         var _loc3_:Vector.<DaeNode> = param1.nodes;
         var _loc4_:int = 0;
         var _loc5_:int = int(_loc3_.length);
         while(_loc4_ < _loc5_)
         {
            _loc6_ = _loc3_[_loc4_];
            _loc6_.parse();
            if(_loc6_.skins != null)
            {
               return true;
            }
            if(_loc6_.skinOrTopmostJoint == false)
            {
               if(param2 == false)
               {
                  return true;
               }
            }
            if(this.hasSignifiantChildren(_loc6_,true))
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      private function init(data:XML) : DaeDocument
      {
         this.clean();
         this.objects = new Vector.<Object3D>();
         this.parents = new Vector.<Object3D>();
         this.hierarchy = new Vector.<Object3D>();
         this.lights = new Vector.<Light3D>();
         this.animations = new Vector.<AnimationClip>();
         this.materials = new Vector.<Material>();
         this.textureMaterials = new Vector.<TextureMaterial>();
         this.layers = new Dictionary();
         return new DaeDocument(data);
      }
      
      private function fixURL(url:String) : String
      {
         var _loc2_:int = url.indexOf("://");
         _loc2_ = _loc2_ < 0 ? 0 : int(_loc2_ + 3);
         var _loc3_:int = url.indexOf("?",_loc2_);
         _loc3_ = _loc3_ < 0 ? url.indexOf("#",_loc2_) : _loc3_;
         var _loc4_:String = url.substring(_loc2_,_loc3_ < 0 ? 2147483647 : _loc3_);
         _loc4_ = _loc4_.replace(/\\/g,"/");
         var _loc5_:int = url.indexOf("file://");
         if(_loc5_ >= 0)
         {
            if(url.charAt(_loc2_) == "/")
            {
               return "file://" + _loc4_ + (_loc3_ >= 0 ? url.substring(_loc3_) : "");
            }
            return "file:///" + _loc4_ + (_loc3_ >= 0 ? url.substring(_loc3_) : "");
         }
         return url.substring(0,_loc2_) + _loc4_ + (_loc3_ >= 0 ? url.substring(_loc3_) : "");
      }
      
      public function getObjectLayer(object:Object3D) : String
      {
         return this.layers[object];
      }
      
      private function resolveURL(url:String, base:String) : String
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:String = null;
         if(base == "")
         {
            return url;
         }
         if(url.charAt(0) == "." && url.charAt(1) == "/")
         {
            return base + url.substr(1);
         }
         if(url.charAt(0) == "/")
         {
            return url;
         }
         if(url.charAt(0) == "." && url.charAt(1) == ".")
         {
            _loc5_ = url.indexOf("?");
            _loc5_ = _loc5_ < 0 ? url.indexOf("#") : _loc5_;
            if(_loc5_ < 0)
            {
               _loc7_ = "";
               _loc6_ = url;
            }
            else
            {
               _loc7_ = url.substring(_loc5_);
               _loc6_ = url.substring(0,_loc5_);
            }
            _loc9_ = base.indexOf("/");
            _loc10_ = base.indexOf(":");
            _loc11_ = base.indexOf("//");
            if(_loc11_ < 0 || _loc11_ > _loc9_)
            {
               if(_loc10_ >= 0 && _loc10_ < _loc9_)
               {
                  _loc12_ = base.substring(0,_loc10_ + 1);
                  _loc8_ = base.substring(_loc10_ + 1);
                  if(_loc8_.charAt(0) == "/")
                  {
                     return _loc12_ + "/" + this.mergePath(_loc6_,_loc8_.substring(1),false) + _loc7_;
                  }
                  return _loc12_ + this.mergePath(_loc6_,_loc8_,false) + _loc7_;
               }
               if(base.charAt(0) == "/")
               {
                  return "/" + this.mergePath(_loc6_,base.substring(1),false) + _loc7_;
               }
               return this.mergePath(_loc6_,base,true) + _loc7_;
            }
            _loc9_ = base.indexOf("/",_loc11_ + 2);
            if(_loc9_ >= 0)
            {
               _loc13_ = base.substring(0,_loc9_ + 1);
               _loc8_ = base.substring(_loc9_ + 1);
               return _loc13_ + this.mergePath(_loc6_,_loc8_,false) + _loc7_;
            }
            _loc13_ = base;
            return _loc13_ + "/" + this.mergePath(_loc6_,"",false);
         }
         var _loc3_:int = url.indexOf(":");
         var _loc4_:int = url.indexOf("/");
         if(_loc3_ >= 0 && (_loc3_ < _loc4_ || _loc4_ < 0))
         {
            return url;
         }
         return base + "/" + url;
      }
      
      public function getAnimationByObject(object:Object) : AnimationClip
      {
         var _loc2_:AnimationClip = null;
         var _loc3_:Array = null;
         for each(_loc2_ in this.animations)
         {
            _loc3_ = _loc2_._objects;
            if(_loc3_.indexOf(object) >= 0)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getObjectByName(name:String) : Object3D
      {
         var _loc2_:Object3D = null;
         for each(_loc2_ in this.objects)
         {
            if(_loc2_.name == name)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function trimPath(path:String) : String
      {
         var _loc2_:int = path.lastIndexOf("/");
         return _loc2_ < 0 ? path : path.substr(_loc2_ + 1);
      }
      
      public function parse(data:XML, baseURL:String = null, skipEmptyObjects:Boolean = false) : void
      {
         var _loc4_:DaeDocument = this.init(data);
         if(_loc4_.scene != null)
         {
            this.parseNodes(_loc4_.scene.nodes,null,false);
            this.parseMaterials(_loc4_.materials,baseURL,skipEmptyObjects);
         }
      }
      
      private function parseMaterials(materials:Object, baseURL:String, trimPaths:Boolean) : void
      {
         var _loc4_:TextureMaterial = null;
         var _loc5_:CommonMaterial = null;
         var _loc6_:Material = null;
         var _loc7_:DaeMaterial = null;
         var _loc8_:String = null;
         var _loc9_:int = 0;
         for each(_loc7_ in materials)
         {
            if(_loc7_.used)
            {
               _loc7_.parse();
               this.materials.push(_loc7_.material);
               _loc4_ = _loc7_.material as TextureMaterial;
               if(_loc4_ != null)
               {
                  this.textureMaterials.push(_loc4_);
               }
            }
         }
         if(trimPaths)
         {
            for each(_loc4_ in this.textureMaterials)
            {
               if(_loc4_.diffuseMapURL != null)
               {
                  _loc4_.diffuseMapURL = this.trimPath(this.fixURL(_loc4_.diffuseMapURL));
               }
               if(_loc4_.opacityMapURL != null)
               {
                  _loc4_.opacityMapURL = this.trimPath(this.fixURL(_loc4_.opacityMapURL));
               }
            }
            for each(_loc6_ in this.materials)
            {
               _loc5_ = _loc6_ as CommonMaterial;
               if(_loc5_ != null)
               {
                  if(_loc5_.diffuseMapURL != null)
                  {
                     _loc5_.diffuseMapURL = this.trimPath(this.fixURL(_loc5_.diffuseMapURL));
                  }
                  if(_loc5_.opacityMapURL != null)
                  {
                     _loc5_.opacityMapURL = this.trimPath(this.fixURL(_loc5_.opacityMapURL));
                  }
                  if(_loc5_.normalMapURL != null)
                  {
                     _loc5_.normalMapURL = this.trimPath(this.fixURL(_loc5_.normalMapURL));
                  }
                  if(_loc5_.specularMapURL != null)
                  {
                     _loc5_.specularMapURL = this.trimPath(this.fixURL(_loc5_.specularMapURL));
                  }
                  if(_loc5_.emissionMapURL != null)
                  {
                     _loc5_.emissionMapURL = this.trimPath(this.fixURL(_loc5_.emissionMapURL));
                  }
               }
            }
         }
         else
         {
            for each(_loc4_ in this.textureMaterials)
            {
               if(_loc4_.diffuseMapURL != null)
               {
                  _loc4_.diffuseMapURL = this.fixURL(_loc4_.diffuseMapURL);
               }
               if(_loc4_.opacityMapURL != null)
               {
                  _loc4_.opacityMapURL = this.fixURL(_loc4_.opacityMapURL);
               }
            }
            for each(_loc6_ in this.materials)
            {
               _loc5_ = _loc6_ as CommonMaterial;
               if(_loc5_ != null)
               {
                  if(_loc5_.diffuseMapURL != null)
                  {
                     _loc5_.diffuseMapURL = this.fixURL(_loc5_.diffuseMapURL);
                  }
                  if(_loc5_.opacityMapURL != null)
                  {
                     _loc5_.opacityMapURL = this.fixURL(_loc5_.opacityMapURL);
                  }
                  if(_loc5_.normalMapURL != null)
                  {
                     _loc5_.normalMapURL = this.fixURL(_loc5_.normalMapURL);
                  }
                  if(_loc5_.specularMapURL != null)
                  {
                     _loc5_.specularMapURL = this.fixURL(_loc5_.specularMapURL);
                  }
                  if(_loc5_.emissionMapURL != null)
                  {
                     _loc5_.emissionMapURL = this.fixURL(_loc5_.emissionMapURL);
                  }
               }
            }
         }
         if(baseURL != null)
         {
            baseURL = this.fixURL(baseURL);
            _loc9_ = baseURL.lastIndexOf("/");
            _loc8_ = _loc9_ < 0 ? "" : baseURL.substr(0,_loc9_);
            for each(_loc4_ in this.textureMaterials)
            {
               if(_loc4_.diffuseMapURL != null)
               {
                  _loc4_.diffuseMapURL = this.resolveURL(_loc4_.diffuseMapURL,_loc8_);
               }
               if(_loc4_.opacityMapURL != null)
               {
                  _loc4_.opacityMapURL = this.resolveURL(_loc4_.opacityMapURL,_loc8_);
               }
            }
            for each(_loc6_ in this.materials)
            {
               _loc5_ = _loc6_ as CommonMaterial;
               if(_loc5_ != null)
               {
                  if(_loc5_.diffuseMapURL != null)
                  {
                     _loc5_.diffuseMapURL = this.resolveURL(_loc5_.diffuseMapURL,_loc8_);
                  }
                  if(_loc5_.opacityMapURL != null)
                  {
                     _loc5_.opacityMapURL = this.resolveURL(_loc5_.opacityMapURL,_loc8_);
                  }
                  if(_loc5_.normalMapURL != null)
                  {
                     _loc5_.normalMapURL = this.resolveURL(_loc5_.normalMapURL,_loc8_);
                  }
                  if(_loc5_.specularMapURL != null)
                  {
                     _loc5_.specularMapURL = this.resolveURL(_loc5_.specularMapURL,_loc8_);
                  }
                  if(_loc5_.emissionMapURL != null)
                  {
                     _loc5_.emissionMapURL = this.resolveURL(_loc5_.emissionMapURL,_loc8_);
                  }
               }
            }
         }
      }
      
      private function mergePath(path:String, base:String, relative:Boolean = false) : String
      {
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc4_:Array = base.split("/");
         var _loc5_:Array = path.split("/");
         var _loc6_:int = 0;
         var _loc7_:int = int(_loc5_.length);
         while(_loc6_ < _loc7_)
         {
            _loc8_ = _loc5_[_loc6_];
            if(_loc8_ == "..")
            {
               _loc9_ = _loc4_.pop();
               while(_loc9_ == "." || _loc9_ == "" && _loc9_ != null)
               {
                  _loc9_ = _loc4_.pop();
               }
               if(relative)
               {
                  if(_loc9_ == "..")
                  {
                     _loc4_.push("..","..");
                  }
                  else if(_loc9_ == null)
                  {
                     _loc4_.push("..");
                  }
               }
            }
            else
            {
               _loc4_.push(_loc8_);
            }
            _loc6_++;
         }
         return _loc4_.join("/");
      }
      
      private function parseNodes(param1:Vector.<DaeNode>, param2:Object3DContainer, param3:Boolean = false) : void
      {
         var _loc6_:DaeNode = null;
         var _loc7_:Object3DContainer = null;
         var _loc8_:Boolean = false;
         var _loc9_:Object3D = null;
         var _loc4_:int = 0;
         var _loc5_:int = int(param1.length);
         while(_loc4_ < _loc5_)
         {
            _loc6_ = param1[_loc4_];
            _loc6_.parse();
            _loc7_ = null;
            _loc8_ = false;
            if(_loc6_.skins != null)
            {
               this.addObjects(_loc6_.skins,param2,_loc6_.layer);
            }
            else if(param3 == false && _loc6_.skinOrTopmostJoint == false)
            {
               if(_loc6_.objects != null)
               {
                  _loc7_ = this.addObjects(_loc6_.objects,param2,_loc6_.layer) as Object3DContainer;
               }
               else
               {
                  _loc8_ = true;
               }
            }
            if(_loc7_ == null)
            {
               if(this.hasSignifiantChildren(_loc6_,param3 || _loc6_.skinOrTopmostJoint))
               {
                  _loc7_ = new Object3DContainer();
                  _loc7_.name = _loc6_.name;
                  this.addObject(_loc6_.applyAnimation(_loc6_.applyTransformations(_loc7_)),param2,_loc6_.layer);
                  this.parseNodes(_loc6_.nodes,_loc7_,param3 || _loc6_.skinOrTopmostJoint);
                  _loc7_.calculateBounds();
               }
               else if(_loc8_)
               {
                  _loc9_ = new Object3D();
                  _loc9_.name = _loc6_.name;
                  this.addObject(_loc6_.applyAnimation(_loc6_.applyTransformations(_loc9_)),param2,_loc6_.layer);
               }
            }
            else
            {
               this.parseNodes(_loc6_.nodes,_loc7_,param3 || _loc6_.skinOrTopmostJoint);
               _loc7_.calculateBounds();
            }
            _loc4_++;
         }
      }
   }
}

