package alternativa.physics.collision
{
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionKdTree
   {
      
      private static const nodeBoundBoxThreshold:BoundBox = new BoundBox();
      
      private static const splitCoordsX:Vector.<Number> = new Vector.<Number>();
      
      private static const splitCoordsY:Vector.<Number> = new Vector.<Number>();
      
      private static const splitCoordsZ:Vector.<Number> = new Vector.<Number>();
      
      private static const _nodeBB:Vector.<Number> = new Vector.<Number>(6);
      
      private static const _bb:Vector.<Number> = new Vector.<Number>(6);
      
      public var threshold:Number = 0.1;
      
      public var minPrimitivesPerNode:int = 1;
      
      public var rootNode:CollisionKdNode;
      
      public var staticChildren:Vector.<CollisionPrimitive>;
      
      public var numStaticChildren:int;
      
      public var staticBoundBoxes:Vector.<BoundBox> = new Vector.<BoundBox>();
      
      private var splitAxis:int;
      
      private var splitCoord:Number;
      
      private var splitCost:Number;
      
      public function CollisionKdTree()
      {
         super();
      }
      
      public function createTree(collisionPrimitives:Vector.<CollisionPrimitive>, boundBox:BoundBox = null) : void
      {
         var _loc5_:CollisionPrimitive = null;
         var _loc6_:BoundBox = null;
         this.staticChildren = collisionPrimitives.concat();
         this.numStaticChildren = this.staticChildren.length;
         this.rootNode = new CollisionKdNode();
         this.rootNode.indices = new Vector.<int>();
         var _loc3_:BoundBox = this.rootNode.boundBox = boundBox != null ? boundBox : new BoundBox();
         var _loc4_:int = 0;
         while(_loc4_ < this.numStaticChildren)
         {
            _loc5_ = this.staticChildren[_loc4_];
            _loc6_ = this.staticBoundBoxes[_loc4_] = _loc5_.calculateAABB();
            _loc3_.addBoundBox(_loc6_);
            this.rootNode.indices[_loc4_] = _loc4_;
            _loc4_++;
         }
         this.staticBoundBoxes.length = this.numStaticChildren;
         this.splitNode(this.rootNode);
         splitCoordsX.length = splitCoordsY.length = splitCoordsZ.length = 0;
      }
      
      private function splitNode(node:CollisionKdNode) : void
      {
         var _loc4_:BoundBox = null;
         var _loc6_:int = 0;
         var _loc7_:* = 0;
         var _loc15_:BoundBox = null;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc2_:Vector.<int> = node.indices;
         var _loc3_:int = int(_loc2_.length);
         if(_loc3_ <= this.minPrimitivesPerNode)
         {
            return;
         }
         _loc4_ = node.boundBox;
         nodeBoundBoxThreshold.minX = _loc4_.minX + this.threshold;
         nodeBoundBoxThreshold.minY = _loc4_.minY + this.threshold;
         nodeBoundBoxThreshold.minZ = _loc4_.minZ + this.threshold;
         nodeBoundBoxThreshold.maxX = _loc4_.maxX - this.threshold;
         nodeBoundBoxThreshold.maxY = _loc4_.maxY - this.threshold;
         nodeBoundBoxThreshold.maxZ = _loc4_.maxZ - this.threshold;
         var _loc5_:Number = this.threshold * 2;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc15_ = this.staticBoundBoxes[_loc2_[_loc6_]];
            if(_loc15_.maxX - _loc15_.minX <= _loc5_)
            {
               if(_loc15_.minX <= nodeBoundBoxThreshold.minX)
               {
                  var _loc18_:Number;
                  splitCoordsX[_loc18_ = _loc8_++] = _loc4_.minX;
               }
               else if(_loc15_.maxX >= nodeBoundBoxThreshold.maxX)
               {
                  splitCoordsX[_loc18_ = _loc8_++] = _loc4_.maxX;
               }
               else
               {
                  splitCoordsX[_loc18_ = _loc8_++] = (_loc15_.minX + _loc15_.maxX) * 0.5;
               }
            }
            else
            {
               if(_loc15_.minX > nodeBoundBoxThreshold.minX)
               {
                  splitCoordsX[_loc18_ = _loc8_++] = _loc15_.minX;
               }
               if(_loc15_.maxX < nodeBoundBoxThreshold.maxX)
               {
                  splitCoordsX[_loc18_ = _loc8_++] = _loc15_.maxX;
               }
            }
            if(_loc15_.maxY - _loc15_.minY <= _loc5_)
            {
               if(_loc15_.minY <= nodeBoundBoxThreshold.minY)
               {
                  splitCoordsY[_loc18_ = _loc9_++] = _loc4_.minY;
               }
               else if(_loc15_.maxY >= nodeBoundBoxThreshold.maxY)
               {
                  splitCoordsY[_loc18_ = _loc9_++] = _loc4_.maxY;
               }
               else
               {
                  splitCoordsY[_loc18_ = _loc9_++] = (_loc15_.minY + _loc15_.maxY) * 0.5;
               }
            }
            else
            {
               if(_loc15_.minY > nodeBoundBoxThreshold.minY)
               {
                  splitCoordsY[_loc18_ = _loc9_++] = _loc15_.minY;
               }
               if(_loc15_.maxY < nodeBoundBoxThreshold.maxY)
               {
                  splitCoordsY[_loc18_ = _loc9_++] = _loc15_.maxY;
               }
            }
            if(_loc15_.maxZ - _loc15_.minZ <= _loc5_)
            {
               if(_loc15_.minZ <= nodeBoundBoxThreshold.minZ)
               {
                  splitCoordsZ[_loc18_ = _loc10_++] = _loc4_.minZ;
               }
               else if(_loc15_.maxZ >= nodeBoundBoxThreshold.maxZ)
               {
                  splitCoordsZ[_loc18_ = _loc10_++] = _loc4_.maxZ;
               }
               else
               {
                  splitCoordsZ[_loc18_ = _loc10_++] = (_loc15_.minZ + _loc15_.maxZ) * 0.5;
               }
            }
            else
            {
               if(_loc15_.minZ > nodeBoundBoxThreshold.minZ)
               {
                  splitCoordsZ[_loc18_ = _loc10_++] = _loc15_.minZ;
               }
               if(_loc15_.maxZ < nodeBoundBoxThreshold.maxZ)
               {
                  splitCoordsZ[_loc18_ = _loc10_++] = _loc15_.maxZ;
               }
            }
            _loc6_++;
         }
         this.splitAxis = -1;
         this.splitCost = 1e+308;
         _nodeBB[0] = _loc4_.minX;
         _nodeBB[1] = _loc4_.minY;
         _nodeBB[2] = _loc4_.minZ;
         _nodeBB[3] = _loc4_.maxX;
         _nodeBB[4] = _loc4_.maxY;
         _nodeBB[5] = _loc4_.maxZ;
         this.checkNodeAxis(node,0,_loc8_,splitCoordsX,_nodeBB);
         this.checkNodeAxis(node,1,_loc9_,splitCoordsY,_nodeBB);
         this.checkNodeAxis(node,2,_loc10_,splitCoordsZ,_nodeBB);
         if(this.splitAxis < 0)
         {
            return;
         }
         var _loc11_:Boolean = this.splitAxis == 0;
         var _loc12_:Boolean = this.splitAxis == 1;
         node.axis = this.splitAxis;
         node.coord = this.splitCoord;
         node.negativeNode = new CollisionKdNode();
         node.negativeNode.parent = node;
         node.negativeNode.boundBox = _loc4_.clone();
         node.positiveNode = new CollisionKdNode();
         node.positiveNode.parent = node;
         node.positiveNode.boundBox = _loc4_.clone();
         if(_loc11_)
         {
            node.negativeNode.boundBox.maxX = node.positiveNode.boundBox.minX = this.splitCoord;
         }
         else if(_loc12_)
         {
            node.negativeNode.boundBox.maxY = node.positiveNode.boundBox.minY = this.splitCoord;
         }
         else
         {
            node.negativeNode.boundBox.maxZ = node.positiveNode.boundBox.minZ = this.splitCoord;
         }
         var _loc13_:Number = this.splitCoord - this.threshold;
         var _loc14_:Number = this.splitCoord + this.threshold;
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc15_ = this.staticBoundBoxes[_loc2_[_loc6_]];
            _loc16_ = _loc11_ ? _loc15_.minX : (_loc12_ ? _loc15_.minY : _loc15_.minZ);
            _loc17_ = _loc11_ ? _loc15_.maxX : (_loc12_ ? _loc15_.maxY : _loc15_.maxZ);
            if(_loc17_ <= _loc14_)
            {
               if(_loc16_ < _loc13_)
               {
                  if(node.negativeNode.indices == null)
                  {
                     node.negativeNode.indices = new Vector.<int>();
                  }
                  node.negativeNode.indices.push(_loc2_[_loc6_]);
                  _loc2_[_loc6_] = -1;
               }
               else
               {
                  if(node.splitIndices == null)
                  {
                     node.splitIndices = new Vector.<int>();
                  }
                  node.splitIndices.push(_loc2_[_loc6_]);
                  _loc2_[_loc6_] = -1;
               }
            }
            else if(_loc16_ >= _loc13_)
            {
               if(node.positiveNode.indices == null)
               {
                  node.positiveNode.indices = new Vector.<int>();
               }
               node.positiveNode.indices.push(_loc2_[_loc6_]);
               _loc2_[_loc6_] = -1;
            }
            _loc6_++;
         }
         _loc6_ = 0;
         _loc7_ = 0;
         while(_loc6_ < _loc3_)
         {
            if(_loc2_[_loc6_] >= 0)
            {
               _loc2_[_loc18_ = _loc7_++] = _loc2_[_loc6_];
            }
            _loc6_++;
         }
         if(_loc7_ > 0)
         {
            _loc2_.length = _loc7_;
         }
         else
         {
            node.indices = null;
         }
         if(node.splitIndices != null)
         {
            node.splitTree = new CollisionKdTree2D(this,node);
            node.splitTree.createTree();
         }
         if(node.negativeNode.indices != null)
         {
            this.splitNode(node.negativeNode);
         }
         if(node.positiveNode.indices != null)
         {
            this.splitNode(node.positiveNode);
         }
      }
      
      private function checkNodeAxis(node:CollisionKdNode, axis:int, numSplitCoords:int, splitCoords:Vector.<Number>, bb:Vector.<Number>) : void
      {
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:Boolean = false;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:Number = NaN;
         var _loc21_:BoundBox = null;
         var _loc6_:int = (axis + 1) % 3;
         var _loc7_:int = (axis + 2) % 3;
         var _loc8_:Number = (bb[_loc6_ + 3] - bb[_loc6_]) * (bb[_loc7_ + 3] - bb[_loc7_]);
         var _loc9_:int = 0;
         while(_loc9_ < numSplitCoords)
         {
            _loc10_ = splitCoords[_loc9_];
            if(!isNaN(_loc10_))
            {
               _loc11_ = _loc10_ - this.threshold;
               _loc12_ = _loc10_ + this.threshold;
               _loc13_ = _loc8_ * (_loc10_ - bb[axis]);
               _loc14_ = _loc8_ * (bb[int(axis + 3)] - _loc10_);
               _loc15_ = 0;
               _loc16_ = 0;
               _loc17_ = false;
               _loc18_ = int(node.indices.length);
               _loc19_ = 0;
               while(_loc19_ < _loc18_)
               {
                  _loc21_ = this.staticBoundBoxes[node.indices[_loc19_]];
                  _bb[0] = _loc21_.minX;
                  _bb[1] = _loc21_.minY;
                  _bb[2] = _loc21_.minZ;
                  _bb[3] = _loc21_.maxX;
                  _bb[4] = _loc21_.maxY;
                  _bb[5] = _loc21_.maxZ;
                  if(_bb[axis + 3] <= _loc12_)
                  {
                     if(_bb[axis] < _loc11_)
                     {
                        _loc15_++;
                     }
                  }
                  else
                  {
                     if(_bb[axis] < _loc11_)
                     {
                        _loc17_ = true;
                        break;
                     }
                     _loc16_++;
                  }
                  _loc19_++;
               }
               _loc20_ = _loc13_ * _loc15_ + _loc14_ * _loc16_;
               if(!_loc17_)
               {
                  if(_loc20_ < this.splitCost)
                  {
                     this.splitAxis = axis;
                     this.splitCost = _loc20_;
                     this.splitCoord = _loc10_;
                  }
               }
               _loc19_ = _loc9_ + 1;
               while(_loc19_ < numSplitCoords)
               {
                  if(splitCoords[_loc19_] >= _loc10_ - this.threshold && splitCoords[_loc19_] <= _loc10_ + this.threshold)
                  {
                     splitCoords[_loc19_] = NaN;
                  }
                  _loc19_++;
               }
            }
            _loc9_++;
         }
      }
      
      public function traceTree() : void
      {
         this.traceNode("",this.rootNode);
      }
      
      private function traceNode(str:String, node:CollisionKdNode) : void
      {
         if(node == null)
         {
            return;
         }
         trace(str,node.axis == -1 ? "end" : (node.axis == 0 ? "X" : (node.axis == 1 ? "Y" : "Z")),"splitCoord=" + this.splitCoord,"bound",node.boundBox,"objs:",node.indices);
         this.traceNode(str + "-",node.negativeNode);
         this.traceNode(str + "+",node.positiveNode);
      }
   }
}

