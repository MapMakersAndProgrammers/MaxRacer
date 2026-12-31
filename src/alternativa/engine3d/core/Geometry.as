package alternativa.engine3d.core
{
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.IndexBuffer3D;
   import flash.display3D.VertexBuffer3D;
   import flash.geom.Matrix3D;
   import flash.geom.Point;
   import flash.geom.Vector3D;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   use namespace alternativa3d;
   
   public class Geometry
   {
      
      alternativa3d var faceIdCounter:uint = 0;
      
      alternativa3d var numTriangles:int;
      
      public var hasTangents:Boolean = false;
      
      alternativa3d var vertexBuffer:VertexBuffer3D;
      
      alternativa3d var uvChannels:Array;
      
      alternativa3d var vertexIdCounter:uint = 0;
      
      alternativa3d var numAdditionalUVChannels:int = 0;
      
      alternativa3d var _faces:Dictionary = new Dictionary();
      
      alternativa3d var indexBuffer:IndexBuffer3D;
      
      alternativa3d var §_-1E§:Dictionary = new Dictionary();
      
      alternativa3d var _vertices:Dictionary = new Dictionary();
      
      alternativa3d var numJointsInGeometry:uint;
      
      public var hasNormals:Boolean = false;
      
      alternativa3d var additionalUVChannels:VertexBuffer3D;
      
      public function Geometry()
      {
         super();
      }
      
      public static function §_-Ol§(param1:Geometry, param2:Context3D) : Geometry
      {
         var _loc3_:Face = null;
         var _loc4_:Face = null;
         var _loc5_:Vector.<Number> = null;
         var _loc6_:int = 0;
         var _loc7_:Vector.<Number> = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Vector.<uint> = null;
         var _loc11_:int = 0;
         var _loc12_:Geometry = null;
         var _loc13_:Vertex = null;
         var _loc14_:Vertex = null;
         var _loc15_:Vertex = null;
         var _loc16_:Vertex = null;
         var _loc17_:Wrapper = null;
         var _loc18_:Face = null;
         var _loc19_:Wrapper = null;
         param1 = param1.clone();
         param1.weldVertices(0.01,1000);
         for each(_loc3_ in param1._faces)
         {
            _loc3_.calculateBestSequenceAndNormal();
         }
         _loc5_ = new Vector.<Number>();
         _loc6_ = 0;
         _loc7_ = new Vector.<Number>();
         _loc8_ = 0;
         _loc9_ = 0;
         _loc10_ = new Vector.<uint>();
         _loc11_ = 0;
         for each(_loc3_ in param1._faces)
         {
            _loc13_ = _loc3_.wrapper.vertex;
            _loc14_ = _loc3_.wrapper.next.vertex;
            _loc15_ = _loc3_.wrapper.next.next.vertex;
            if(_loc3_.wrapper.next.next.next != null)
            {
               trace("Method works with triangles geometry only!!!");
            }
            _loc10_[_loc11_] = _loc9_;
            _loc11_++;
            _loc10_[_loc11_] = _loc9_ + 1;
            _loc11_++;
            _loc10_[_loc11_] = _loc9_ + 2;
            _loc11_++;
            _loc5_[_loc6_] = _loc13_._x;
            _loc6_++;
            _loc5_[_loc6_] = _loc13_._y;
            _loc6_++;
            _loc5_[_loc6_] = _loc13_._z;
            _loc6_++;
            _loc5_[_loc6_] = 1;
            _loc6_++;
            _loc7_[_loc8_] = _loc3_.normalX;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalY;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalZ;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalX;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalY;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalZ;
            _loc8_++;
            _loc9_++;
            _loc5_[_loc6_] = _loc14_._x;
            _loc6_++;
            _loc5_[_loc6_] = _loc14_._y;
            _loc6_++;
            _loc5_[_loc6_] = _loc14_._z;
            _loc6_++;
            _loc5_[_loc6_] = 1;
            _loc6_++;
            _loc7_[_loc8_] = _loc3_.normalX;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalY;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalZ;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalX;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalY;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalZ;
            _loc8_++;
            _loc9_++;
            _loc5_[_loc6_] = _loc15_._x;
            _loc6_++;
            _loc5_[_loc6_] = _loc15_._y;
            _loc6_++;
            _loc5_[_loc6_] = _loc15_._z;
            _loc6_++;
            _loc5_[_loc6_] = 1;
            _loc6_++;
            _loc7_[_loc8_] = _loc3_.normalX;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalY;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalZ;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalX;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalY;
            _loc8_++;
            _loc7_[_loc8_] = _loc3_.normalZ;
            _loc8_++;
            _loc9_++;
            _loc17_ = _loc3_.wrapper;
            while(_loc17_ != null)
            {
               _loc13_ = _loc17_.vertex;
               _loc14_ = _loc17_.next != null ? _loc17_.next.vertex : _loc3_.wrapper.vertex;
               _loc4_ = null;
               for each(_loc18_ in param1._faces)
               {
                  if(_loc18_ != _loc3_)
                  {
                     _loc19_ = _loc18_.wrapper;
                     while(_loc19_ != null)
                     {
                        _loc15_ = _loc19_.vertex;
                        _loc16_ = _loc19_.next != null ? _loc19_.next.vertex : _loc18_.wrapper.vertex;
                        if(_loc13_ == _loc16_ && _loc14_ == _loc15_)
                        {
                           break;
                        }
                        _loc19_ = _loc19_.next;
                        _loc15_ = _loc16_;
                     }
                     if(_loc19_ != null)
                     {
                        _loc4_ = _loc18_;
                        break;
                     }
                  }
               }
               if(_loc4_ != null)
               {
                  _loc10_[_loc11_] = _loc9_;
                  _loc11_++;
                  _loc10_[_loc11_] = _loc9_ + 1;
                  _loc11_++;
                  _loc10_[_loc11_] = _loc9_ + 2;
                  _loc11_++;
                  _loc10_[_loc11_] = _loc9_ + 2;
                  _loc11_++;
                  _loc10_[_loc11_] = _loc9_ + 1;
                  _loc11_++;
                  _loc10_[_loc11_] = _loc9_ + 3;
                  _loc11_++;
                  _loc5_[_loc6_] = _loc13_._x;
                  _loc6_++;
                  _loc5_[_loc6_] = _loc13_._y;
                  _loc6_++;
                  _loc5_[_loc6_] = _loc13_._z;
                  _loc6_++;
                  _loc5_[_loc6_] = 0;
                  _loc6_++;
                  _loc7_[_loc8_] = -_loc3_.normalX;
                  _loc8_++;
                  _loc7_[_loc8_] = -_loc3_.normalY;
                  _loc8_++;
                  _loc7_[_loc8_] = -_loc3_.normalZ;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalX;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalY;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalZ;
                  _loc8_++;
                  _loc9_++;
                  _loc5_[_loc6_] = _loc13_._x;
                  _loc6_++;
                  _loc5_[_loc6_] = _loc13_._y;
                  _loc6_++;
                  _loc5_[_loc6_] = _loc13_._z;
                  _loc6_++;
                  _loc5_[_loc6_] = 1;
                  _loc6_++;
                  _loc7_[_loc8_] = -_loc3_.normalX;
                  _loc8_++;
                  _loc7_[_loc8_] = -_loc3_.normalY;
                  _loc8_++;
                  _loc7_[_loc8_] = -_loc3_.normalZ;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalX;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalY;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalZ;
                  _loc8_++;
                  _loc9_++;
                  _loc5_[_loc6_] = _loc14_._x;
                  _loc6_++;
                  _loc5_[_loc6_] = _loc14_._y;
                  _loc6_++;
                  _loc5_[_loc6_] = _loc14_._z;
                  _loc6_++;
                  _loc5_[_loc6_] = 0;
                  _loc6_++;
                  _loc7_[_loc8_] = -_loc3_.normalX;
                  _loc8_++;
                  _loc7_[_loc8_] = -_loc3_.normalY;
                  _loc8_++;
                  _loc7_[_loc8_] = -_loc3_.normalZ;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalX;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalY;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalZ;
                  _loc8_++;
                  _loc9_++;
                  _loc5_[_loc6_] = _loc14_._x;
                  _loc6_++;
                  _loc5_[_loc6_] = _loc14_._y;
                  _loc6_++;
                  _loc5_[_loc6_] = _loc14_._z;
                  _loc6_++;
                  _loc5_[_loc6_] = 1;
                  _loc6_++;
                  _loc7_[_loc8_] = -_loc3_.normalX;
                  _loc8_++;
                  _loc7_[_loc8_] = -_loc3_.normalY;
                  _loc8_++;
                  _loc7_[_loc8_] = -_loc3_.normalZ;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalX;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalY;
                  _loc8_++;
                  _loc7_[_loc8_] = _loc4_.normalZ;
                  _loc8_++;
                  _loc9_++;
               }
               else
               {
                  trace("Geometry is non whole!!!");
               }
               _loc17_ = _loc17_.next;
               _loc13_ = _loc14_;
            }
         }
         _loc12_ = new Geometry();
         _loc12_.vertexBuffer = param2.createVertexBuffer(_loc9_,4);
         _loc12_.vertexBuffer.uploadFromVector(_loc5_,0,_loc9_);
         _loc12_.additionalUVChannels = param2.createVertexBuffer(_loc9_,6);
         _loc12_.additionalUVChannels.uploadFromVector(_loc7_,0,_loc9_);
         _loc12_.indexBuffer = param2.createIndexBuffer(_loc11_);
         _loc12_.indexBuffer.uploadFromVector(_loc10_,0,_loc11_);
         _loc12_.numTriangles = _loc11_ / 3;
         return _loc12_;
      }
      
      public function setUVChannel(param1:uint, param2:Vector.<Point>) : void
      {
         var _loc3_:Vector.<Vertex> = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Vertex = null;
         var _loc8_:Point = null;
         if(param1 == 0)
         {
            _loc3_ = this.orderedVertices;
            _loc4_ = int(_loc3_.length);
            _loc5_ = int(param2.length);
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _loc7_ = _loc3_[_loc6_];
               if(_loc6_ < _loc5_)
               {
                  _loc8_ = param2[_loc6_];
                  _loc7_._u = _loc8_.x;
                  _loc7_._v = _loc8_.y;
               }
               else
               {
                  _loc7_._u = 0;
                  _loc7_._v = 0;
               }
               _loc6_++;
            }
            this.reset();
         }
         else
         {
            if(this.uvChannels == null)
            {
               this.uvChannels = [];
            }
            if(this.uvChannels[int(param1 - 1)] == null)
            {
               ++this.numAdditionalUVChannels;
            }
            this.uvChannels[int(param1 - 1)] = new Vector.<Point>().concat(param2);
            this.additionalUVChannels = null;
         }
      }
      
      public function removeFace(param1:Face) : Face
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter face must be non-null.");
         }
         if(!this.hasFace(param1))
         {
            throw new ArgumentError("Face not found.");
         }
         param1.geometry = null;
         delete this._faces[this.getFaceId(param1)];
         this.reset();
         return param1;
      }
      
      public function get orderedVertices() : Vector.<Vertex>
      {
         var _loc5_:* = undefined;
         var _loc8_:* = 0;
         var _loc1_:Vector.<int> = new Vector.<int>();
         var _loc2_:int = 0;
         var _loc3_:Vector.<Vertex> = new Vector.<Vertex>();
         var _loc4_:int = 0;
         for(_loc5_ in this._vertices)
         {
            if(_loc5_ is uint)
            {
               _loc1_[_loc2_] = _loc5_;
               _loc2_++;
            }
            else
            {
               _loc3_[_loc4_] = this._vertices[_loc5_];
               _loc4_++;
            }
         }
         if(_loc2_ > 1)
         {
            this.sort(_loc1_,_loc2_);
         }
         var _loc6_:Vector.<Vertex> = new Vector.<Vertex>();
         var _loc7_:int = 0;
         _loc8_ = int(_loc2_ - 1);
         while(_loc8_ >= 0)
         {
            _loc6_[_loc7_] = this._vertices[_loc1_[_loc8_]];
            _loc7_++;
            _loc8_--;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc4_)
         {
            _loc6_[_loc7_] = _loc3_[_loc8_];
            _loc7_++;
            _loc8_++;
         }
         return _loc6_;
      }
      
      public function hasFaceById(param1:Object) : Boolean
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter id must be non-null.");
         }
         return this._faces[param1] is Face;
      }
      
      public function getUVChannel(param1:uint) : Vector.<Point>
      {
         var _loc2_:Vector.<Vertex> = null;
         var _loc3_:int = 0;
         var _loc4_:Vector.<Point> = null;
         var _loc5_:int = 0;
         var _loc6_:Vertex = null;
         if(param1 == 0)
         {
            _loc2_ = this.orderedVertices;
            _loc3_ = int(_loc2_.length);
            _loc4_ = new Vector.<Point>(_loc3_);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc6_ = _loc2_[_loc5_];
               _loc4_[_loc5_] = new Point(_loc6_._u,_loc6_._v);
               _loc5_++;
            }
            return _loc4_;
         }
         return this.uvChannels != null ? this.uvChannels[int(param1 - 1)] : null;
      }
      
      public function getVertexById(param1:Object) : Vertex
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter id must be non-null.");
         }
         if(!(this._vertices[param1] is Vertex))
         {
            throw new ArgumentError("Vertex not found.");
         }
         return this._vertices[param1];
      }
      
      public function addQuadFace(param1:Vertex, param2:Vertex, param3:Vertex, param4:Vertex, param5:Material = null, param6:Object = null) : Face
      {
         if(param6 != null)
         {
            if(this._faces[param6])
            {
               if(this._faces[param6] is Face)
               {
                  throw new ArgumentError("Identifier " + param6 + " already exists.");
               }
               throw new ArgumentError("Identifier " + param6 + " is reserved and cannot be used.");
            }
         }
         else
         {
            while(this._faces[this.faceIdCounter])
            {
               ++this.faceIdCounter;
            }
            param6 = this.faceIdCounter;
         }
         if(param1 == null)
         {
            throw new TypeError("Parameter v1 must be non-null.");
         }
         if(param2 == null)
         {
            throw new TypeError("Parameter v2 must be non-null.");
         }
         if(param3 == null)
         {
            throw new TypeError("Parameter v3 must be non-null.");
         }
         if(param4 == null)
         {
            throw new TypeError("Parameter v4 must be non-null.");
         }
         if(!this.hasVertex(param1))
         {
            throw new ArgumentError("Vertex not found.");
         }
         if(!this.hasVertex(param2))
         {
            throw new ArgumentError("Vertex not found.");
         }
         if(!this.hasVertex(param3))
         {
            throw new ArgumentError("Vertex not found.");
         }
         if(!this.hasVertex(param4))
         {
            throw new ArgumentError("Vertex not found.");
         }
         var _loc7_:Face = new Face();
         _loc7_.geometry = this;
         _loc7_.wrapper = new Wrapper();
         _loc7_.wrapper.vertex = param1;
         _loc7_.wrapper.next = new Wrapper();
         _loc7_.wrapper.next.vertex = param2;
         _loc7_.wrapper.next.next = new Wrapper();
         _loc7_.wrapper.next.next.vertex = param3;
         _loc7_.wrapper.next.next.next = new Wrapper();
         _loc7_.wrapper.next.next.next.vertex = param4;
         this._faces[param6] = _loc7_;
         this.reset();
         return _loc7_;
      }
      
      public function get vertices() : Dictionary
      {
         var _loc2_:* = undefined;
         var _loc1_:Dictionary = new Dictionary();
         for(_loc2_ in this._vertices)
         {
            _loc1_[_loc2_] = this._vertices[_loc2_];
         }
         return _loc1_;
      }
      
      public function weldFaces(param1:Number = 0, param2:Number = 0, param3:Number = 0, param4:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:* = undefined;
         var _loc8_:Face = null;
         var _loc9_:Face = null;
         var _loc10_:Wrapper = null;
         var _loc11_:Wrapper = null;
         var _loc12_:Wrapper = null;
         var _loc13_:Wrapper = null;
         var _loc14_:Wrapper = null;
         var _loc15_:Wrapper = null;
         var _loc16_:Wrapper = null;
         var _loc17_:Wrapper = null;
         var _loc18_:Vertex = null;
         var _loc19_:Vertex = null;
         var _loc20_:Vertex = null;
         var _loc21_:Vertex = null;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:Number = NaN;
         var _loc29_:Number = NaN;
         var _loc30_:Number = NaN;
         var _loc31_:Number = NaN;
         var _loc32_:Number = NaN;
         var _loc33_:Number = NaN;
         var _loc34_:Number = NaN;
         var _loc35_:Number = NaN;
         var _loc36_:Dictionary = null;
         var _loc37_:Number = NaN;
         var _loc38_:Dictionary = null;
         var _loc39_:Dictionary = null;
         var _loc40_:Vector.<Face> = null;
         var _loc41_:Dictionary = null;
         var _loc42_:Dictionary = null;
         var _loc43_:int = 0;
         var _loc44_:Number = NaN;
         var _loc45_:Number = NaN;
         var _loc46_:Number = NaN;
         var _loc47_:Number = NaN;
         var _loc48_:Number = NaN;
         var _loc49_:Number = NaN;
         var _loc50_:Number = NaN;
         var _loc51_:Number = NaN;
         var _loc52_:Number = NaN;
         var _loc53_:Number = NaN;
         var _loc54_:Number = NaN;
         var _loc55_:Number = NaN;
         var _loc56_:Number = NaN;
         var _loc57_:Number = NaN;
         var _loc58_:Number = NaN;
         var _loc59_:Number = NaN;
         var _loc60_:Number = NaN;
         var _loc61_:Number = NaN;
         var _loc62_:Number = NaN;
         var _loc63_:Boolean = false;
         var _loc64_:Face = null;
         for each(_loc9_ in this._faces)
         {
            _loc9_.geometry = null;
         }
         _loc37_ = 0.001;
         param1 = Math.cos(param1) - _loc37_;
         param2 += _loc37_;
         param3 = Math.cos(Math.PI - param3) - _loc37_;
         _loc38_ = new Dictionary();
         _loc39_ = new Dictionary();
         for each(_loc9_ in this._faces)
         {
            _loc19_ = _loc9_.wrapper.vertex;
            _loc20_ = _loc9_.wrapper.next.vertex;
            _loc21_ = _loc9_.wrapper.next.next.vertex;
            _loc22_ = _loc20_._x - _loc19_._x;
            _loc23_ = _loc20_._y - _loc19_._y;
            _loc24_ = _loc20_._z - _loc19_._z;
            _loc27_ = _loc21_._x - _loc19_._x;
            _loc28_ = _loc21_._y - _loc19_._y;
            _loc29_ = _loc21_._z - _loc19_._z;
            _loc32_ = _loc29_ * _loc23_ - _loc28_ * _loc24_;
            _loc33_ = _loc27_ * _loc24_ - _loc29_ * _loc22_;
            _loc34_ = _loc28_ * _loc22_ - _loc27_ * _loc23_;
            _loc35_ = _loc32_ * _loc32_ + _loc33_ * _loc33_ + _loc34_ * _loc34_;
            if(_loc35_ > _loc37_)
            {
               _loc35_ = 1 / Math.sqrt(_loc35_);
               _loc32_ *= _loc35_;
               _loc33_ *= _loc35_;
               _loc34_ *= _loc35_;
               _loc9_.normalX = _loc32_;
               _loc9_.normalY = _loc33_;
               _loc9_.normalZ = _loc34_;
               _loc9_.offset = _loc19_._x * _loc32_ + _loc19_._y * _loc33_ + _loc19_._z * _loc34_;
               _loc38_[_loc9_] = true;
               _loc14_ = _loc9_.wrapper;
               while(_loc14_ != null)
               {
                  _loc18_ = _loc14_.vertex;
                  _loc36_ = _loc39_[_loc18_];
                  if(_loc36_ == null)
                  {
                     _loc36_ = new Dictionary();
                     _loc39_[_loc18_] = _loc36_;
                  }
                  _loc36_[_loc9_] = true;
                  _loc14_ = _loc14_.next;
               }
            }
            else
            {
               _loc9_.geometry = null;
            }
         }
         this._faces = new Dictionary();
         this.faceIdCounter = 0;
         _loc40_ = new Vector.<Face>();
         _loc41_ = new Dictionary();
         _loc42_ = new Dictionary();
         while(true)
         {
            _loc9_ = null;
            var _loc65_:int = 0;
            var _loc66_:* = _loc38_;
            for(_loc7_ in _loc66_)
            {
               _loc9_ = _loc7_;
               delete _loc38_[_loc7_];
            }
            if(_loc9_ == null)
            {
               break;
            }
            _loc43_ = 0;
            _loc40_[_loc43_] = _loc9_;
            _loc43_++;
            _loc19_ = _loc9_.wrapper.vertex;
            _loc20_ = _loc9_.wrapper.next.vertex;
            _loc21_ = _loc9_.wrapper.next.next.vertex;
            _loc22_ = _loc20_._x - _loc19_._x;
            _loc23_ = _loc20_._y - _loc19_._y;
            _loc24_ = _loc20_._z - _loc19_._z;
            _loc25_ = _loc20_._u - _loc19_._u;
            _loc26_ = _loc20_._v - _loc19_._v;
            _loc27_ = _loc21_._x - _loc19_._x;
            _loc28_ = _loc21_._y - _loc19_._y;
            _loc29_ = _loc21_._z - _loc19_._z;
            _loc30_ = _loc21_._u - _loc19_._u;
            _loc31_ = _loc21_._v - _loc19_._v;
            _loc32_ = _loc9_.normalX;
            _loc33_ = _loc9_.normalY;
            _loc34_ = _loc9_.normalZ;
            _loc44_ = -_loc32_ * _loc28_ * _loc24_ + _loc27_ * _loc33_ * _loc24_ + _loc32_ * _loc23_ * _loc29_ - _loc22_ * _loc33_ * _loc29_ - _loc27_ * _loc23_ * _loc34_ + _loc22_ * _loc28_ * _loc34_;
            _loc45_ = (-_loc33_ * _loc29_ + _loc28_ * _loc34_) / _loc44_;
            _loc46_ = (_loc32_ * _loc29_ - _loc27_ * _loc34_) / _loc44_;
            _loc47_ = (-_loc32_ * _loc28_ + _loc27_ * _loc33_) / _loc44_;
            _loc48_ = (_loc19_._x * _loc33_ * _loc29_ - _loc32_ * _loc19_._y * _loc29_ - _loc19_._x * _loc28_ * _loc34_ + _loc27_ * _loc19_._y * _loc34_ + _loc32_ * _loc28_ * _loc19_._z - _loc27_ * _loc33_ * _loc19_._z) / _loc44_;
            _loc49_ = (_loc33_ * _loc24_ - _loc23_ * _loc34_) / _loc44_;
            _loc50_ = (-_loc32_ * _loc24_ + _loc22_ * _loc34_) / _loc44_;
            _loc51_ = (_loc32_ * _loc23_ - _loc22_ * _loc33_) / _loc44_;
            _loc52_ = (_loc32_ * _loc19_._y * _loc24_ - _loc19_._x * _loc33_ * _loc24_ + _loc19_._x * _loc23_ * _loc34_ - _loc22_ * _loc19_._y * _loc34_ - _loc32_ * _loc23_ * _loc19_._z + _loc22_ * _loc33_ * _loc19_._z) / _loc44_;
            _loc53_ = _loc25_ * _loc45_ + _loc30_ * _loc49_;
            _loc54_ = _loc25_ * _loc46_ + _loc30_ * _loc50_;
            _loc55_ = _loc25_ * _loc47_ + _loc30_ * _loc51_;
            _loc56_ = _loc25_ * _loc48_ + _loc30_ * _loc52_ + _loc19_._u;
            _loc57_ = _loc26_ * _loc45_ + _loc31_ * _loc49_;
            _loc58_ = _loc26_ * _loc46_ + _loc31_ * _loc50_;
            _loc59_ = _loc26_ * _loc47_ + _loc31_ * _loc51_;
            _loc60_ = _loc26_ * _loc48_ + _loc31_ * _loc52_ + _loc19_._v;
            for(_loc7_ in _loc42_)
            {
               delete _loc42_[_loc7_];
            }
            _loc5_ = 0;
            while(_loc5_ < _loc43_)
            {
               _loc9_ = _loc40_[_loc5_];
               for(_loc7_ in _loc41_)
               {
                  delete _loc41_[_loc7_];
               }
               _loc12_ = _loc9_.wrapper;
               while(_loc12_ != null)
               {
                  for(_loc7_ in _loc39_[_loc12_.vertex])
                  {
                     if(Boolean(_loc38_[_loc7_]) && !_loc42_[_loc7_])
                     {
                        _loc41_[_loc7_] = true;
                     }
                  }
                  _loc12_ = _loc12_.next;
               }
               for(_loc7_ in _loc41_)
               {
                  _loc8_ = _loc7_;
                  if(_loc32_ * _loc8_.normalX + _loc33_ * _loc8_.normalY + _loc34_ * _loc8_.normalZ >= param1)
                  {
                     _loc13_ = _loc8_.wrapper;
                     while(_loc13_ != null)
                     {
                        _loc18_ = _loc13_.vertex;
                        _loc61_ = _loc53_ * _loc18_._x + _loc54_ * _loc18_._y + _loc55_ * _loc18_._z + _loc56_ - _loc18_._u;
                        _loc62_ = _loc57_ * _loc18_._x + _loc58_ * _loc18_._y + _loc59_ * _loc18_._z + _loc60_ - _loc18_._v;
                        if(_loc61_ > param2 || _loc61_ < -param2 || _loc62_ > param2 || _loc62_ < -param2)
                        {
                           break;
                        }
                        _loc13_ = _loc13_.next;
                     }
                     if(_loc13_ == null)
                     {
                        _loc12_ = _loc9_.wrapper;
                        while(_loc12_ != null)
                        {
                           _loc14_ = _loc12_.next != null ? _loc12_.next : _loc9_.wrapper;
                           _loc13_ = _loc8_.wrapper;
                           while(_loc13_ != null)
                           {
                              _loc15_ = _loc13_.next != null ? _loc13_.next : _loc8_.wrapper;
                              if(_loc12_.vertex == _loc15_.vertex && _loc14_.vertex == _loc13_.vertex)
                              {
                                 break;
                              }
                              _loc13_ = _loc13_.next;
                           }
                           if(_loc13_ != null)
                           {
                              break;
                           }
                           _loc12_ = _loc12_.next;
                        }
                        if(_loc12_ != null)
                        {
                           _loc40_[_loc43_] = _loc8_;
                           _loc43_++;
                           delete _loc38_[_loc8_];
                        }
                     }
                     else
                     {
                        _loc42_[_loc8_] = true;
                     }
                  }
                  else
                  {
                     _loc42_[_loc8_] = true;
                  }
               }
               _loc5_++;
            }
            if(_loc43_ == 1)
            {
               this._faces[this.faceIdCounter] = _loc40_[0];
               ++this.faceIdCounter;
            }
            else
            {
               do
               {
                  _loc63_ = false;
                  _loc5_ = 0;
                  while(_loc5_ < _loc43_ - 1)
                  {
                     _loc9_ = _loc40_[_loc5_];
                     if(_loc9_ != null)
                     {
                        _loc6_ = 1;
                        for(; _loc6_ < _loc43_; _loc6_++)
                        {
                           _loc8_ = _loc40_[_loc6_];
                           if(_loc8_ != null)
                           {
                              _loc12_ = _loc9_.wrapper;
                              while(_loc12_ != null)
                              {
                                 _loc14_ = _loc12_.next != null ? _loc12_.next : _loc9_.wrapper;
                                 _loc13_ = _loc8_.wrapper;
                                 while(_loc13_ != null)
                                 {
                                    _loc15_ = _loc13_.next != null ? _loc13_.next : _loc8_.wrapper;
                                    if(_loc12_.vertex == _loc15_.vertex && _loc14_.vertex == _loc13_.vertex)
                                    {
                                       break;
                                    }
                                    _loc13_ = _loc13_.next;
                                 }
                                 if(_loc13_ != null)
                                 {
                                    break;
                                 }
                                 _loc12_ = _loc12_.next;
                              }
                              if(_loc12_ != null)
                              {
                                 while(true)
                                 {
                                    _loc16_ = _loc14_.next != null ? _loc14_.next : _loc9_.wrapper;
                                    _loc11_ = _loc8_.wrapper;
                                    while(_loc11_.next != _loc13_ && _loc11_.next != null)
                                    {
                                       _loc11_ = _loc11_.next;
                                    }
                                    if(_loc16_.vertex != _loc11_.vertex)
                                    {
                                       break;
                                    }
                                    _loc14_ = _loc16_;
                                    _loc13_ = _loc11_;
                                 }
                                 while(true)
                                 {
                                    _loc10_ = _loc9_.wrapper;
                                    while(_loc10_.next != _loc12_ && _loc10_.next != null)
                                    {
                                       _loc10_ = _loc10_.next;
                                    }
                                    _loc17_ = _loc15_.next != null ? _loc15_.next : _loc8_.wrapper;
                                    if(_loc10_.vertex != _loc17_.vertex)
                                    {
                                       break;
                                    }
                                    _loc12_ = _loc10_;
                                    _loc15_ = _loc17_;
                                 }
                                 _loc19_ = _loc12_.vertex;
                                 _loc20_ = _loc17_.vertex;
                                 _loc21_ = _loc10_.vertex;
                                 _loc22_ = _loc20_._x - _loc19_._x;
                                 _loc23_ = _loc20_._y - _loc19_._y;
                                 _loc24_ = _loc20_._z - _loc19_._z;
                                 _loc27_ = _loc21_._x - _loc19_._x;
                                 _loc28_ = _loc21_._y - _loc19_._y;
                                 _loc29_ = _loc21_._z - _loc19_._z;
                                 _loc32_ = _loc29_ * _loc23_ - _loc28_ * _loc24_;
                                 _loc33_ = _loc27_ * _loc24_ - _loc29_ * _loc22_;
                                 _loc34_ = _loc28_ * _loc22_ - _loc27_ * _loc23_;
                                 if(_loc32_ < _loc37_ && _loc32_ > -_loc37_ && _loc33_ < _loc37_ && _loc33_ > -_loc37_ && _loc34_ < _loc37_ && _loc34_ > -_loc37_)
                                 {
                                    if(_loc22_ * _loc27_ + _loc23_ * _loc28_ + _loc24_ * _loc29_ > 0)
                                    {
                                       continue;
                                    }
                                 }
                                 else if(_loc9_.normalX * _loc32_ + _loc9_.normalY * _loc33_ + _loc9_.normalZ * _loc34_ < 0)
                                 {
                                    continue;
                                 }
                                 _loc35_ = 1 / Math.sqrt(_loc22_ * _loc22_ + _loc23_ * _loc23_ + _loc24_ * _loc24_);
                                 _loc22_ *= _loc35_;
                                 _loc23_ *= _loc35_;
                                 _loc24_ *= _loc35_;
                                 _loc35_ = 1 / Math.sqrt(_loc27_ * _loc27_ + _loc28_ * _loc28_ + _loc29_ * _loc29_);
                                 _loc27_ *= _loc35_;
                                 _loc28_ *= _loc35_;
                                 _loc29_ *= _loc35_;
                                 if(_loc22_ * _loc27_ + _loc23_ * _loc28_ + _loc24_ * _loc29_ >= param3)
                                 {
                                    _loc19_ = _loc13_.vertex;
                                    _loc20_ = _loc16_.vertex;
                                    _loc21_ = _loc11_.vertex;
                                    _loc22_ = _loc20_._x - _loc19_._x;
                                    _loc23_ = _loc20_._y - _loc19_._y;
                                    _loc24_ = _loc20_._z - _loc19_._z;
                                    _loc27_ = _loc21_._x - _loc19_._x;
                                    _loc28_ = _loc21_._y - _loc19_._y;
                                    _loc29_ = _loc21_._z - _loc19_._z;
                                    _loc32_ = _loc29_ * _loc23_ - _loc28_ * _loc24_;
                                    _loc33_ = _loc27_ * _loc24_ - _loc29_ * _loc22_;
                                    _loc34_ = _loc28_ * _loc22_ - _loc27_ * _loc23_;
                                    if(_loc32_ < _loc37_ && _loc32_ > -_loc37_ && _loc33_ < _loc37_ && _loc33_ > -_loc37_ && _loc34_ < _loc37_ && _loc34_ > -_loc37_)
                                    {
                                       if(_loc22_ * _loc27_ + _loc23_ * _loc28_ + _loc24_ * _loc29_ > 0)
                                       {
                                          continue;
                                       }
                                    }
                                    else if(_loc9_.normalX * _loc32_ + _loc9_.normalY * _loc33_ + _loc9_.normalZ * _loc34_ < 0)
                                    {
                                       continue;
                                    }
                                    _loc35_ = 1 / Math.sqrt(_loc22_ * _loc22_ + _loc23_ * _loc23_ + _loc24_ * _loc24_);
                                    _loc22_ *= _loc35_;
                                    _loc23_ *= _loc35_;
                                    _loc24_ *= _loc35_;
                                    _loc35_ = 1 / Math.sqrt(_loc27_ * _loc27_ + _loc28_ * _loc28_ + _loc29_ * _loc29_);
                                    _loc27_ *= _loc35_;
                                    _loc28_ *= _loc35_;
                                    _loc29_ *= _loc35_;
                                    if(_loc22_ * _loc27_ + _loc23_ * _loc28_ + _loc24_ * _loc29_ >= param3)
                                    {
                                       _loc63_ = true;
                                       _loc64_ = new Face();
                                       _loc64_.normalX = _loc9_.normalX;
                                       _loc64_.normalY = _loc9_.normalY;
                                       _loc64_.normalZ = _loc9_.normalZ;
                                       _loc64_.offset = _loc9_.offset;
                                       _loc16_ = null;
                                       while(_loc14_ != _loc12_)
                                       {
                                          _loc17_ = new Wrapper();
                                          _loc17_.vertex = _loc14_.vertex;
                                          if(_loc16_ != null)
                                          {
                                             _loc16_.next = _loc17_;
                                          }
                                          else
                                          {
                                             _loc64_.wrapper = _loc17_;
                                          }
                                          _loc16_ = _loc17_;
                                          _loc14_ = _loc14_.next != null ? _loc14_.next : _loc9_.wrapper;
                                       }
                                       while(_loc15_ != _loc13_)
                                       {
                                          _loc17_ = new Wrapper();
                                          _loc17_.vertex = _loc15_.vertex;
                                          if(_loc16_ != null)
                                          {
                                             _loc16_.next = _loc17_;
                                          }
                                          else
                                          {
                                             _loc64_.wrapper = _loc17_;
                                          }
                                          _loc16_ = _loc17_;
                                          _loc15_ = _loc15_.next != null ? _loc15_.next : _loc8_.wrapper;
                                       }
                                       _loc40_[_loc5_] = _loc64_;
                                       _loc40_[_loc6_] = null;
                                       _loc9_ = _loc64_;
                                       if(param4)
                                       {
                                          break;
                                       }
                                    }
                                 }
                              }
                           }
                        }
                     }
                     _loc5_++;
                  }
               }
               while(_loc63_);
               _loc5_ = 0;
               while(_loc5_ < _loc43_)
               {
                  _loc9_ = _loc40_[_loc5_];
                  if(_loc9_ != null)
                  {
                     _loc9_.calculateBestSequenceAndNormal();
                     _loc9_.geometry = this;
                     this._faces[this.faceIdCounter] = _loc9_;
                     ++this.faceIdCounter;
                  }
                  _loc5_++;
               }
            }
         }
         for each(_loc9_ in this._faces)
         {
            _loc9_.geometry = this;
         }
         this.reset();
      }
      
      public function addVertex(param1:Number, param2:Number, param3:Number, param4:Number = 0, param5:Number = 0, param6:Object = null) : Vertex
      {
         if(param6 != null)
         {
            if(this._vertices[param6])
            {
               if(this._vertices[param6] is Vertex)
               {
                  throw new ArgumentError("Identifier " + param6 + " already exists.");
               }
               throw new ArgumentError("Identifier " + param6 + " is reserved and cannot be used.");
            }
         }
         else
         {
            while(this._vertices[this.vertexIdCounter])
            {
               ++this.vertexIdCounter;
            }
            param6 = this.vertexIdCounter;
         }
         var _loc7_:Vertex = new Vertex();
         _loc7_.geometry = this;
         _loc7_._x = param1;
         _loc7_._y = param2;
         _loc7_._z = param3;
         _loc7_._u = param4;
         _loc7_._v = param5;
         this._vertices[param6] = _loc7_;
         this.reset();
         return _loc7_;
      }
      
      public function hasFace(param1:Face) : Boolean
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter face must be non-null.");
         }
         return param1.geometry == this;
      }
      
      public function addFace(param1:Vector.<Vertex>, param2:Material = null, param3:Object = null) : Face
      {
         var _loc8_:Wrapper = null;
         var _loc9_:Vertex = null;
         if(param3 != null)
         {
            if(this._faces[param3])
            {
               if(this._faces[param3] is Face)
               {
                  throw new ArgumentError("Identifier " + param3 + " already exists.");
               }
               throw new ArgumentError("Identifier " + param3 + " is reserved and cannot be used.");
            }
         }
         else
         {
            while(this._faces[this.faceIdCounter])
            {
               ++this.faceIdCounter;
            }
            param3 = this.faceIdCounter;
         }
         if(param1 == null)
         {
            throw new TypeError("Parameter vertices must be non-null.");
         }
         var _loc4_:int = int(param1.length);
         if(_loc4_ < 3)
         {
            throw new ArgumentError(_loc4_ + " vertices not enough.");
         }
         var _loc5_:Face = new Face();
         var _loc6_:Wrapper = null;
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_)
         {
            _loc8_ = new Wrapper();
            _loc9_ = param1[_loc7_];
            if(_loc9_ == null)
            {
               throw new ArgumentError("Null vertex in vector.");
            }
            if(!this.hasVertex(_loc9_))
            {
               throw new ArgumentError("Vertex not found.");
            }
            _loc8_.vertex = _loc9_;
            if(_loc6_ != null)
            {
               _loc6_.next = _loc8_;
            }
            else
            {
               _loc5_.wrapper = _loc8_;
            }
            _loc6_ = _loc8_;
            _loc7_++;
         }
         _loc5_.geometry = this;
         this._faces[param3] = _loc5_;
         this.reset();
         return _loc5_;
      }
      
      alternativa3d function §_-C3§(param1:Boolean, param2:Boolean) : §_-Ln§
      {
         var _loc3_:Vector.<Vertex> = this.orderedVertices;
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:§_-Ln§ = new §_-Ln§();
         _loc5_.§_-2j§ = _loc4_;
         if(param2)
         {
            this.§_-O0§(_loc4_,_loc5_);
         }
         if(param1)
         {
            this.§_-Or§(_loc3_,_loc5_);
         }
         return _loc5_;
      }
      
      public function get faces() : Dictionary
      {
         var _loc2_:* = undefined;
         var _loc1_:Dictionary = new Dictionary();
         for(_loc2_ in this._faces)
         {
            _loc1_[_loc2_] = this._faces[_loc2_];
         }
         return _loc1_;
      }
      
      public function removeVertexById(param1:Object) : Vertex
      {
         var _loc3_:* = undefined;
         var _loc4_:Face = null;
         var _loc5_:Wrapper = null;
         if(param1 == null)
         {
            throw new TypeError("Parameter id must be non-null.");
         }
         if(!(this._vertices[param1] is Vertex))
         {
            throw new ArgumentError("Vertex not found.");
         }
         var _loc2_:Vertex = this._vertices[param1];
         _loc2_.geometry = null;
         delete this._vertices[param1];
         for(_loc3_ in this._faces)
         {
            _loc4_ = this._faces[_loc3_];
            _loc5_ = _loc4_.wrapper;
            while(_loc5_ != null)
            {
               if(_loc5_.vertex == _loc2_)
               {
                  _loc4_.geometry = null;
                  delete this._faces[_loc3_];
                  break;
               }
               _loc5_ = _loc5_.next;
            }
         }
         this.reset();
         return _loc2_;
      }
      
      private function calculateFaceTBNs() : Dictionary
      {
         var _loc2_:Face = null;
         var _loc3_:Wrapper = null;
         var _loc4_:Vertex = null;
         var _loc5_:Vertex = null;
         var _loc6_:Vertex = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:Number = NaN;
         var _loc29_:Number = NaN;
         var _loc30_:Vector3D = null;
         var _loc31_:Wrapper = null;
         var _loc32_:Vertex = null;
         var _loc33_:Vector.<Number> = null;
         var _loc1_:Dictionary = new Dictionary();
         for each(_loc2_ in this.faces)
         {
            _loc3_ = _loc2_.wrapper;
            _loc4_ = _loc3_.vertex;
            _loc3_ = _loc3_.next;
            _loc5_ = _loc3_.vertex;
            _loc3_ = _loc3_.next;
            _loc6_ = _loc3_.vertex;
            _loc7_ = _loc5_.u - _loc4_.u;
            _loc8_ = _loc4_.v - _loc5_.v;
            _loc9_ = _loc6_.u - _loc4_.u;
            _loc10_ = _loc4_.v - _loc6_.v;
            _loc11_ = 1 / (_loc7_ * _loc10_ - _loc9_ * _loc8_);
            _loc12_ = _loc5_.x - _loc4_.x;
            _loc13_ = _loc5_.y - _loc4_.y;
            _loc14_ = _loc5_.z - _loc4_.z;
            _loc15_ = _loc6_.x - _loc4_.x;
            _loc16_ = _loc6_.y - _loc4_.y;
            _loc17_ = _loc6_.z - _loc4_.z;
            _loc18_ = _loc10_ * _loc11_;
            _loc19_ = -_loc8_ * _loc11_;
            _loc20_ = -_loc9_ * _loc11_;
            _loc21_ = _loc7_ * _loc11_;
            _loc22_ = _loc18_ * _loc12_ + _loc19_ * _loc15_;
            _loc23_ = _loc18_ * _loc13_ + _loc19_ * _loc16_;
            _loc24_ = _loc18_ * _loc14_ + _loc19_ * _loc17_;
            _loc25_ = _loc20_ * _loc12_ + _loc21_ * _loc15_;
            _loc26_ = _loc20_ * _loc13_ + _loc21_ * _loc16_;
            _loc27_ = _loc20_ * _loc14_ + _loc21_ * _loc17_;
            _loc28_ = Math.sqrt(_loc22_ * _loc22_ + _loc23_ * _loc23_ + _loc24_ * _loc24_);
            _loc22_ /= _loc28_;
            _loc23_ /= _loc28_;
            _loc24_ /= _loc28_;
            _loc29_ = _loc25_ * _loc25_ + _loc26_ * _loc26_ + _loc27_ * _loc27_;
            _loc25_ /= _loc29_;
            _loc26_ /= _loc29_;
            _loc27_ /= _loc29_;
            _loc30_ = _loc2_.normal;
            _loc31_ = _loc2_.wrapper;
            while(_loc31_ != null)
            {
               _loc32_ = _loc31_.vertex;
               if(_loc32_.value != null)
               {
                  _loc32_ = _loc32_.value;
               }
               _loc33_ = _loc1_[_loc32_];
               if(_loc33_ == null)
               {
                  _loc33_ = new Vector.<Number>();
                  _loc33_[0] = _loc22_;
                  _loc33_[1] = _loc23_;
                  _loc33_[2] = _loc24_;
                  _loc33_[3] = _loc25_;
                  _loc33_[4] = _loc26_;
                  _loc33_[5] = _loc27_;
                  _loc33_[6] = _loc30_.x;
                  _loc33_[7] = _loc30_.y;
                  _loc33_[8] = _loc30_.z;
               }
               else
               {
                  _loc33_[0] += _loc22_;
                  _loc33_[1] += _loc23_;
                  _loc33_[2] += _loc24_;
                  _loc33_[3] += _loc25_;
                  _loc33_[4] += _loc26_;
                  _loc33_[5] += _loc27_;
                  _loc33_[6] += _loc30_.x;
                  _loc33_[7] += _loc30_.y;
                  _loc33_[8] += _loc30_.z;
               }
               _loc1_[_loc32_] = _loc33_;
               _loc31_ = _loc31_.next;
            }
         }
         return _loc1_;
      }
      
      private function §_-Or§(param1:Vector.<Vertex>, param2:§_-Ln§) : void
      {
         var _loc8_:uint = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Vertex = null;
         var _loc14_:* = 0;
         var _loc15_:uint = 0;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:uint = 0;
         var _loc19_:Face = null;
         var _loc20_:Wrapper = null;
         var _loc21_:Wrapper = null;
         var _loc22_:Wrapper = null;
         this.numTriangles = 0;
         var _loc3_:int = int(param1.length);
         var _loc4_:Vector.<Face> = this.orderedFaces;
         var _loc5_:int = int(_loc4_.length);
         if(_loc5_ <= 0)
         {
            return;
         }
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         this.numJointsInGeometry = 0;
         _loc9_ = 0;
         while(_loc9_ < _loc3_)
         {
            _loc11_ = param1[_loc9_];
            if(_loc11_._jointsIndices != null)
            {
               _loc8_ = _loc11_._jointsIndices.length;
               _loc10_ = 0;
               while(_loc10_ < _loc8_)
               {
                  _loc7_ = _loc11_._jointsIndices[_loc10_] + 1;
                  if(_loc7_ > this.numJointsInGeometry)
                  {
                     this.numJointsInGeometry = _loc7_;
                  }
                  _loc10_++;
               }
            }
            if(_loc11_._attributes != null)
            {
               _loc7_ = _loc11_._attributes.length;
               if(_loc7_ > _loc6_)
               {
                  _loc6_ = _loc7_;
               }
            }
            _loc9_++;
         }
         _loc6_ = _loc6_ + this.numJointsInGeometry + (this.hasTangents ? 12 : (this.hasNormals ? 8 : 5));
         var _loc12_:Vector.<Number> = new Vector.<Number>(_loc3_ * _loc6_);
         _loc9_ = 0;
         while(_loc9_ < _loc3_)
         {
            _loc11_ = param1[_loc9_];
            _loc14_ = int(_loc6_ * _loc9_);
            _loc12_[int(_loc14_++)] = _loc11_._x;
            _loc12_[int(_loc14_++)] = _loc11_._y;
            _loc12_[int(_loc14_++)] = _loc11_._z;
            _loc12_[int(_loc14_++)] = _loc11_._u;
            _loc12_[int(_loc14_++)] = _loc11_._v;
            if(this.hasTangents)
            {
               if(_loc11_.tangent == null)
               {
                  _loc12_[int(_loc14_++)] = 0;
                  _loc12_[int(_loc14_++)] = 0;
                  _loc12_[int(_loc14_++)] = 0;
                  _loc12_[int(_loc14_++)] = 0;
               }
               else
               {
                  _loc12_[int(_loc14_++)] = _loc11_.tangent.x;
                  _loc12_[int(_loc14_++)] = _loc11_.tangent.y;
                  _loc12_[int(_loc14_++)] = _loc11_.tangent.z;
                  _loc12_[int(_loc14_++)] = _loc11_.tangent.w;
               }
            }
            if(this.hasNormals)
            {
               if(_loc11_.normal == null)
               {
                  _loc12_[int(_loc14_++)] = 0;
                  _loc12_[int(_loc14_++)] = 0;
                  _loc12_[int(_loc14_++)] = 0;
               }
               else
               {
                  _loc12_[int(_loc14_++)] = _loc11_.normal.x;
                  _loc12_[int(_loc14_++)] = _loc11_.normal.y;
                  _loc12_[int(_loc14_++)] = _loc11_.normal.z;
               }
            }
            _loc17_ = 0;
            if(_loc11_._jointsIndices != null && _loc11_._jointsWeights != null)
            {
               _loc8_ = _loc11_._jointsIndices.length;
               _loc18_ = _loc11_._jointsWeights.length;
               _loc10_ = 0;
               while(_loc10_ < _loc18_)
               {
                  _loc17_ += _loc11_._jointsWeights[_loc10_];
                  _loc10_++;
               }
               if(_loc17_ > 0)
               {
                  _loc10_ = 0;
                  while(_loc10_ < _loc8_ && _loc10_ < _loc18_)
                  {
                     _loc15_ = _loc11_._jointsIndices[_loc10_];
                     _loc16_ = _loc11_._jointsWeights[_loc10_];
                     _loc12_[int(_loc14_ + _loc15_)] = _loc16_ / _loc17_;
                     _loc10_++;
                  }
               }
            }
            _loc14_ += this.numJointsInGeometry;
            if(_loc11_._attributes != null)
            {
               _loc7_ = _loc11_._attributes.length;
               _loc10_ = 0;
               while(_loc10_ < _loc7_)
               {
                  _loc12_[int(_loc14_++)] = _loc11_._attributes[_loc10_];
                  _loc10_++;
               }
            }
            _loc11_.index = _loc9_;
            _loc9_++;
         }
         var _loc13_:Vector.<uint> = new Vector.<uint>();
         _loc9_ = 0;
         while(_loc9_ < _loc5_)
         {
            _loc19_ = _loc4_[_loc9_];
            _loc20_ = _loc19_.wrapper;
            _loc21_ = _loc20_.next;
            _loc22_ = _loc21_.next;
            while(_loc22_ != null)
            {
               _loc13_.push(_loc20_.vertex.index);
               _loc13_.push(_loc21_.vertex.index);
               _loc13_.push(_loc22_.vertex.index);
               _loc21_ = _loc22_;
               ++this.numTriangles;
               _loc22_ = _loc22_.next;
            }
            _loc9_++;
         }
         param2.vertices = _loc12_;
         param2.faces = _loc13_;
         param2.§_-7m§ = _loc6_;
      }
      
      private function sort(param1:Vector.<int>, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:Vector.<int> = new Vector.<int>();
         _loc3_[0] = 0;
         _loc3_[1] = param2 - 1;
         var _loc4_:* = 2;
         while(_loc4_ > 0)
         {
            _loc4_--;
            _loc6_ = _loc5_ = _loc3_[_loc4_];
            _loc4_--;
            _loc8_ = _loc7_ = _loc3_[_loc4_];
            _loc9_ = param1[_loc5_ + _loc7_ >> 1];
            while(_loc8_ <= _loc6_)
            {
               _loc10_ = param1[_loc8_];
               while(_loc10_ > _loc9_)
               {
                  _loc8_++;
                  _loc10_ = param1[_loc8_];
               }
               _loc11_ = param1[_loc6_];
               while(_loc11_ < _loc9_)
               {
                  _loc6_--;
                  _loc11_ = param1[_loc6_];
               }
               if(_loc8_ <= _loc6_)
               {
                  param1[_loc8_] = _loc11_;
                  param1[_loc6_] = _loc10_;
                  _loc8_++;
                  _loc6_--;
               }
            }
            if(_loc7_ < _loc6_)
            {
               _loc3_[_loc4_] = _loc7_;
               _loc4_++;
               _loc3_[_loc4_] = _loc6_;
               _loc4_++;
            }
            if(_loc8_ < _loc5_)
            {
               _loc3_[_loc4_] = _loc8_;
               _loc4_++;
               _loc3_[_loc4_] = _loc5_;
               _loc4_++;
            }
         }
      }
      
      public function getFaceById(param1:Object) : Face
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter id must be non-null.");
         }
         if(!(this._faces[param1] is Face))
         {
            throw new ArgumentError("Face not found.");
         }
         return this._faces[param1];
      }
      
      public function addTriFace(param1:Vertex, param2:Vertex, param3:Vertex, param4:Material = null, param5:Object = null) : Face
      {
         if(param5 != null)
         {
            if(this._faces[param5])
            {
               if(this._faces[param5] is Face)
               {
                  throw new ArgumentError("Identifier " + param5 + " already exists.");
               }
               throw new ArgumentError("Identifier " + param5 + " is reserved and cannot be used.");
            }
         }
         else
         {
            while(this._faces[this.faceIdCounter])
            {
               ++this.faceIdCounter;
            }
            param5 = this.faceIdCounter;
         }
         if(param1 == null)
         {
            throw new TypeError("Parameter v1 must be non-null.");
         }
         if(param2 == null)
         {
            throw new TypeError("Parameter v2 must be non-null.");
         }
         if(param3 == null)
         {
            throw new TypeError("Parameter v3 must be non-null.");
         }
         if(!this.hasVertex(param1))
         {
            throw new ArgumentError("Vertex not found.");
         }
         if(!this.hasVertex(param2))
         {
            throw new ArgumentError("Vertex not found.");
         }
         if(!this.hasVertex(param3))
         {
            throw new ArgumentError("Vertex not found.");
         }
         var _loc6_:Face = new Face();
         _loc6_.geometry = this;
         _loc6_.wrapper = new Wrapper();
         _loc6_.wrapper.vertex = param1;
         _loc6_.wrapper.next = new Wrapper();
         _loc6_.wrapper.next.vertex = param2;
         _loc6_.wrapper.next.next = new Wrapper();
         _loc6_.wrapper.next.next.vertex = param3;
         this._faces[param5] = _loc6_;
         this.reset();
         return _loc6_;
      }
      
      public function removeVertex(param1:Vertex) : Vertex
      {
         var _loc2_:* = undefined;
         var _loc3_:Face = null;
         var _loc4_:Wrapper = null;
         if(param1 == null)
         {
            throw new TypeError("Parameter vertex must be non-null.");
         }
         if(!this.hasVertex(param1))
         {
            throw new ArgumentError("Vertex not found.");
         }
         param1.geometry = null;
         delete this._vertices[this.getVertexId(param1)];
         for(_loc2_ in this._faces)
         {
            _loc3_ = this._faces[_loc2_];
            _loc4_ = _loc3_.wrapper;
            while(_loc4_ != null)
            {
               if(_loc4_.vertex == param1)
               {
                  _loc3_.geometry = null;
                  delete this._faces[_loc2_];
                  break;
               }
               _loc4_ = _loc4_.next;
            }
         }
         this.reset();
         return param1;
      }
      
      alternativa3d function update(param1:Context3D) : void
      {
         var _loc4_:§_-Ln§ = null;
         var _loc2_:Boolean = this.indexBuffer == null;
         var _loc3_:Boolean = this.numAdditionalUVChannels > 0 && this.additionalUVChannels == null;
         if(_loc2_ || _loc3_)
         {
            _loc4_ = this.§_-C3§(_loc2_,_loc3_);
            if(_loc3_ && _loc4_.§_-HF§ != null)
            {
               this.additionalUVChannels = param1.createVertexBuffer(_loc4_.§_-2j§,2 * this.numAdditionalUVChannels);
               this.additionalUVChannels.uploadFromVector(_loc4_.§_-HF§,0,_loc4_.§_-2j§);
            }
            if(_loc2_ && _loc4_.vertices != null && _loc4_.faces != null)
            {
               this.vertexBuffer = param1.createVertexBuffer(_loc4_.§_-2j§,_loc4_.§_-7m§);
               this.vertexBuffer.uploadFromVector(_loc4_.vertices,0,_loc4_.§_-2j§);
               this.indexBuffer = param1.createIndexBuffer(_loc4_.faces.length);
               this.indexBuffer.uploadFromVector(_loc4_.faces,0,_loc4_.faces.length);
            }
         }
      }
      
      public function getFaceId(param1:Face) : Object
      {
         var _loc2_:* = undefined;
         if(param1 == null)
         {
            throw new TypeError("Parameter face must be non-null.");
         }
         var _loc3_:Boolean = false;
         for(_loc2_ in this._faces)
         {
            if(this._faces[_loc2_] == param1)
            {
               _loc3_ = true;
               break;
            }
         }
         if(!_loc3_)
         {
            throw new ArgumentError("Face not found.");
         }
         return _loc2_;
      }
      
      alternativa3d function reset() : void
      {
         this.vertexBuffer = null;
         this.indexBuffer = null;
      }
      
      public function hasVertexById(param1:Object) : Boolean
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter id must be non-null.");
         }
         return this._vertices[param1] is Vertex;
      }
      
      public function calculateTBNs(param1:Boolean = false, param2:Boolean = true) : void
      {
         var _loc3_:Vertex = null;
         var _loc5_:* = undefined;
         var _loc6_:Vector.<Vertex> = null;
         var _loc7_:int = 0;
         var _loc8_:Vector.<Number> = null;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:int = 0;
         if(param1)
         {
            _loc6_ = new Vector.<Vertex>();
            _loc7_ = 0;
            for each(_loc3_ in this._vertices)
            {
               _loc6_[_loc7_] = _loc3_;
               _loc7_++;
            }
            this.group(_loc6_,0,_loc7_,0,0,Number.MAX_VALUE,new Vector.<int>());
         }
         var _loc4_:Dictionary = this.calculateFaceTBNs();
         for(_loc5_ in _loc4_)
         {
            _loc3_ = _loc5_;
            _loc8_ = _loc4_[_loc3_];
            _loc9_ = _loc8_[0];
            _loc10_ = _loc8_[1];
            _loc11_ = _loc8_[2];
            _loc12_ = _loc8_[3];
            _loc13_ = _loc8_[4];
            _loc14_ = _loc8_[5];
            _loc15_ = _loc8_[6];
            _loc16_ = _loc8_[7];
            _loc17_ = _loc8_[8];
            _loc18_ = Math.sqrt(_loc15_ * _loc15_ + _loc16_ * _loc16_ + _loc17_ * _loc17_);
            _loc15_ /= _loc18_;
            _loc16_ /= _loc18_;
            _loc17_ /= _loc18_;
            _loc19_ = _loc15_ * _loc9_ + _loc16_ * _loc10_ + _loc17_ * _loc11_;
            _loc20_ = _loc9_ - _loc15_ * _loc19_;
            _loc21_ = _loc10_ - _loc16_ * _loc19_;
            _loc22_ = _loc11_ - _loc17_ * _loc19_;
            _loc23_ = Math.sqrt(_loc20_ * _loc20_ + _loc21_ * _loc21_ + _loc22_ * _loc22_);
            _loc24_ = _loc16_ * _loc20_ - _loc17_ * _loc21_;
            _loc25_ = _loc17_ * _loc20_ - _loc15_ * _loc22_;
            _loc26_ = _loc15_ * _loc21_ - _loc16_ * _loc20_;
            _loc19_ = _loc24_ * _loc12_ + _loc25_ * _loc13_ + _loc26_ * _loc14_;
            _loc27_ = _loc19_ < 0 ? -1 : 1;
            if(param2)
            {
               _loc3_._jointsIndices = null;
               _loc3_._jointsWeights = null;
            }
            _loc3_.normal = new Vector3D(_loc15_,_loc16_,_loc17_);
            _loc3_.tangent = new Vector3D(_loc20_ / _loc23_,_loc21_ / _loc23_,_loc22_ / _loc23_,_loc27_);
         }
         if(param1)
         {
            _loc28_ = 0;
            while(_loc28_ < _loc7_)
            {
               _loc3_ = _loc6_[_loc28_];
               if(_loc3_.value != null)
               {
                  if(_loc3_.value.normal != null)
                  {
                     _loc3_.normal = _loc3_.value.normal.clone();
                  }
                  if(_loc3_.value.tangent != null)
                  {
                     _loc3_.tangent = _loc3_.value.tangent.clone();
                  }
                  _loc3_.value = null;
               }
               _loc28_++;
            }
         }
         this.reset();
         this.hasNormals = true;
         this.hasTangents = true;
      }
      
      public function getVertexId(param1:Vertex) : Object
      {
         var _loc2_:* = undefined;
         if(param1 == null)
         {
            throw new TypeError("Parameter vertex must be non-null.");
         }
         var _loc3_:Boolean = false;
         for(_loc2_ in this._vertices)
         {
            if(this._vertices[_loc2_] == param1)
            {
               _loc3_ = true;
               break;
            }
         }
         if(!_loc3_)
         {
            throw new ArgumentError("Vertex not found.");
         }
         return _loc2_;
      }
      
      private function §_-O0§(param1:int, param2:§_-Ln§) : void
      {
         var _loc5_:Vector.<Point> = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Point = null;
         var _loc3_:Vector.<Number> = new Vector.<Number>(2 * param1 * this.numAdditionalUVChannels);
         var _loc4_:int = 0;
         for each(_loc5_ in this.uvChannels)
         {
            _loc6_ = int(_loc5_.length);
            _loc7_ = 0;
            while(_loc7_ < param1)
            {
               _loc8_ = 2 * (this.numAdditionalUVChannels * _loc7_ + _loc4_);
               if(_loc7_ < _loc6_)
               {
                  _loc9_ = _loc5_[_loc7_];
                  if(_loc9_ != null)
                  {
                     _loc3_[_loc8_] = _loc9_.x;
                     _loc3_[int(_loc8_ + 1)] = _loc9_.y;
                  }
               }
               _loc7_++;
            }
            _loc4_++;
         }
         param2.§_-HF§ = _loc3_;
         param2.numAdditionalUVChannels = this.numAdditionalUVChannels;
      }
      
      alternativa3d function §_-5a§(param1:Context3D, param2:int, param3:int, param4:ByteArray, param5:int, param6:ByteArray, param7:int, param8:ByteArray) : void
      {
         var _loc13_:Vector.<Number> = null;
         var _loc14_:int = 0;
         this.numTriangles = param5;
         this.vertexBuffer = param1.createVertexBuffer(param2,param3);
         var _loc9_:Vector.<Number> = new Vector.<Number>(param2 * param3);
         var _loc10_:int = 0;
         while(_loc10_ < _loc9_.length)
         {
            _loc9_[_loc10_] = param4.readFloat();
            _loc10_++;
         }
         this.vertexBuffer.uploadFromVector(_loc9_,0,param2);
         this.indexBuffer = param1.createIndexBuffer(param5 * 3);
         var _loc11_:Vector.<uint> = new Vector.<uint>(3 * param5);
         var _loc12_:int = 0;
         while(_loc12_ < 3 * param5)
         {
            _loc11_[_loc12_] = param6.readUnsignedShort();
            _loc12_++;
         }
         this.indexBuffer.uploadFromVector(_loc11_,0,3 * param5);
         this.numAdditionalUVChannels = param7;
         if(param7 > 0)
         {
            this.additionalUVChannels = param1.createVertexBuffer(param2,2 * param7);
            _loc13_ = new Vector.<Number>(2 * param7 * param2);
            _loc14_ = 0;
            while(_loc14_ < _loc13_.length)
            {
               _loc13_[_loc14_] = param8.readFloat();
               _loc14_++;
            }
            this.additionalUVChannels.uploadFromVector(_loc13_,0,param2);
         }
      }
      
      public function clone() : Geometry
      {
         var _loc2_:* = undefined;
         var _loc3_:Vertex = null;
         var _loc4_:Vertex = null;
         var _loc5_:Face = null;
         var _loc6_:Face = null;
         var _loc7_:Wrapper = null;
         var _loc8_:Wrapper = null;
         var _loc9_:Wrapper = null;
         var _loc1_:Geometry = new Geometry();
         _loc1_.vertexIdCounter = this.vertexIdCounter;
         _loc1_.faceIdCounter = this.faceIdCounter;
         for(_loc2_ in this._vertices)
         {
            _loc3_ = this._vertices[_loc2_];
            _loc4_ = _loc3_.clone();
            _loc3_.value = _loc4_;
            _loc4_.geometry = _loc1_;
            _loc1_._vertices[_loc2_] = _loc4_;
         }
         for(_loc2_ in this._faces)
         {
            _loc5_ = this._faces[_loc2_];
            _loc6_ = new Face();
            _loc7_ = null;
            _loc8_ = _loc5_.wrapper;
            while(_loc8_ != null)
            {
               _loc9_ = new Wrapper();
               _loc9_.vertex = _loc8_.vertex.value;
               if(_loc7_ != null)
               {
                  _loc7_.next = _loc9_;
               }
               else
               {
                  _loc6_.wrapper = _loc9_;
               }
               _loc7_ = _loc9_;
               _loc8_ = _loc8_.next;
            }
            _loc6_.geometry = _loc1_;
            _loc1_._faces[_loc2_] = _loc6_;
         }
         for each(_loc3_ in this._vertices)
         {
            _loc3_.value = null;
         }
         _loc1_.numTriangles = this.numTriangles;
         _loc1_.numJointsInGeometry = this.numJointsInGeometry;
         _loc1_.vertexBuffer = this.vertexBuffer;
         _loc1_.indexBuffer = this.indexBuffer;
         return _loc1_;
      }
      
      public function hasVertex(param1:Vertex) : Boolean
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter vertex must be non-null.");
         }
         return param1.geometry == this;
      }
      
      public function weldVertices(param1:Number = 0, param2:Number = 0) : void
      {
         var _loc3_:Vertex = null;
         var _loc6_:Face = null;
         var _loc7_:int = 0;
         var _loc8_:Wrapper = null;
         var _loc4_:Vector.<Vertex> = new Vector.<Vertex>();
         var _loc5_:int = 0;
         for each(_loc3_ in this._vertices)
         {
            _loc4_[_loc5_] = _loc3_;
            _loc5_++;
         }
         this.group(_loc4_,0,_loc5_,0,param1,param2,new Vector.<int>());
         for each(_loc6_ in this._faces)
         {
            _loc8_ = _loc6_.wrapper;
            while(_loc8_ != null)
            {
               if(_loc8_.vertex.value != null)
               {
                  _loc8_.vertex.geometry = null;
                  _loc8_.vertex = _loc8_.vertex.value;
               }
               _loc8_ = _loc8_.next;
            }
         }
         this._vertices = new Dictionary();
         this.vertexIdCounter = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc3_ = _loc4_[_loc7_];
            if(_loc3_.value == null)
            {
               this._vertices[this.vertexIdCounter] = _loc3_;
               ++this.vertexIdCounter;
            }
            _loc7_++;
         }
         this.reset();
      }
      
      public function get orderedFaces() : Vector.<Face>
      {
         var _loc5_:* = undefined;
         var _loc8_:* = 0;
         var _loc1_:Vector.<int> = new Vector.<int>();
         var _loc2_:int = 0;
         var _loc3_:Vector.<Face> = new Vector.<Face>();
         var _loc4_:int = 0;
         for(_loc5_ in this._faces)
         {
            if(_loc5_ is uint)
            {
               _loc1_[_loc2_] = _loc5_;
               _loc2_++;
            }
            else
            {
               _loc3_[_loc4_] = this._faces[_loc5_];
               _loc4_++;
            }
         }
         if(_loc2_ > 1)
         {
            this.sort(_loc1_,_loc2_);
         }
         var _loc6_:Vector.<Face> = new Vector.<Face>();
         var _loc7_:int = 0;
         _loc8_ = int(_loc2_ - 1);
         while(_loc8_ >= 0)
         {
            _loc6_[_loc7_] = this._faces[_loc1_[_loc8_]];
            _loc7_++;
            _loc8_--;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc4_)
         {
            _loc6_[_loc7_] = _loc3_[_loc8_];
            _loc7_++;
            _loc8_++;
         }
         return _loc6_;
      }
      
      public function addFaceByIds(param1:Array, param2:Material = null, param3:Object = null) : Face
      {
         var _loc8_:Wrapper = null;
         var _loc9_:Object = null;
         if(param3 != null)
         {
            if(this._faces[param3])
            {
               if(this._faces[param3] is Face)
               {
                  throw new ArgumentError("Identifier " + param3 + " already exists.");
               }
               throw new ArgumentError("Identifier " + param3 + " is reserved and cannot be used.");
            }
         }
         else
         {
            while(this._faces[this.faceIdCounter])
            {
               ++this.faceIdCounter;
            }
            param3 = this.faceIdCounter;
         }
         if(param1 == null)
         {
            throw new TypeError("Parameter vertices must be non-null.");
         }
         var _loc4_:int = int(param1.length);
         if(_loc4_ < 3)
         {
            throw new ArgumentError(_loc4_ + " vertices not enough.");
         }
         var _loc5_:Face = new Face();
         var _loc6_:Wrapper = null;
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_)
         {
            _loc8_ = new Wrapper();
            _loc9_ = param1[_loc7_];
            if(_loc9_ == null)
            {
               throw new ArgumentError("Null id in array.");
            }
            if(!this.hasVertexById(_loc9_))
            {
               throw new ArgumentError("Vertex not found.");
            }
            _loc8_.vertex = this._vertices[_loc9_];
            if(_loc6_ != null)
            {
               _loc6_.next = _loc8_;
            }
            else
            {
               _loc5_.wrapper = _loc8_;
            }
            _loc6_ = _loc8_;
            _loc7_++;
         }
         _loc5_.geometry = this;
         this._faces[param3] = _loc5_;
         this.reset();
         return _loc5_;
      }
      
      public function transform(param1:Matrix3D) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Vertex = null;
         var _loc7_:Vector.<Number> = null;
         if(param1 == null)
         {
            throw new TypeError("Parameter matrix must be non-null.");
         }
         var _loc5_:Vector.<Vertex> = new Vector.<Vertex>();
         var _loc6_:int = 0;
         for each(_loc4_ in this._vertices)
         {
            _loc5_[_loc6_] = _loc4_;
            _loc6_++;
         }
         _loc7_ = new Vector.<Number>();
         _loc2_ = 0;
         _loc3_ = 0;
         while(_loc2_ < _loc6_)
         {
            _loc4_ = _loc5_[_loc2_];
            _loc7_[_loc3_] = _loc4_._x;
            _loc3_++;
            _loc7_[_loc3_] = _loc4_._y;
            _loc3_++;
            _loc7_[_loc3_] = _loc4_._z;
            _loc3_++;
            _loc2_++;
         }
         param1.transformVectors(_loc7_,_loc7_);
         _loc2_ = 0;
         _loc3_ = 0;
         while(_loc2_ < _loc6_)
         {
            _loc4_ = _loc5_[_loc2_];
            _loc4_._x = _loc7_[_loc3_];
            _loc3_++;
            _loc4_._y = _loc7_[_loc3_];
            _loc3_++;
            _loc4_._z = _loc7_[_loc3_];
            _loc3_++;
            _loc2_++;
         }
         this.reset();
      }
      
      public function removeFaceById(param1:Object) : Face
      {
         if(param1 == null)
         {
            throw new TypeError("Parameter id must be non-null.");
         }
         if(!(this._faces[param1] is Face))
         {
            throw new ArgumentError("Face not found.");
         }
         var _loc2_:Face = this._faces[param1];
         _loc2_.geometry = null;
         delete this._faces[param1];
         this.reset();
         return _loc2_;
      }
      
      public function addVerticesAndFaces(param1:Vector.<Number>, param2:Vector.<Number>, param3:Vector.<uint>, param4:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:Face = null;
         var _loc12_:Wrapper = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:Vertex = null;
         var _loc16_:Wrapper = null;
         if(param1 == null)
         {
            throw new TypeError("Parameter vertices must be non-null.");
         }
         if(param2 == null)
         {
            throw new TypeError("Parameter uvs must be non-null.");
         }
         if(param3 == null)
         {
            throw new TypeError("Parameter indices must be non-null.");
         }
         var _loc8_:int = param1.length / 3;
         if(_loc8_ != param2.length / 2)
         {
            throw new ArgumentError("Vertices count and uvs count doesn\'t match.");
         }
         var _loc9_:int = int(param3.length);
         if(!param4 && Boolean(_loc9_ % 3))
         {
            throw new ArgumentError("Incorrect indices.");
         }
         _loc5_ = 0;
         _loc7_ = 0;
         while(_loc5_ < _loc9_)
         {
            if(_loc5_ == _loc7_)
            {
               _loc14_ = param4 ? int(param3[_loc5_]) : 3;
               if(_loc14_ < 3)
               {
                  throw new ArgumentError(_loc14_ + " vertices not enough.");
               }
               _loc7_ = param4 ? int(_loc14_ + ++_loc5_) : int(_loc5_ + _loc14_);
               if(_loc7_ > _loc9_)
               {
                  throw new ArgumentError("Incorrect indices.");
               }
            }
            _loc13_ = int(param3[_loc5_]);
            if(_loc13_ < 0 || _loc13_ >= _loc8_)
            {
               throw new RangeError("Index is out of bounds.");
            }
            _loc5_++;
         }
         var _loc10_:Vector.<Vertex> = new Vector.<Vertex>(_loc8_);
         _loc5_ = 0;
         _loc6_ = 0;
         _loc7_ = 0;
         while(_loc5_ < _loc8_)
         {
            _loc15_ = new Vertex();
            _loc15_._x = param1[_loc6_];
            _loc6_++;
            _loc15_._y = param1[_loc6_];
            _loc6_++;
            _loc15_._z = param1[_loc6_];
            _loc6_++;
            if(param2 != null)
            {
               _loc15_._u = param2[_loc7_];
               _loc7_++;
               _loc15_._v = param2[_loc7_];
               _loc7_++;
            }
            _loc15_.geometry = this;
            _loc10_[_loc5_] = _loc15_;
            while(this._vertices[this.vertexIdCounter])
            {
               ++this.vertexIdCounter;
            }
            this._vertices[this.vertexIdCounter] = _loc15_;
            _loc5_++;
         }
         _loc5_ = 0;
         _loc7_ = 0;
         while(_loc5_ < _loc9_)
         {
            if(_loc5_ == _loc7_)
            {
               _loc7_ = param4 ? int(param3[_loc5_] + ++_loc5_) : int(_loc5_ + 3);
               _loc12_ = null;
               _loc11_ = new Face();
               _loc11_.geometry = this;
               while(this._faces[this.faceIdCounter])
               {
                  ++this.faceIdCounter;
               }
               this._faces[this.faceIdCounter] = _loc11_;
            }
            _loc16_ = new Wrapper();
            _loc16_.vertex = _loc10_[param3[_loc5_]];
            if(_loc12_ != null)
            {
               _loc12_.next = _loc16_;
            }
            else
            {
               _loc11_.wrapper = _loc16_;
            }
            _loc12_ = _loc16_;
            _loc5_++;
         }
         this.reset();
      }
      
      alternativa3d function group(param1:Vector.<Vertex>, param2:int, param3:int, param4:int, param5:Number, param6:Number, param7:Vector.<int>) : void
      {
         var _loc8_:int = 0;
         var _loc9_:* = 0;
         var _loc10_:Vertex = null;
         var _loc11_:Number = NaN;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:Number = NaN;
         var _loc16_:Vertex = null;
         var _loc17_:Vertex = null;
         var _loc18_:Vertex = null;
         switch(param4)
         {
            case 0:
               _loc8_ = param2;
               while(_loc8_ < param3)
               {
                  _loc10_ = param1[_loc8_];
                  _loc10_.offset = _loc10_._x;
                  _loc8_++;
               }
               _loc11_ = param5;
               break;
            case 1:
               _loc8_ = param2;
               while(_loc8_ < param3)
               {
                  _loc10_ = param1[_loc8_];
                  _loc10_.offset = _loc10_._y;
                  _loc8_++;
               }
               _loc11_ = param5;
               break;
            case 2:
               _loc8_ = param2;
               while(_loc8_ < param3)
               {
                  _loc10_ = param1[_loc8_];
                  _loc10_.offset = _loc10_._z;
                  _loc8_++;
               }
               _loc11_ = param5;
               break;
            case 3:
               _loc8_ = param2;
               while(_loc8_ < param3)
               {
                  _loc10_ = param1[_loc8_];
                  _loc10_.offset = _loc10_._u;
                  _loc8_++;
               }
               _loc11_ = param6;
               break;
            case 4:
               _loc8_ = param2;
               while(_loc8_ < param3)
               {
                  _loc10_ = param1[_loc8_];
                  _loc10_.offset = _loc10_._v;
                  _loc8_++;
               }
               _loc11_ = param6;
         }
         param7[0] = param2;
         param7[1] = param3 - 1;
         var _loc12_:* = 2;
         while(_loc12_ > 0)
         {
            _loc12_--;
            _loc9_ = _loc13_ = param7[_loc12_];
            _loc12_--;
            _loc8_ = _loc14_ = param7[_loc12_];
            _loc10_ = param1[_loc13_ + _loc14_ >> 1];
            _loc15_ = _loc10_.offset;
            while(_loc8_ <= _loc9_)
            {
               _loc16_ = param1[_loc8_];
               while(_loc16_.offset > _loc15_)
               {
                  _loc8_++;
                  _loc16_ = param1[_loc8_];
               }
               _loc17_ = param1[_loc9_];
               while(_loc17_.offset < _loc15_)
               {
                  _loc9_--;
                  _loc17_ = param1[_loc9_];
               }
               if(_loc8_ <= _loc9_)
               {
                  param1[_loc8_] = _loc17_;
                  param1[_loc9_] = _loc16_;
                  _loc8_++;
                  _loc9_--;
               }
            }
            if(_loc14_ < _loc9_)
            {
               param7[_loc12_] = _loc14_;
               _loc12_++;
               param7[_loc12_] = _loc9_;
               _loc12_++;
            }
            if(_loc8_ < _loc13_)
            {
               param7[_loc12_] = _loc8_;
               _loc12_++;
               param7[_loc12_] = _loc13_;
               _loc12_++;
            }
         }
         _loc8_ = param2;
         _loc10_ = param1[_loc8_];
         _loc9_ = int(_loc8_ + 1);
         while(_loc9_ < param3)
         {
            _loc18_ = param1[_loc9_];
            if(_loc10_.offset - _loc18_.offset > _loc11_)
            {
               if(param4 < 4 && _loc9_ - _loc8_ > 1)
               {
                  this.group(param1,_loc8_,_loc9_,param4 + 1,param5,param6,param7);
               }
               _loc8_ = _loc9_;
               _loc10_ = param1[_loc8_];
            }
            else if(param4 == 4)
            {
               _loc18_.value = _loc10_;
            }
            _loc9_++;
         }
         if(param4 < 4 && _loc9_ - _loc8_ > 1)
         {
            this.group(param1,_loc8_,_loc9_,param4 + 1,param5,param6,param7);
         }
      }
   }
}

