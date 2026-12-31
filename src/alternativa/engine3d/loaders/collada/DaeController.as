package alternativa.engine3d.loaders.collada
{
   import alternativa.engine3d.animation.AnimationClip;
   import alternativa.engine3d.objects.Skin;
   import alternativa.engine3d.objects.Joint;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Vertex;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.*;
   import flash.geom.Matrix3D;
   import flash.utils.Dictionary;
   
   use namespace alternativa3d;
   use namespace collada;
   
   public class DaeController extends DaeElement
   {
      
      private var jointsBindMatrices:Vector.<Vector.<Number>>;
      
      private var vcounts:Array;
      
      private var weightsInput:DaeInput;
      
      private var jointsInput:DaeInput;
      
      private var inputsStride:int;
      
      private var indices:Array;
      
      public function DaeController(data:XML, document:DaeDocument)
      {
         super(data,document);
      }
      
      override protected function parseImplementation() : Boolean
      {
         var _loc1_:XML = data.skin.vertex_weights[0];
         if(_loc1_ == null)
         {
            return false;
         }
         var _loc2_:XML = _loc1_.vcount[0];
         if(_loc2_ == null)
         {
            return false;
         }
         this.vcounts = parseIntsArray(_loc2_);
         var _loc3_:XML = _loc1_.v[0];
         if(_loc3_ == null)
         {
            return false;
         }
         this.indices = parseIntsArray(_loc3_);
         this.parseInputs();
         this.parseJointsBindMatrices();
         return true;
      }
      
      private function collectRenderedJoints(joints:Vector.<DaeObject>, numJoints:int) : Vector.<Joint>
      {
         var _loc3_:Vector.<Joint> = new Vector.<Joint>();
         var _loc4_:int = 0;
         while(_loc4_ < numJoints)
         {
            _loc3_[_loc4_] = Joint(joints[_loc4_].object);
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function setJointsBindMatrices(animatedJoints:Vector.<DaeObject>) : void
      {
         var _loc4_:DaeObject = null;
         var _loc5_:Vector.<Number> = null;
         var _loc2_:int = 0;
         var _loc3_:int = int(this.jointsBindMatrices.length);
         while(_loc2_ < _loc3_)
         {
            _loc4_ = animatedJoints[_loc2_];
            _loc5_ = this.jointsBindMatrices[_loc2_];
            Joint(_loc4_.object).setBindingMatrix(new Matrix3D(Vector.<Number>([_loc5_[0],_loc5_[4],_loc5_[8],_loc5_[12],_loc5_[1],_loc5_[5],_loc5_[9],_loc5_[13],_loc5_[2],_loc5_[6],_loc5_[10],_loc5_[14],_loc5_[3],_loc5_[7],_loc5_[11],_loc5_[15]])));
            _loc2_++;
         }
      }
      
      public function parseSkin(materials:Object, topmostJoints:Vector.<DaeNode>, skeletons:Vector.<DaeNode>) : DaeObject
      {
         var _loc5_:Skin = null;
         var _loc6_:DaeGeometry = null;
         var _loc7_:Geometry = null;
         var _loc8_:Vector.<Vertex> = null;
         var _loc9_:Vector.<DaeObject> = null;
         var _loc4_:XML = data.skin[0];
         if(_loc4_ != null)
         {
            _loc5_ = new Skin();
            _loc6_ = this.geometry;
            if(_loc6_ != null)
            {
               _loc6_.parse();
               _loc7_ = new Geometry();
               _loc8_ = _loc6_.fillInMesh(_loc7_,materials);
               this.applyBindShapeMatrix(_loc7_);
               _loc9_ = this.addJointsToSkin(_loc5_,topmostJoints,this.findNodes(skeletons));
               this.setJointsBindMatrices(_loc9_);
               this.linkVerticesToJoints(_loc9_,_loc8_);
               _loc6_.cleanVertices(_loc7_);
               _loc5_.geometry = _loc7_;
               _loc5_.renderedJoints = this.collectRenderedJoints(_loc9_,this.jointsBindMatrices.length);
               _loc5_.material = _loc6_.getAnyMaterial(materials);
               _loc5_.calculateBounds();
               return new DaeObject(_loc5_,this.mergeJointsClips(_loc5_,_loc9_));
            }
            _loc5_.calculateBounds();
            return new DaeObject(_loc5_);
         }
         return null;
      }
      
      private function parseJointsBindMatrices() : void
      {
         var jointsXML:XML = null;
         var jointsSource:DaeSource = null;
         var stride:int = 0;
         var count:int = 0;
         var i:int = 0;
         var index:int = 0;
         var matrix:Vector.<Number> = null;
         var j:int = 0;
         jointsXML = data.skin.joints.input.(@semantic == "INV_BIND_MATRIX")[0];
         if(jointsXML != null)
         {
            jointsSource = document.findSource(jointsXML.@source[0]);
            if(jointsSource != null)
            {
               if(jointsSource.parse() && jointsSource.numbers != null && jointsSource.stride >= 16)
               {
                  stride = jointsSource.stride;
                  count = jointsSource.numbers.length / stride;
                  this.jointsBindMatrices = new Vector.<Vector.<Number>>(count);
                  i = 0;
                  while(i < count)
                  {
                     index = stride * i;
                     matrix = new Vector.<Number>(16);
                     this.jointsBindMatrices[i] = matrix;
                     j = 0;
                     while(j < 16)
                     {
                        matrix[j] = jointsSource.numbers[int(index + j)];
                        j++;
                     }
                     i++;
                  }
               }
            }
            else
            {
               document.logger.logNotFoundError(jointsXML.@source[0]);
            }
         }
      }
      
      private function addJointChildren(parent:Joint, animatedJoints:Vector.<DaeObject>, parentNode:DaeNode, nodes:Dictionary) : void
      {
         var _loc5_:DaeObject = null;
         var _loc9_:DaeNode = null;
         var _loc10_:Joint = null;
         var _loc6_:Vector.<DaeNode> = parentNode.nodes;
         var _loc7_:int = 0;
         var _loc8_:int = int(_loc6_.length);
         while(_loc7_ < _loc8_)
         {
            _loc9_ = _loc6_[_loc7_];
            if(_loc9_ in nodes)
            {
               _loc10_ = new Joint();
               _loc10_.name = _loc9_.name;
               _loc5_ = _loc9_.applyAnimation(_loc9_.applyTransformations(_loc10_));
               _loc5_.jointNode = _loc9_;
               animatedJoints[nodes[_loc9_]] = _loc5_;
               parent.addJoint(_loc10_);
               this.addJointChildren(_loc10_,animatedJoints,_loc9_,nodes);
            }
            else if(this.hasJointInDescendants(_loc9_,nodes))
            {
               _loc10_ = new Joint();
               _loc10_.name = _loc9_.name;
               _loc5_ = _loc9_.applyAnimation(_loc9_.applyTransformations(_loc10_));
               _loc5_.jointNode = _loc9_;
               animatedJoints.push(_loc5_);
               parent.addJoint(_loc10_);
               this.addJointChildren(_loc10_,animatedJoints,_loc9_,nodes);
            }
            _loc7_++;
         }
      }
      
      private function hasJointInDescendants(parentNode:DaeNode, nodes:Dictionary) : Boolean
      {
         var _loc6_:DaeNode = null;
         var _loc3_:Vector.<DaeNode> = parentNode.nodes;
         var _loc4_:int = 0;
         var _loc5_:int = int(_loc3_.length);
         while(_loc4_ < _loc5_)
         {
            _loc6_ = _loc3_[_loc4_];
            if(_loc6_ in nodes || this.hasJointInDescendants(_loc6_,nodes))
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function findRootJointNodes(skeletons:Vector.<DaeNode>) : Vector.<DaeNode>
      {
         var _loc5_:Dictionary = null;
         var _loc6_:Vector.<DaeNode> = null;
         var _loc7_:DaeNode = null;
         var _loc2_:Vector.<DaeNode> = this.findNodes(skeletons);
         var _loc3_:int = 0;
         var _loc4_:int = int(_loc2_.length);
         if(_loc4_ > 0)
         {
            _loc5_ = new Dictionary();
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               _loc5_[_loc2_[_loc3_]] = _loc3_;
               _loc3_++;
            }
            _loc6_ = new Vector.<DaeNode>();
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               _loc7_ = _loc2_[_loc3_];
               if(this.isRootJointNode(_loc7_,_loc5_))
               {
                  _loc6_.push(_loc7_);
               }
               _loc3_++;
            }
            return _loc6_;
         }
         return null;
      }
      
      private function addRootJointToSkin(skin:Skin, node:DaeNode, animatedJoints:Vector.<DaeObject>, nodes:Dictionary) : DaeObject
      {
         var _loc5_:Joint = new Joint();
         _loc5_.name = node.name;
         skin.addJoint(_loc5_);
         var _loc6_:DaeObject = node.applyAnimation(node.applyTransformations(_loc5_));
         _loc6_.jointNode = node;
         if(node in nodes)
         {
            animatedJoints[nodes[node]] = _loc6_;
         }
         else
         {
            animatedJoints.push(_loc6_);
         }
         return _loc6_;
      }
      
      private function isRootJointNode(node:DaeNode, nodes:Dictionary) : Boolean
      {
         var _loc3_:DaeNode = node.parent;
         while(_loc3_ != null)
         {
            if(_loc3_ in nodes)
            {
               return false;
            }
            _loc3_ = _loc3_.parent;
         }
         return true;
      }
      
      private function hasJointsAnimation(joints:Vector.<DaeObject>) : Boolean
      {
         var _loc4_:DaeObject = null;
         var _loc2_:int = 0;
         var _loc3_:int = int(joints.length);
         while(_loc2_ < _loc3_)
         {
            _loc4_ = joints[_loc2_];
            if(_loc4_.animation != null)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function mergeJointsClips(skin:Skin, joints:Vector.<DaeObject>) : AnimationClip
      {
         var _loc7_:DaeObject = null;
         var _loc8_:AnimationClip = null;
         var _loc9_:Object3D = null;
         var _loc10_:int = 0;
         if(!this.hasJointsAnimation(joints))
         {
            return null;
         }
         var _loc3_:AnimationClip = new AnimationClip();
         var _loc4_:Array = [skin];
         var _loc5_:int = 0;
         var _loc6_:int = int(joints.length);
         while(_loc5_ < _loc6_)
         {
            _loc7_ = joints[_loc5_];
            _loc8_ = _loc7_.animation;
            if(_loc8_ != null)
            {
               _loc10_ = 0;
               while(_loc10_ < _loc8_.numTracks)
               {
                  _loc3_.addTrack(_loc8_.getTrackAt(_loc10_));
                  _loc10_++;
               }
            }
            else
            {
               _loc3_.addTrack(_loc7_.jointNode.createStaticTransformTrack());
            }
            _loc9_ = _loc7_.object;
            _loc9_.name = _loc7_.jointNode.animName;
            _loc4_.push(_loc9_);
            _loc5_++;
         }
         _loc3_._objects = _loc4_;
         return _loc3_;
      }
      
      private function findNode(nodeName:String, skeletons:Vector.<DaeNode>) : DaeNode
      {
         var _loc5_:DaeNode = null;
         var _loc3_:int = int(skeletons.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = skeletons[_loc4_].getNodeBySid(nodeName);
            if(_loc5_ != null)
            {
               return _loc5_;
            }
            _loc4_++;
         }
         return null;
      }
      
      private function linkVertexToJoint(jointIndex:int, vertex:Vertex, weight:Number) : void
      {
         if(vertex._jointsIndices == null)
         {
            vertex._jointsIndices = new Vector.<uint>();
            vertex._jointsWeights = new Vector.<Number>();
         }
         vertex._jointsIndices.push(jointIndex);
         vertex._jointsWeights.push(weight);
         while(true)
         {
            vertex = vertex.value;
            if(vertex == null)
            {
               break;
            }
            if(vertex._jointsIndices == null)
            {
               vertex._jointsIndices = new Vector.<uint>();
               vertex._jointsWeights = new Vector.<Number>();
            }
            vertex._jointsIndices.push(jointIndex);
            vertex._jointsWeights.push(weight);
         }
      }
      
      private function get geometry() : DaeGeometry
      {
         var _loc1_:DaeGeometry = document.findGeometry(data.skin.@source[0]);
         if(_loc1_ == null)
         {
            document.logger.logNotFoundError(data.@source[0]);
         }
         return _loc1_;
      }
      
      private function linkVerticesToJoints(animatedJoints:Vector.<DaeObject>, vertices:Vector.<Vertex>) : void
      {
         var _loc11_:Vertex = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:Number = NaN;
         var _loc3_:int = this.jointsInput.offset;
         var _loc4_:int = this.weightsInput.offset;
         var _loc5_:DaeSource = this.weightsInput.prepareSource(1);
         var _loc6_:Vector.<Number> = _loc5_.numbers;
         var _loc7_:int = _loc5_.stride;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = int(vertices.length);
         while(_loc9_ < _loc10_)
         {
            _loc11_ = vertices[_loc9_];
            _loc12_ = int(this.vcounts[_loc9_]);
            _loc13_ = 0;
            while(_loc13_ < _loc12_)
            {
               _loc14_ = this.inputsStride * (_loc8_ + _loc13_);
               _loc15_ = int(this.indices[int(_loc14_ + _loc3_)]);
               if(_loc15_ >= 0)
               {
                  _loc16_ = int(this.indices[int(_loc14_ + _loc4_)]);
                  _loc17_ = _loc6_[int(_loc7_ * _loc16_)];
                  this.linkVertexToJoint(_loc15_,_loc11_,_loc17_);
               }
               _loc13_++;
            }
            _loc8_ += _loc12_;
            _loc9_++;
         }
      }
      
      private function findNodes(param1:Vector.<DaeNode>) : Vector.<DaeNode>
      {
         var jointsXML:XML = null;
         var jointsSource:DaeSource = null;
         var stride:int = 0;
         var count:int = 0;
         var nodes:Vector.<DaeNode> = null;
         var i:int = 0;
         var node:DaeNode = null;
         var skeletons:Vector.<DaeNode> = param1;
         jointsXML = data.skin.joints.input.(@semantic == "JOINT")[0];
         if(jointsXML != null)
         {
            jointsSource = document.findSource(jointsXML.@source[0]);
            if(jointsSource != null)
            {
               if(jointsSource.parse() && jointsSource.names != null)
               {
                  stride = jointsSource.stride;
                  count = jointsSource.names.length / stride;
                  nodes = new Vector.<DaeNode>(count);
                  i = 0;
                  while(i < count)
                  {
                     node = this.findNode(jointsSource.names[int(stride * i)],skeletons);
                     if(node == null)
                     {
                     }
                     nodes[i] = node;
                     i++;
                  }
                  return nodes;
               }
            }
            else
            {
               document.logger.logNotFoundError(jointsXML.@source[0]);
            }
         }
         return null;
      }
      
      private function addJointsToSkin(skin:Skin, topmostJoints:Vector.<DaeNode>, nodes:Vector.<DaeNode>) : Vector.<DaeObject>
      {
         var _loc6_:int = 0;
         var _loc9_:DaeNode = null;
         var _loc10_:DaeObject = null;
         var _loc4_:Dictionary = new Dictionary();
         var _loc5_:int = int(nodes.length);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_[nodes[_loc6_]] = _loc6_;
            _loc6_++;
         }
         var _loc7_:Vector.<DaeObject> = new Vector.<DaeObject>(_loc5_);
         var _loc8_:int = int(topmostJoints.length);
         _loc6_ = 0;
         while(_loc6_ < _loc8_)
         {
            _loc9_ = topmostJoints[_loc6_];
            _loc10_ = this.addRootJointToSkin(skin,_loc9_,_loc7_,_loc4_);
            this.addJointChildren(Joint(_loc10_.object),_loc7_,_loc9_,_loc4_);
            _loc6_++;
         }
         return _loc7_;
      }
      
      private function parseInputs() : void
      {
         var _loc5_:DaeInput = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc1_:XMLList = data.skin.vertex_weights.input;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = _loc1_.length();
         for(; _loc3_ < _loc4_; _loc7_ = _loc5_.offset,_loc2_ = _loc7_ > _loc2_ ? _loc7_ : _loc2_,_loc3_++)
         {
            _loc5_ = new DaeInput(_loc1_[_loc3_],document);
            _loc6_ = _loc5_.semantic;
            if(_loc6_ == null)
            {
               continue;
            }
            switch(_loc6_)
            {
               case "JOINT":
                  if(this.jointsInput == null)
                  {
                     this.jointsInput = _loc5_;
                  }
                  break;
               case "WEIGHT":
                  if(this.weightsInput == null)
                  {
                     this.weightsInput = _loc5_;
                  }
            }
         }
         this.inputsStride = _loc2_ + 1;
      }
      
      private function applyBindShapeMatrix(geometry:Geometry) : void
      {
         var _loc3_:Array = null;
         var _loc2_:XML = data.skin.bind_shape_matrix[0];
         if(_loc2_ != null)
         {
            _loc3_ = parseNumbersArray(_loc2_);
            if(_loc3_.length >= 16)
            {
               geometry.transform(new Matrix3D(Vector.<Number>([_loc3_[0],_loc3_[4],_loc3_[8],_loc3_[12],_loc3_[1],_loc3_[5],_loc3_[9],_loc3_[13],_loc3_[2],_loc3_[6],_loc3_[10],_loc3_[14],_loc3_[3],_loc3_[7],_loc3_[11],_loc3_[15]])));
            }
         }
      }
   }
}

