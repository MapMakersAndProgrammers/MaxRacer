package alternativa.engine3d.objects
{
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Vertex;
   import alternativa.engine3d.core.Wrapper;
   import alternativa.engine3d.core.Face;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.core.RayIntersectionData;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.IndexBuffer3D;
   import flash.display3D.VertexBuffer3D;
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   import flash.utils.Dictionary;
   
   use namespace alternativa3d;
   
   public class Skin extends Mesh
   {
      
      alternativa3d var indexBuffers:Vector.<IndexBuffer3D>;
      
      alternativa3d var numsTriangles:Vector.<int>;
      
      alternativa3d var rootJoint:Joint = new Joint();
      
      alternativa3d var maxesJoints:Vector.<int>;
      
      alternativa3d var jointLists:Vector.<Vector.<Joint>>;
      
      alternativa3d var vertexBuffers:Vector.<VertexBuffer3D>;
      
      public var jointsLimit:int = 27;
      
      public var renderedJoints:Vector.<Joint>;
      
      public function Skin()
      {
         super();
      }
      
      override alternativa3d function draw(camera:Camera3D) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(geometry == null || material == null || this.renderedJoints == null)
         {
            return;
         }
         calculateOmnies(camera);
         projectionMatrix.identity();
         projectionMatrix.append(cameraMatrix);
         projectionMatrix.append(camera.projectionMatrix);
         material.update(camera.view._context3d);
         this.rootJoint.projectionMatrix.identity();
         this.rootJoint.projectionMatrix.append(projectionMatrix);
         this.rootJoint.localMatrix.identity();
         this.rootJoint.calculateMatrix();
         var _loc2_:uint = this.renderedJoints.length;
         if(this.indexBuffers == null)
         {
            this.divide(camera.view._context3d,this.jointsLimit);
         }
         if(this.indexBuffers != null)
         {
            _loc3_ = int(this.indexBuffers.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               material.drawSkin(this,camera,this.jointLists[_loc4_],this.jointLists[_loc4_].length,this.maxesJoints[_loc4_],this.vertexBuffers[_loc4_],this.indexBuffers[_loc4_],this.numsTriangles[_loc4_]);
               ++camera.numDraws;
               camera.numTriangles += this.numsTriangles[_loc4_];
               _loc4_++;
            }
         }
         else
         {
            geometry.update(camera.view._context3d);
            _loc2_ = _loc2_ <= geometry.numJointsInGeometry ? _loc2_ : geometry.numJointsInGeometry;
            material.drawSkin(this,camera,this.renderedJoints,_loc2_,0,geometry.vertexBuffer,geometry.indexBuffer,geometry.numTriangles);
            ++camera.numDraws;
            camera.numTriangles += geometry.numTriangles;
         }
      }
      
      override public function intersectRay(origin:Vector3D, direction:Vector3D, exludedObjects:Dictionary = null, camera:Camera3D = null) : RayIntersectionData
      {
         var _loc5_:int = 0;
         var _loc6_:Vertex = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Vector3D = null;
         var _loc17_:Face = null;
         var _loc18_:Number = NaN;
         var _loc19_:Face = null;
         var _loc20_:Vector3D = null;
         var _loc21_:int = 0;
         var _loc22_:Number = NaN;
         var _loc23_:int = 0;
         var _loc24_:Joint = null;
         var _loc25_:Number = NaN;
         var _loc26_:Wrapper = null;
         var _loc27_:Vector3D = null;
         var _loc28_:Vector3D = null;
         var _loc29_:Vector3D = null;
         var _loc30_:Number = NaN;
         var _loc31_:Number = NaN;
         var _loc32_:Number = NaN;
         var _loc33_:Number = NaN;
         var _loc34_:Number = NaN;
         var _loc35_:Number = NaN;
         var _loc36_:Number = NaN;
         var _loc37_:Number = NaN;
         var _loc38_:Number = NaN;
         var _loc39_:Number = NaN;
         var _loc40_:Number = NaN;
         var _loc41_:Number = NaN;
         var _loc42_:Number = NaN;
         var _loc43_:Number = NaN;
         var _loc44_:Number = NaN;
         var _loc45_:Number = NaN;
         var _loc46_:Wrapper = null;
         var _loc47_:RayIntersectionData = null;
         if(exludedObjects != null && Boolean(exludedObjects[this]))
         {
            return null;
         }
         this.rootJoint.composeMatrix();
         this.rootJoint.calculateMatrix();
         var _loc7_:Dictionary = new Dictionary();
         var _loc8_:Vector.<Number> = new Vector.<Number>(3);
         var _loc9_:Vector.<Number> = new Vector.<Number>(3);
         for each(_loc6_ in geometry._vertices)
         {
            _loc20_ = new Vector3D();
            _loc7_[_loc6_] = _loc20_;
            _loc8_[0] = _loc6_.x;
            _loc8_[1] = _loc6_.y;
            _loc8_[2] = _loc6_.z;
            _loc21_ = int(_loc6_._jointsIndices.length);
            _loc22_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc21_)
            {
               _loc22_ += _loc6_._jointsWeights[_loc5_];
               _loc5_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc21_)
            {
               _loc23_ = int(_loc6_._jointsIndices[_loc5_]);
               _loc24_ = this.renderedJoints[_loc23_];
               _loc24_.cameraMatrix.transformVectors(_loc8_,_loc9_);
               _loc25_ = _loc6_._jointsWeights[_loc5_] / _loc22_;
               _loc20_.x += _loc9_[0] * _loc25_;
               _loc20_.y += _loc9_[1] * _loc25_;
               _loc20_.z += _loc9_[2] * _loc25_;
               _loc5_++;
            }
         }
         _loc10_ = origin.x;
         _loc11_ = origin.y;
         _loc12_ = origin.z;
         _loc13_ = direction.x;
         _loc14_ = direction.y;
         _loc15_ = direction.z;
         _loc18_ = 1e+22;
         for each(_loc19_ in geometry._faces)
         {
            _loc26_ = _loc19_.wrapper;
            _loc27_ = _loc7_[_loc26_.vertex];
            _loc26_ = _loc26_.next;
            _loc28_ = _loc7_[_loc26_.vertex];
            _loc26_ = _loc26_.next;
            _loc29_ = _loc7_[_loc26_.vertex];
            _loc30_ = _loc28_.x - _loc27_.x;
            _loc31_ = _loc28_.y - _loc27_.y;
            _loc32_ = _loc28_.z - _loc27_.z;
            _loc33_ = _loc29_.x - _loc27_.x;
            _loc34_ = _loc29_.y - _loc27_.y;
            _loc35_ = _loc29_.z - _loc27_.z;
            _loc36_ = _loc35_ * _loc31_ - _loc34_ * _loc32_;
            _loc37_ = _loc33_ * _loc32_ - _loc35_ * _loc30_;
            _loc38_ = _loc34_ * _loc30_ - _loc33_ * _loc31_;
            _loc39_ = _loc36_ * _loc36_ + _loc37_ * _loc37_ + _loc38_ * _loc38_;
            if(_loc39_ > 0.001)
            {
               _loc39_ = 1 / Math.sqrt(_loc39_);
               _loc36_ *= _loc39_;
               _loc37_ *= _loc39_;
               _loc38_ *= _loc39_;
            }
            _loc40_ = _loc13_ * _loc36_ + _loc14_ * _loc37_ + _loc15_ * _loc38_;
            if(_loc40_ < 0)
            {
               _loc41_ = _loc10_ * _loc36_ + _loc11_ * _loc37_ + _loc12_ * _loc38_ - (_loc27_.x * _loc36_ + _loc27_.y * _loc37_ + _loc27_.z * _loc38_);
               if(_loc41_ > 0)
               {
                  _loc42_ = -_loc41_ / _loc40_;
                  if(_loc16_ == null || _loc42_ < _loc18_)
                  {
                     _loc43_ = _loc10_ + _loc13_ * _loc42_;
                     _loc44_ = _loc11_ + _loc14_ * _loc42_;
                     _loc45_ = _loc12_ + _loc15_ * _loc42_;
                     _loc46_ = _loc19_.wrapper;
                     while(_loc46_ != null)
                     {
                        _loc27_ = _loc7_[_loc46_.vertex];
                        _loc28_ = _loc46_.next != null ? _loc7_[_loc46_.next.vertex] : _loc7_[_loc19_.wrapper.vertex];
                        _loc30_ = _loc28_.x - _loc27_.x;
                        _loc31_ = _loc28_.y - _loc27_.y;
                        _loc32_ = _loc28_.z - _loc27_.z;
                        _loc33_ = _loc43_ - _loc27_.x;
                        _loc34_ = _loc44_ - _loc27_.y;
                        _loc35_ = _loc45_ - _loc27_.z;
                        if((_loc35_ * _loc31_ - _loc34_ * _loc32_) * _loc36_ + (_loc33_ * _loc32_ - _loc35_ * _loc30_) * _loc37_ + (_loc34_ * _loc30_ - _loc33_ * _loc31_) * _loc38_ < 0)
                        {
                           break;
                        }
                        _loc46_ = _loc46_.next;
                     }
                     if(_loc46_ == null)
                     {
                        if(_loc42_ < _loc18_)
                        {
                           _loc18_ = _loc42_;
                           if(_loc16_ == null)
                           {
                              _loc16_ = new Vector3D();
                           }
                           _loc16_.x = _loc43_;
                           _loc16_.y = _loc44_;
                           _loc16_.z = _loc45_;
                           _loc17_ = _loc19_;
                        }
                     }
                  }
               }
            }
         }
         if(_loc16_ != null)
         {
            _loc47_ = new RayIntersectionData();
            _loc47_.object = this;
            _loc47_.face = _loc17_;
            _loc47_.point = _loc16_;
            _loc47_.time = _loc18_;
            return _loc47_;
         }
         return null;
      }
      
      public function get numJoints() : int
      {
         return this.rootJoint.numJoints;
      }
      
      override public function clone() : Object3D
      {
         var _loc1_:Skin = new Skin();
         _loc1_.cloneBaseProperties(this);
         return _loc1_;
      }
      
      override alternativa3d function updateBounds(bounds:Object3D, matrix:Matrix3D = null) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Vector.<Number> = null;
         var _loc5_:Vector.<Number> = null;
         var _loc6_:Vertex = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:int = 0;
         var _loc11_:Number = NaN;
         var _loc12_:int = 0;
         var _loc13_:Joint = null;
         var _loc14_:Number = NaN;
         if(geometry != null)
         {
            this.rootJoint.composeMatrix();
            if(matrix != null)
            {
               this.rootJoint.cameraMatrix.append(matrix);
            }
            this.rootJoint.calculateMatrix();
            _loc4_ = new Vector.<Number>(3);
            _loc5_ = new Vector.<Number>(3);
            for each(_loc6_ in geometry._vertices)
            {
               _loc7_ = 0;
               _loc8_ = 0;
               _loc9_ = 0;
               _loc4_[0] = _loc6_.x;
               _loc4_[1] = _loc6_.y;
               _loc4_[2] = _loc6_.z;
               _loc10_ = int(_loc6_._jointsIndices.length);
               _loc11_ = 0;
               _loc3_ = 0;
               while(_loc3_ < _loc10_)
               {
                  _loc11_ += _loc6_._jointsWeights[_loc3_];
                  _loc3_++;
               }
               _loc3_ = 0;
               while(_loc3_ < _loc10_)
               {
                  _loc12_ = int(_loc6_._jointsIndices[_loc3_]);
                  _loc13_ = this.renderedJoints[_loc12_];
                  _loc13_.cameraMatrix.transformVectors(_loc4_,_loc5_);
                  _loc14_ = _loc6_._jointsWeights[_loc3_] / _loc11_;
                  _loc7_ += _loc5_[0] * _loc14_;
                  _loc8_ += _loc5_[1] * _loc14_;
                  _loc9_ += _loc5_[2] * _loc14_;
                  _loc3_++;
               }
               if(_loc7_ < bounds.boundMinX)
               {
                  bounds.boundMinX = _loc7_;
               }
               if(_loc7_ > bounds.boundMaxX)
               {
                  bounds.boundMaxX = _loc7_;
               }
               if(_loc8_ < bounds.boundMinY)
               {
                  bounds.boundMinY = _loc8_;
               }
               if(_loc8_ > bounds.boundMaxY)
               {
                  bounds.boundMaxY = _loc8_;
               }
               if(_loc9_ < bounds.boundMinZ)
               {
                  bounds.boundMinZ = _loc9_;
               }
               if(_loc9_ > bounds.boundMaxZ)
               {
                  bounds.boundMaxZ = _loc9_;
               }
            }
         }
      }
      
      override protected function cloneBaseProperties(source:Object3D) : void
      {
         super.cloneBaseProperties(source);
         var _loc2_:Skin = Skin(source);
         this.rootJoint = Joint(_loc2_.rootJoint.clone());
         this.jointsLimit = _loc2_.jointsLimit;
         if(_loc2_.renderedJoints != null)
         {
            this.renderedJoints = new Vector.<Joint>().concat(_loc2_.renderedJoints);
            this.remapRenderedJoints(this.rootJoint,_loc2_.rootJoint);
         }
      }
      
      public function removeJoint(joint:Joint) : Joint
      {
         return this.rootJoint.removeJoint(joint);
      }
      
      public function getJointAt(index:int) : Joint
      {
         return this.rootJoint.getJointAt(index);
      }
      
      public function addJoint(joint:Joint) : Joint
      {
         return this.rootJoint.addJoint(joint);
      }
      
      private function remapRenderedJoints(joint:Joint, sourceJoint:Joint) : void
      {
         var _loc5_:Joint = null;
         var _loc6_:Joint = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = joint.numJoints;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = joint.getJointAt(_loc3_);
            _loc6_ = sourceJoint.getJointAt(_loc3_);
            _loc7_ = this.renderedJoints.indexOf(_loc6_);
            if(_loc7_ >= 0)
            {
               this.renderedJoints[_loc7_] = _loc5_;
            }
            this.remapRenderedJoints(_loc5_,_loc6_);
            _loc3_++;
         }
      }
      
      alternativa3d function divide(context3d:Context3D, limit:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:Joint = null;
         var _loc8_:int = 0;
         var _loc9_:* = 0;
         var _loc10_:Face = null;
         var _loc11_:Wrapper = null;
         var _loc19_:Dictionary = null;
         var _loc20_:Wrapper = null;
         var _loc21_:uint = 0;
         var _loc22_:int = 0;
         var _loc23_:Dictionary = null;
         var _loc24_:Dictionary = null;
         var _loc25_:Boolean = false;
         var _loc26_:Joint = null;
         var _loc27_:Dictionary = null;
         var _loc28_:Dictionary = null;
         var _loc29_:Vector.<Joint> = null;
         var _loc30_:Vertex = null;
         var _loc31_:int = 0;
         var _loc32_:int = 0;
         var _loc33_:Dictionary = null;
         var _loc34_:int = 0;
         var _loc35_:int = 0;
         var _loc36_:Vector.<Number> = null;
         var _loc37_:int = 0;
         var _loc38_:Vector.<uint> = null;
         var _loc39_:int = 0;
         var _loc40_:int = 0;
         var _loc41_:Number = NaN;
         var _loc42_:int = 0;
         var _loc43_:Wrapper = null;
         var _loc44_:Wrapper = null;
         var _loc45_:Wrapper = null;
         var _loc12_:Dictionary = new Dictionary();
         var _loc13_:Dictionary = new Dictionary();
         var _loc14_:Dictionary = new Dictionary();
         var _loc15_:Vector.<Dictionary> = new Vector.<Dictionary>();
         var _loc16_:Vector.<Dictionary> = new Vector.<Dictionary>();
         geometry.calculateTBNs(true,false);
         var _loc17_:int = int(this.renderedJoints.length);
         _loc3_ = 0;
         while(_loc3_ < _loc17_)
         {
            _loc7_ = this.renderedJoints[_loc3_];
            _loc12_[_loc7_] = new Dictionary();
            _loc13_[_loc7_] = new Dictionary();
            _loc14_[_loc7_] = true;
            _loc3_++;
         }
         for each(_loc10_ in geometry._faces)
         {
            _loc11_ = _loc10_.wrapper;
            while(_loc11_ != null)
            {
               for each(_loc9_ in _loc11_.vertex._jointsIndices)
               {
                  _loc7_ = this.renderedJoints[_loc9_];
                  _loc13_[_loc7_][_loc10_] = true;
                  _loc19_ = _loc12_[_loc7_];
                  _loc20_ = _loc10_.wrapper;
                  while(_loc20_ != null)
                  {
                     for each(_loc21_ in _loc20_.vertex._jointsIndices)
                     {
                        _loc19_[this.renderedJoints[_loc21_]] = true;
                     }
                     _loc20_ = _loc20_.next;
                  }
               }
               _loc11_ = _loc11_.next;
            }
         }
         for(_loc6_ in _loc12_)
         {
            _loc7_ = _loc6_;
            delete _loc12_[_loc7_][_loc7_];
            _loc8_ = 1;
            for(_loc5_ in _loc12_[_loc7_])
            {
               _loc8_++;
            }
            if(_loc8_ > limit)
            {
               throw new Error("Cannot devide skin.");
            }
         }
         while(true)
         {
            _loc6_ = null;
            var _loc46_:int = 0;
            var _loc47_:* = _loc14_;
            for(_loc6_ in _loc47_)
            {
            }
            if(_loc6_ == null)
            {
               break;
            }
            _loc7_ = _loc6_;
            delete _loc14_[_loc6_];
            _loc22_ = 1;
            _loc23_ = new Dictionary();
            _loc15_.push(_loc23_);
            _loc23_[_loc7_] = true;
            _loc24_ = new Dictionary();
            _loc16_.push(_loc24_);
            for(_loc6_ in _loc12_[_loc7_])
            {
               _loc24_[_loc6_] = true;
               _loc22_++;
            }
            loop11:
            do
            {
               _loc25_ = false;
               _loc46_ = 0;
               _loc47_ = _loc24_;
               do
               {
                  for(_loc6_ in _loc47_)
                  {
                     _loc26_ = _loc6_;
                     _loc8_ = 0;
                     for(_loc5_ in _loc12_[_loc26_])
                     {
                        if(!_loc23_[_loc5_] && !_loc24_[_loc5_])
                        {
                           _loc8_++;
                        }
                        if(_loc22_ + _loc8_ > limit)
                        {
                           break;
                        }
                     }
                  }
                  continue loop11;
               }
               while(_loc22_ + _loc8_ > limit);
               _loc23_[_loc26_] = true;
               delete _loc14_[_loc26_];
               delete _loc24_[_loc26_];
               for(_loc5_ in _loc12_[_loc26_])
               {
                  if(!_loc23_[_loc5_] && !_loc24_[_loc5_])
                  {
                     _loc24_[_loc5_] = true;
                     _loc22_++;
                  }
               }
               _loc25_ = true;
            }
            while(_loc25_);
         }
         var _loc18_:int = 0;
         this.jointLists = new Vector.<Vector.<Joint>>();
         this.vertexBuffers = new Vector.<VertexBuffer3D>();
         this.indexBuffers = new Vector.<IndexBuffer3D>();
         this.numsTriangles = new Vector.<int>();
         this.maxesJoints = new Vector.<int>();
         _loc3_ = 0;
         while(_loc3_ < _loc15_.length)
         {
            _loc27_ = new Dictionary();
            _loc28_ = new Dictionary();
            _loc29_ = new Vector.<Joint>();
            for(_loc6_ in _loc15_[_loc3_])
            {
               _loc7_ = _loc6_;
               for(_loc5_ in _loc13_[_loc7_])
               {
                  _loc28_[_loc5_] = true;
                  delete _loc13_[_loc7_][_loc5_];
               }
            }
            for(_loc6_ in _loc16_[_loc3_])
            {
               _loc7_ = _loc6_;
               for(_loc5_ in _loc28_)
               {
                  delete _loc13_[_loc7_][_loc5_];
               }
            }
            for(_loc5_ in _loc28_)
            {
               _loc10_ = _loc5_;
               _loc11_ = _loc10_.wrapper;
               while(_loc11_ != null)
               {
                  _loc27_[_loc11_.vertex] = true;
                  _loc11_ = _loc11_.next;
               }
            }
            _loc31_ = 0;
            _loc32_ = 0;
            _loc33_ = new Dictionary();
            _loc34_ = 0;
            for(_loc5_ in _loc27_)
            {
               _loc30_ = _loc5_;
               _loc32_++;
               _loc40_ = int(_loc30_._jointsIndices.length);
               if(_loc40_ > _loc34_)
               {
                  _loc34_ = _loc40_;
               }
               _loc4_ = 0;
               while(_loc4_ < _loc40_)
               {
                  _loc33_[this.renderedJoints[_loc30_._jointsIndices[_loc4_]]] = true;
                  _loc4_++;
               }
            }
            if(_loc34_ % 2 > 0)
            {
               _loc34_++;
            }
            _loc35_ = 0;
            for(_loc6_ in _loc33_)
            {
               _loc7_ = _loc6_;
               _loc7_.index = _loc35_;
               _loc29_[_loc35_] = _loc7_;
               _loc35_++;
            }
            _loc31_ += _loc34_ * 2 + 5 + 7;
            _loc36_ = new Vector.<Number>(_loc32_ * _loc31_);
            _loc37_ = 0;
            for(_loc5_ in _loc27_)
            {
               _loc30_ = _loc5_;
               _loc9_ = int(_loc31_ * _loc37_);
               _loc36_[int(_loc9_++)] = _loc30_._x;
               _loc36_[int(_loc9_++)] = _loc30_._y;
               _loc36_[int(_loc9_++)] = _loc30_._z;
               _loc36_[int(_loc9_++)] = _loc30_._u;
               _loc36_[int(_loc9_++)] = _loc30_._v;
               if(_loc30_.normal == null)
               {
                  _loc36_[int(_loc9_++)] = 0;
                  _loc36_[int(_loc9_++)] = 0;
                  _loc36_[int(_loc9_++)] = 1;
               }
               else
               {
                  _loc36_[int(_loc9_++)] = _loc30_.normal.x;
                  _loc36_[int(_loc9_++)] = _loc30_.normal.y;
                  _loc36_[int(_loc9_++)] = _loc30_.normal.z;
               }
               if(_loc30_.tangent == null)
               {
                  _loc36_[int(_loc9_++)] = 0;
                  _loc36_[int(_loc9_++)] = 1;
                  _loc36_[int(_loc9_++)] = 0;
                  _loc36_[int(_loc9_++)] = 1;
               }
               else
               {
                  _loc36_[int(_loc9_++)] = _loc30_.tangent.x;
                  _loc36_[int(_loc9_++)] = _loc30_.tangent.y;
                  _loc36_[int(_loc9_++)] = _loc30_.tangent.z;
                  _loc36_[int(_loc9_++)] = _loc30_.tangent.w;
               }
               _loc41_ = 0;
               _loc42_ = int(_loc30_._jointsIndices.length);
               _loc4_ = 0;
               while(_loc4_ < _loc42_)
               {
                  _loc41_ += _loc30_._jointsWeights[_loc4_];
                  _loc4_++;
               }
               if(_loc41_ > 0)
               {
                  _loc4_ = 0;
                  while(_loc4_ < _loc42_)
                  {
                     _loc36_[int(_loc9_++)] = this.renderedJoints[_loc30_._jointsIndices[_loc4_]].index * 4;
                     _loc36_[int(_loc9_++)] = _loc30_._jointsWeights[_loc4_] / _loc41_;
                     _loc4_++;
                  }
               }
               _loc4_ = _loc42_;
               while(_loc4_ < _loc34_)
               {
                  _loc36_[int(_loc9_++)] = 0;
                  _loc36_[int(_loc9_++)] = 0;
                  _loc4_++;
               }
               _loc30_.index = _loc37_;
               _loc37_++;
            }
            _loc38_ = new Vector.<uint>();
            _loc39_ = 0;
            for(_loc5_ in _loc28_)
            {
               _loc10_ = _loc5_;
               _loc43_ = _loc10_.wrapper;
               _loc44_ = _loc43_.next;
               _loc45_ = _loc44_.next;
               while(_loc45_ != null)
               {
                  _loc38_.push(_loc43_.vertex.index);
                  _loc38_.push(_loc44_.vertex.index);
                  _loc38_.push(_loc45_.vertex.index);
                  _loc44_ = _loc45_;
                  _loc39_++;
                  _loc45_ = _loc45_.next;
               }
            }
            if(_loc39_ > 0)
            {
               this.jointLists[_loc18_] = _loc29_;
               this.numsTriangles[_loc18_] = _loc39_;
               this.maxesJoints[_loc18_] = _loc34_;
               this.vertexBuffers[_loc18_] = context3d.createVertexBuffer(_loc32_,_loc31_);
               this.vertexBuffers[_loc18_].uploadFromVector(_loc36_,0,_loc32_);
               this.indexBuffers[_loc18_] = context3d.createIndexBuffer(_loc38_.length);
               this.indexBuffers[_loc18_].uploadFromVector(_loc38_,0,_loc38_.length);
               _loc18_++;
            }
            _loc3_++;
         }
      }
   }
}

