package alternativa.engine3d.loaders.collada
{
   import alternativa.engine3d.lights.Light3D;
   import alternativa.engine3d.animation.AnimationClip;
   import alternativa.engine3d.objects.Skin;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.animation.keys.Track;
   import alternativa.engine3d.animation.keys.NumberTrack;
   import alternativa.engine3d.animation.keys.TransformTrack;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   
   use namespace collada;
   use namespace alternativa3d;
   
   public class DaeNode extends DaeElement
   {
      
      private var instanceControllers:Vector.<DaeInstanceController>;
      
      public var rootJoint:DaeNode;
      
      public var scene:DaeVisualScene;
      
      public var skins:Vector.<DaeObject>;
      
      private var channels:Vector.<DaeChannel>;
      
      public var objects:Vector.<DaeObject>;
      
      public var parent:DaeNode;
      
      public var nodes:Vector.<DaeNode>;
      
      public var skinOrTopmostJoint:Boolean = false;
      
      public function DaeNode(data:XML, document:DaeDocument, scene:DaeVisualScene = null, parent:DaeNode = null)
      {
         super(data,document);
         this.scene = scene;
         this.parent = parent;
         this.constructNodes();
      }
      
      private function addTracksToClip(clip:AnimationClip, tracks:Vector.<Track>) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = int(tracks.length);
         while(_loc3_ < _loc4_)
         {
            clip.addTrack(tracks[_loc3_]);
            _loc3_++;
         }
      }
      
      public function applyTransformations(object:Object3D, prepend:Matrix3D = null, append:Matrix3D = null) : Object3D
      {
         var _loc4_:Matrix3D = this.getMatrix(prepend);
         if(append != null)
         {
            _loc4_.append(append);
         }
         object.matrix = _loc4_;
         return object;
      }
      
      override protected function parseImplementation() : Boolean
      {
         this.skins = this.parseSkins();
         this.objects = this.parseObjects();
         return true;
      }
      
      private function concatTracks(source:Vector.<Track>, dest:Vector.<Track>) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = int(source.length);
         while(_loc3_ < _loc4_)
         {
            dest.push(source[_loc3_]);
            _loc3_++;
         }
      }
      
      private function getChannel(param1:String) : DaeChannel
      {
         var _loc4_:DaeChannel = null;
         var _loc2_:int = 0;
         var _loc3_:int = int(this.channels.length);
         while(_loc2_ < _loc3_)
         {
            _loc4_ = this.channels[_loc2_];
            _loc4_.parse();
            if(_loc4_.animatedParam == param1)
            {
               return _loc4_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function parseAnimation(object:Object3D = null) : AnimationClip
      {
         if(this.channels == null || !this.hasTransformationAnimation())
         {
            return null;
         }
         var _loc2_:DaeChannel = this.getChannel(DaeChannel.PARAM_MATRIX);
         if(_loc2_ != null)
         {
            return this.createClip(_loc2_.tracks);
         }
         var _loc3_:AnimationClip = new AnimationClip();
         var _loc4_:Vector.<Vector3D> = object != null ? null : this.getMatrix().decompose();
         _loc2_ = this.getChannel(DaeChannel.PARAM_TRANSLATE);
         if(_loc2_ != null)
         {
            this.addTracksToClip(_loc3_,_loc2_.tracks);
         }
         else
         {
            _loc2_ = this.getChannel(DaeChannel.PARAM_TRANSLATE_X);
            if(_loc2_ != null)
            {
               this.addTracksToClip(_loc3_,_loc2_.tracks);
            }
            else
            {
               _loc3_.addTrack(this.createValueStaticTrack("x",object == null ? _loc4_[0].x : object.x));
            }
            _loc2_ = this.getChannel(DaeChannel.PARAM_TRANSLATE_Y);
            if(_loc2_ != null)
            {
               this.addTracksToClip(_loc3_,_loc2_.tracks);
            }
            else
            {
               _loc3_.addTrack(this.createValueStaticTrack("y",object == null ? _loc4_[0].y : object.y));
            }
            _loc2_ = this.getChannel(DaeChannel.PARAM_TRANSLATE_Z);
            if(_loc2_ != null)
            {
               this.addTracksToClip(_loc3_,_loc2_.tracks);
            }
            else
            {
               _loc3_.addTrack(this.createValueStaticTrack("z",object == null ? _loc4_[0].z : object.z));
            }
         }
         _loc2_ = this.getChannel(DaeChannel.PARAM_ROTATION_X);
         if(_loc2_ != null)
         {
            this.addTracksToClip(_loc3_,_loc2_.tracks);
         }
         else
         {
            _loc3_.addTrack(this.createValueStaticTrack("rotationX",object == null ? _loc4_[1].x : object.rotationX));
         }
         _loc2_ = this.getChannel(DaeChannel.PARAM_ROTATION_Y);
         if(_loc2_ != null)
         {
            this.addTracksToClip(_loc3_,_loc2_.tracks);
         }
         else
         {
            _loc3_.addTrack(this.createValueStaticTrack("rotationY",object == null ? _loc4_[1].y : object.rotationY));
         }
         _loc2_ = this.getChannel(DaeChannel.PARAM_ROTATION_Z);
         if(_loc2_ != null)
         {
            this.addTracksToClip(_loc3_,_loc2_.tracks);
         }
         else
         {
            _loc3_.addTrack(this.createValueStaticTrack("rotationZ",object == null ? _loc4_[1].z : object.rotationZ));
         }
         _loc2_ = this.getChannel(DaeChannel.PARAM_SCALE);
         if(_loc2_ != null)
         {
            this.addTracksToClip(_loc3_,_loc2_.tracks);
         }
         else
         {
            _loc2_ = this.getChannel(DaeChannel.PARAM_SCALE_X);
            if(_loc2_ != null)
            {
               this.addTracksToClip(_loc3_,_loc2_.tracks);
            }
            else
            {
               _loc3_.addTrack(this.createValueStaticTrack("scaleX",object == null ? _loc4_[2].x : object.scaleX));
            }
            _loc2_ = this.getChannel(DaeChannel.PARAM_SCALE_Y);
            if(_loc2_ != null)
            {
               this.addTracksToClip(_loc3_,_loc2_.tracks);
            }
            else
            {
               _loc3_.addTrack(this.createValueStaticTrack("scaleY",object == null ? _loc4_[2].y : object.scaleY));
            }
            _loc2_ = this.getChannel(DaeChannel.PARAM_SCALE_Z);
            if(_loc2_ != null)
            {
               this.addTracksToClip(_loc3_,_loc2_.tracks);
            }
            else
            {
               _loc3_.addTrack(this.createValueStaticTrack("scaleZ",object == null ? _loc4_[2].z : object.scaleZ));
            }
         }
         if(_loc3_.numTracks > 0)
         {
            return _loc3_;
         }
         return null;
      }
      
      public function addInstanceController(controller:DaeInstanceController) : void
      {
         if(this.instanceControllers == null)
         {
            this.instanceControllers = new Vector.<DaeInstanceController>();
         }
         this.instanceControllers.push(controller);
      }
      
      private function hasTransformationAnimation() : Boolean
      {
         var _loc3_:DaeChannel = null;
         var _loc4_:Boolean = false;
         var _loc1_:int = 0;
         var _loc2_:int = int(this.channels.length);
         while(_loc1_ < _loc2_)
         {
            _loc3_ = this.channels[_loc1_];
            _loc3_.parse();
            _loc4_ = _loc3_.animatedParam == DaeChannel.PARAM_MATRIX;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_TRANSLATE;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_TRANSLATE_X;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_TRANSLATE_Y;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_TRANSLATE_Z;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_ROTATION_X;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_ROTATION_Y;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_ROTATION_Z;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_SCALE;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_SCALE_X;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_SCALE_Y;
            _loc4_ = (_loc4_) || _loc3_.animatedParam == DaeChannel.PARAM_SCALE_Z;
            if(_loc4_)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      private function constructNodes() : void
      {
         var _loc4_:DaeNode = null;
         var _loc1_:XMLList = data.node;
         var _loc2_:int = _loc1_.length();
         this.nodes = new Vector.<DaeNode>(_loc2_);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new DaeNode(_loc1_[_loc3_],document,this.scene,this);
            if(_loc4_.id != null)
            {
               document.nodes[_loc4_.id] = _loc4_;
            }
            this.nodes[_loc3_] = _loc4_;
            _loc3_++;
         }
      }
      
      internal function registerInstanceControllers() : void
      {
         var _loc2_:int = 0;
         var _loc4_:XML = null;
         var _loc5_:DaeInstanceController = null;
         var _loc6_:Vector.<DaeNode> = null;
         var _loc7_:int = 0;
         var _loc8_:DaeNode = null;
         var _loc9_:int = 0;
         var _loc1_:XMLList = data.instance_controller;
         var _loc3_:int = _loc1_.length();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.skinOrTopmostJoint = true;
            _loc4_ = _loc1_[_loc2_];
            _loc5_ = new DaeInstanceController(_loc4_,document,this);
            if(_loc5_.parse())
            {
               _loc6_ = _loc5_.topmostJoints;
               _loc7_ = int(_loc6_.length);
               if(_loc7_ > 0)
               {
                  _loc8_ = _loc6_[0];
                  _loc8_.addInstanceController(_loc5_);
                  if(this.rootJoint == null)
                  {
                     this.rootJoint = _loc8_;
                  }
                  _loc9_ = 0;
                  while(_loc9_ < _loc7_)
                  {
                     _loc6_[_loc9_].skinOrTopmostJoint = true;
                     _loc9_++;
                  }
               }
            }
            _loc2_++;
         }
         _loc3_ = int(this.nodes.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.nodes[_loc2_].registerInstanceControllers();
            _loc2_++;
         }
      }
      
      public function parseObjects() : Vector.<DaeObject>
      {
         var _loc5_:XML = null;
         var _loc6_:DaeLight = null;
         var _loc7_:DaeGeometry = null;
         var _loc8_:Light3D = null;
         var _loc9_:Matrix3D = null;
         var _loc10_:Vector.<Mesh> = null;
         var _loc11_:int = 0;
         var _loc12_:Mesh = null;
         var _loc1_:Vector.<DaeObject> = new Vector.<DaeObject>();
         var _loc2_:XMLList = data.children();
         var _loc3_:int = 0;
         var _loc4_:int = _loc2_.length();
         while(_loc3_ < _loc4_)
         {
            _loc5_ = _loc2_[_loc3_];
            switch(_loc5_.localName())
            {
               case "instance_light":
                  _loc6_ = document.findLight(_loc5_.@url[0]);
                  if(_loc6_ != null)
                  {
                     _loc8_ = _loc6_.parseLight();
                     if(_loc8_ != null)
                     {
                        _loc8_.name = name;
                        if(_loc6_.revertDirection)
                        {
                           _loc9_ = new Matrix3D();
                           _loc9_.appendRotation(180,Vector3D.X_AXIS);
                           _loc1_.push(new DaeObject(this.applyTransformations(_loc8_,_loc9_)));
                        }
                        else
                        {
                           _loc1_.push(this.applyAnimation(this.applyTransformations(_loc8_)));
                        }
                     }
                  }
                  else
                  {
                     document.logger.logNotFoundError(_loc5_.@url[0]);
                  }
                  break;
               case "instance_geometry":
                  _loc7_ = document.findGeometry(_loc5_.@url[0]);
                  if(_loc7_ != null)
                  {
                     _loc7_.parse();
                     _loc10_ = _loc7_.parseByPrimitives(this.parseInstanceMaterials(_loc5_));
                     _loc11_ = 0;
                     while(_loc11_ < _loc10_.length)
                     {
                        _loc12_ = _loc10_[_loc11_];
                        _loc12_.name = name;
                        _loc1_.push(this.applyAnimation(this.applyTransformations(_loc12_)));
                        _loc11_++;
                     }
                  }
                  else
                  {
                     document.logger.logNotFoundError(_loc5_.@url[0]);
                  }
                  break;
               case "instance_node":
                  document.logger.logInstanceNodeError(_loc5_);
            }
            _loc3_++;
         }
         return _loc1_.length > 0 ? _loc1_ : null;
      }
      
      public function addChannel(channel:DaeChannel) : void
      {
         if(this.channels == null)
         {
            this.channels = new Vector.<DaeChannel>();
         }
         this.channels.push(channel);
      }
      
      public function parseSkins() : Vector.<DaeObject>
      {
         var _loc4_:DaeInstanceController = null;
         var _loc5_:DaeObject = null;
         var _loc6_:Skin = null;
         if(this.instanceControllers == null)
         {
            return null;
         }
         var _loc1_:Vector.<DaeObject> = new Vector.<DaeObject>();
         var _loc2_:int = 0;
         var _loc3_:int = int(this.instanceControllers.length);
         while(_loc2_ < _loc3_)
         {
            _loc4_ = this.instanceControllers[_loc2_];
            _loc4_.parse();
            _loc5_ = _loc4_.parseSkin(this.parseInstanceMaterials(_loc4_.data));
            if(_loc5_ != null)
            {
               _loc6_ = Skin(_loc5_.object);
               _loc6_.name = _loc4_.node.name;
               _loc1_.push(_loc5_);
            }
            _loc2_++;
         }
         return _loc1_.length > 0 ? _loc1_ : null;
      }
      
      public function getNodeBySid(sid:String) : DaeNode
      {
         var _loc5_:int = 0;
         var _loc6_:Vector.<Vector.<DaeNode>> = null;
         var _loc7_:Vector.<DaeNode> = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:DaeNode = null;
         if(sid == this.sid)
         {
            return this;
         }
         var _loc2_:Vector.<Vector.<DaeNode>> = new Vector.<Vector.<DaeNode>>();
         var _loc3_:Vector.<Vector.<DaeNode>> = new Vector.<Vector.<DaeNode>>();
         _loc2_.push(this.nodes);
         var _loc4_:int = int(_loc2_.length);
         loop0:
         while(_loc4_ > 0)
         {
            _loc5_ = 0;
            loop1:
            while(true)
            {
               if(_loc5_ >= _loc4_)
               {
                  _loc6_ = _loc2_;
                  _loc2_ = _loc3_;
                  _loc3_ = _loc6_;
                  _loc3_.length = 0;
                  _loc4_ = int(_loc2_.length);
                  continue loop0;
               }
               _loc7_ = _loc2_[_loc5_];
               _loc8_ = int(_loc7_.length);
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  _loc10_ = _loc7_[_loc9_];
                  if(_loc10_.sid == sid)
                  {
                     break loop1;
                  }
                  if(_loc10_.nodes.length > 0)
                  {
                     _loc3_.push(_loc10_.nodes);
                  }
                  _loc9_++;
               }
               _loc5_++;
            }
            return _loc10_;
         }
         return null;
      }
      
      private function parseInstanceMaterials(geometry:XML) : Object
      {
         var _loc6_:DaeInstanceMaterial = null;
         var _loc2_:Object = new Object();
         var _loc3_:XMLList = geometry.bind_material.technique_common.instance_material;
         var _loc4_:int = 0;
         var _loc5_:int = _loc3_.length();
         while(_loc4_ < _loc5_)
         {
            _loc6_ = new DaeInstanceMaterial(_loc3_[_loc4_],document);
            _loc2_[_loc6_.symbol] = _loc6_;
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function createValueStaticTrack(property:String, value:Number) : Track
      {
         var _loc3_:NumberTrack = new NumberTrack(this.animName,property);
         _loc3_.addKey(0,value);
         return _loc3_;
      }
      
      public function createStaticTransformTrack() : TransformTrack
      {
         var _loc1_:TransformTrack = new TransformTrack(this.animName);
         _loc1_.addKey(0,this.getMatrix());
         return _loc1_;
      }
      
      public function applyAnimation(object:Object3D) : DaeObject
      {
         var _loc2_:AnimationClip = this.parseAnimation(object);
         if(_loc2_ == null)
         {
            return new DaeObject(object);
         }
         object.name = this.animName;
         _loc2_.attach(object);
         return new DaeObject(object,_loc2_);
      }
      
      private function getMatrix(initialMatrix:Matrix3D = null) : Matrix3D
      {
         var _loc3_:Array = null;
         var _loc6_:XML = null;
         var _loc7_:XML = null;
         var _loc2_:Matrix3D = initialMatrix == null ? new Matrix3D() : initialMatrix;
         var _loc4_:XMLList = data.children();
         var _loc5_:* = int(_loc4_.length() - 1);
         for(; _loc5_ >= 0; _loc5_--)
         {
            _loc6_ = _loc4_[_loc5_];
            _loc7_ = _loc6_.@sid[0];
            if(_loc7_ != null && _loc7_.toString() == "post-rotationY")
            {
               continue;
            }
            switch(_loc6_.localName())
            {
               case "scale":
                  _loc3_ = parseNumbersArray(_loc6_);
                  _loc2_.appendScale(_loc3_[0],_loc3_[1],_loc3_[2]);
                  break;
               case "rotate":
                  _loc3_ = parseNumbersArray(_loc6_);
                  _loc2_.appendRotation(_loc3_[3],new Vector3D(_loc3_[0],_loc3_[1],_loc3_[2]));
                  break;
               case "translate":
                  _loc3_ = parseNumbersArray(_loc6_);
                  _loc2_.appendTranslation(_loc3_[0],_loc3_[1],_loc3_[2]);
                  break;
               case "matrix":
                  _loc3_ = parseNumbersArray(_loc6_);
                  _loc2_.append(new Matrix3D(Vector.<Number>([_loc3_[0],_loc3_[4],_loc3_[8],_loc3_[12],_loc3_[1],_loc3_[5],_loc3_[9],_loc3_[13],_loc3_[2],_loc3_[6],_loc3_[10],_loc3_[14],_loc3_[3],_loc3_[7],_loc3_[11],_loc3_[15]])));
                  break;
               case "skew":
                  document.logger.logSkewError(_loc6_);
                  break;
               case "lookat":
            }
         }
         return _loc2_;
      }
      
      private function createClip(tracks:Vector.<Track>) : AnimationClip
      {
         var _loc2_:AnimationClip = new AnimationClip();
         var _loc3_:int = 0;
         var _loc4_:int = int(tracks.length);
         while(_loc3_ < _loc4_)
         {
            _loc2_.addTrack(tracks[_loc3_]);
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function get animName() : String
      {
         var _loc1_:String = this.name;
         return _loc1_ == null ? this.id : _loc1_;
      }
      
      public function get layer() : String
      {
         var _loc1_:XML = data.@layer[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
   }
}

