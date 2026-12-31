package alternativa.physics.collision
{
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionKdTree2D
   {
      
      private static const nodeBoundBoxThreshold:BoundBox = new BoundBox();
      
      private static const splitCoordsX:Vector.<Number> = new Vector.<Number>();
      
      private static const splitCoordsY:Vector.<Number> = new Vector.<Number>();
      
      private static const splitCoordsZ:Vector.<Number> = new Vector.<Number>();
      
      private static const _nodeBB:Vector.<Number> = new Vector.<Number>(6);
      
      private static const _bb:Vector.<Number> = new Vector.<Number>(6);
      
      public var threshold:Number = 0.1;
      
      public var minPrimitivesPerNode:int = 1;
      
      public var parentTree:CollisionKdTree;
      
      public var parentNode:CollisionKdNode;
      
      public var rootNode:CollisionKdNode;
      
      private var splitAxis:int;
      
      private var splitCost:Number;
      
      private var splitCoord:Number;
      
      public function CollisionKdTree2D(parentTree:CollisionKdTree, parentNode:CollisionKdNode)
      {
         super();
         this.parentTree = parentTree;
         this.parentNode = parentNode;
      }
      
      public function createTree() : void
      {
         this.rootNode = new CollisionKdNode();
         this.rootNode.boundBox = this.parentNode.boundBox.clone();
         this.rootNode.indices = new Vector.<int>();
         var _loc1_:int = int(this.parentNode.splitIndices.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.rootNode.indices[_loc2_] = this.parentNode.splitIndices[_loc2_];
            _loc2_++;
         }
         this.splitNode(this.rootNode);
         splitCoordsX.length = splitCoordsY.length = splitCoordsZ.length = 0;
      }
      
      private function splitNode(node:CollisionKdNode) : void
      {
         var _loc2_:Vector.<int> = null;
         var _loc3_:int = 0;
         var _loc4_:* = 0;
         var _loc5_:BoundBox = null;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         var _loc16_:BoundBox = null;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         if(node.indices.length <= this.minPrimitivesPerNode)
         {
            return;
         }
         _loc2_ = node.indices;
         _loc5_ = node.boundBox;
         nodeBoundBoxThreshold.minX = _loc5_.minX + this.threshold;
         nodeBoundBoxThreshold.minY = _loc5_.minY + this.threshold;
         nodeBoundBoxThreshold.minZ = _loc5_.minZ + this.threshold;
         nodeBoundBoxThreshold.maxX = _loc5_.maxX - this.threshold;
         nodeBoundBoxThreshold.maxY = _loc5_.maxY - this.threshold;
         nodeBoundBoxThreshold.maxZ = _loc5_.maxZ - this.threshold;
         var _loc6_:Number = this.threshold * 2;
         var _loc7_:Vector.<BoundBox> = this.parentTree.staticBoundBoxes;
         var _loc11_:int = int(_loc2_.length);
         _loc3_ = 0;
         while(_loc3_ < _loc11_)
         {
            _loc16_ = _loc7_[_loc2_[_loc3_]];
            if(this.parentNode.axis != 0)
            {
               if(_loc16_.minX > nodeBoundBoxThreshold.minX)
               {
                  var _loc19_:Number;
                  splitCoordsX[_loc19_ = _loc8_++] = _loc16_.minX;
               }
               if(_loc16_.maxX < nodeBoundBoxThreshold.maxX)
               {
                  splitCoordsX[_loc19_ = _loc8_++] = _loc16_.maxX;
               }
            }
            if(this.parentNode.axis != 1)
            {
               if(_loc16_.minY > nodeBoundBoxThreshold.minY)
               {
                  splitCoordsY[_loc19_ = _loc9_++] = _loc16_.minY;
               }
               if(_loc16_.maxY < nodeBoundBoxThreshold.maxY)
               {
                  splitCoordsY[_loc19_ = _loc9_++] = _loc16_.maxY;
               }
            }
            if(this.parentNode.axis != 2)
            {
               if(_loc16_.minZ > nodeBoundBoxThreshold.minZ)
               {
                  splitCoordsZ[_loc19_ = _loc10_++] = _loc16_.minZ;
               }
               if(_loc16_.maxZ < nodeBoundBoxThreshold.maxZ)
               {
                  splitCoordsZ[_loc19_ = _loc10_++] = _loc16_.maxZ;
               }
            }
            _loc3_++;
         }
         this.splitAxis = -1;
         this.splitCost = 1e+308;
         _nodeBB[0] = _loc5_.minX;
         _nodeBB[1] = _loc5_.minY;
         _nodeBB[2] = _loc5_.minZ;
         _nodeBB[3] = _loc5_.maxX;
         _nodeBB[4] = _loc5_.maxY;
         _nodeBB[5] = _loc5_.maxZ;
         if(this.parentNode.axis != 0)
         {
            this.checkNodeAxis(node,0,_loc8_,splitCoordsX,_nodeBB);
         }
         if(this.parentNode.axis != 1)
         {
            this.checkNodeAxis(node,1,_loc9_,splitCoordsY,_nodeBB);
         }
         if(this.parentNode.axis != 2)
         {
            this.checkNodeAxis(node,2,_loc10_,splitCoordsZ,_nodeBB);
         }
         if(this.splitAxis < 0)
         {
            return;
         }
         var _loc12_:Boolean = this.splitAxis == 0;
         var _loc13_:Boolean = this.splitAxis == 1;
         node.axis = this.splitAxis;
         node.coord = this.splitCoord;
         node.negativeNode = new CollisionKdNode();
         node.negativeNode.parent = node;
         node.negativeNode.boundBox = _loc5_.clone();
         node.positiveNode = new CollisionKdNode();
         node.positiveNode.parent = node;
         node.positiveNode.boundBox = _loc5_.clone();
         if(_loc12_)
         {
            node.negativeNode.boundBox.maxX = node.positiveNode.boundBox.minX = this.splitCoord;
         }
         else if(_loc13_)
         {
            node.negativeNode.boundBox.maxY = node.positiveNode.boundBox.minY = this.splitCoord;
         }
         else
         {
            node.negativeNode.boundBox.maxZ = node.positiveNode.boundBox.minZ = this.splitCoord;
         }
         var _loc14_:Number = this.splitCoord - this.threshold;
         var _loc15_:Number = this.splitCoord + this.threshold;
         _loc3_ = 0;
         while(_loc3_ < _loc11_)
         {
            _loc16_ = _loc7_[_loc2_[_loc3_]];
            _loc17_ = _loc12_ ? _loc16_.minX : (_loc13_ ? _loc16_.minY : _loc16_.minZ);
            _loc18_ = _loc12_ ? _loc16_.maxX : (_loc13_ ? _loc16_.maxY : _loc16_.maxZ);
            if(_loc18_ <= _loc15_)
            {
               if(_loc17_ < _loc14_)
               {
                  if(node.negativeNode.indices == null)
                  {
                     node.negativeNode.indices = new Vector.<int>();
                  }
                  node.negativeNode.indices.push(_loc2_[_loc3_]);
                  _loc2_[_loc3_] = -1;
               }
            }
            else if(_loc17_ >= _loc14_)
            {
               if(_loc18_ > _loc15_)
               {
                  if(node.positiveNode.indices == null)
                  {
                     node.positiveNode.indices = new Vector.<int>();
                  }
                  node.positiveNode.indices.push(_loc2_[_loc3_]);
                  _loc2_[_loc3_] = -1;
               }
            }
            _loc3_++;
         }
         _loc3_ = 0;
         _loc4_ = 0;
         while(_loc3_ < _loc11_)
         {
            if(_loc2_[_loc3_] >= 0)
            {
               _loc2_[_loc19_ = _loc4_++] = _loc2_[_loc3_];
            }
            _loc3_++;
         }
         if(_loc4_ > 0)
         {
            _loc2_.length = _loc4_;
         }
         else
         {
            node.indices = null;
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
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:Boolean = false;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:Number = NaN;
         var _loc22_:BoundBox = null;
         var _loc6_:int = (axis + 1) % 3;
         var _loc7_:int = (axis + 2) % 3;
         var _loc8_:Number = (bb[_loc6_ + 3] - bb[_loc6_]) * (bb[_loc7_ + 3] - bb[_loc7_]);
         var _loc9_:Vector.<BoundBox> = this.parentTree.staticBoundBoxes;
         var _loc10_:int = 0;
         while(_loc10_ < numSplitCoords)
         {
            _loc11_ = splitCoords[_loc10_];
            if(!isNaN(_loc11_))
            {
               _loc12_ = _loc11_ - this.threshold;
               _loc13_ = _loc11_ + this.threshold;
               _loc14_ = _loc8_ * (_loc11_ - bb[axis]);
               _loc15_ = _loc8_ * (bb[int(axis + 3)] - _loc11_);
               _loc16_ = 0;
               _loc17_ = 0;
               _loc18_ = false;
               _loc19_ = int(node.indices.length);
               _loc20_ = 0;
               while(_loc20_ < _loc19_)
               {
                  _loc22_ = _loc9_[node.indices[_loc20_]];
                  _bb[0] = _loc22_.minX;
                  _bb[1] = _loc22_.minY;
                  _bb[2] = _loc22_.minZ;
                  _bb[3] = _loc22_.maxX;
                  _bb[4] = _loc22_.maxY;
                  _bb[5] = _loc22_.maxZ;
                  if(_bb[axis + 3] <= _loc13_)
                  {
                     if(_bb[axis] < _loc12_)
                     {
                        _loc16_++;
                     }
                  }
                  else
                  {
                     if(_bb[axis] < _loc12_)
                     {
                        _loc18_ = true;
                        break;
                     }
                     _loc17_++;
                  }
                  _loc20_++;
               }
               _loc21_ = _loc14_ * _loc16_ + _loc15_ * _loc17_;
               if(!_loc18_ && _loc21_ < this.splitCost)
               {
                  this.splitAxis = axis;
                  this.splitCost = _loc21_;
                  this.splitCoord = _loc11_;
               }
               _loc20_ = _loc10_ + 1;
               while(_loc20_ < numSplitCoords)
               {
                  if(splitCoords[_loc20_] >= _loc11_ - this.threshold && splitCoords[_loc20_] <= _loc11_ + this.threshold)
                  {
                     splitCoords[_loc20_] = NaN;
                  }
                  _loc20_++;
               }
            }
            _loc10_++;
         }
      }
   }
}

