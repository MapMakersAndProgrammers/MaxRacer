package alternativa.engine3d.loaders.collada
{
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.core.Vertex;
   import alternativa.engine3d.core.Wrapper;
   import alternativa.engine3d.core.Face;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Point;
   import flash.geom.Vector3D;
   
   use namespace alternativa3d;
   use namespace collada;
   
   public class DaePrimitive extends DaeElement
   {
      
      private var verticesInput:DaeInput;
      
      private var tangentsInputs:Vector.<DaeInput>;
      
      private var inputsStride:int;
      
      private var texCoordsInputs:Vector.<DaeInput>;
      
      private var biNormalsInputs:Vector.<DaeInput>;
      
      private var normalsInput:DaeInput;
      
      public function DaePrimitive(data:XML, document:DaeDocument)
      {
         super(data,document);
      }
      
      private function get type() : String
      {
         return data.localName() as String;
      }
      
      private function parseInputs() : void
      {
         var _loc5_:DaeInput = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         this.texCoordsInputs = new Vector.<DaeInput>();
         this.tangentsInputs = new Vector.<DaeInput>();
         this.biNormalsInputs = new Vector.<DaeInput>();
         var _loc1_:XMLList = data.input;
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
               case "VERTEX":
                  if(this.verticesInput == null)
                  {
                     this.verticesInput = _loc5_;
                  }
                  break;
               case "TEXCOORD":
                  this.texCoordsInputs.push(_loc5_);
                  break;
               case "NORMAL":
                  if(this.normalsInput == null)
                  {
                     this.normalsInput = _loc5_;
                  }
                  break;
               case "TEXTANGENT":
                  this.tangentsInputs.push(_loc5_);
                  break;
               case "TEXBINORMAL":
                  this.biNormalsInputs.push(_loc5_);
            }
         }
         this.inputsStride = _loc2_ + 1;
      }
      
      override protected function parseImplementation() : Boolean
      {
         this.parseInputs();
         return true;
      }
      
      private function fillInTriangles(param1:Geometry, param2:Material, param3:Vector.<Vertex>, param4:Vector.<DaeVertex>, param5:int, param6:int, param7:Array, param8:Vector.<VertexChannelData> = null, param9:VertexChannelData = null, param10:VertexChannelData = null, param11:VertexChannelData = null) : void
      {
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:Vertex = null;
         var _loc17_:Vertex = null;
         var _loc18_:Vertex = null;
         var _loc19_:int = 0;
         var _loc20_:VertexChannelData = null;
         var _loc21_:int = 0;
         var _loc12_:int = 0;
         while(_loc12_ < param6)
         {
            _loc13_ = 3 * this.inputsStride * _loc12_;
            _loc14_ = _loc13_ + this.inputsStride;
            _loc15_ = _loc14_ + this.inputsStride;
            _loc16_ = param3[param7[int(_loc13_ + param5)]];
            _loc17_ = param3[param7[int(_loc14_ + param5)]];
            _loc18_ = param3[param7[int(_loc15_ + param5)]];
            _loc21_ = param8 != null ? int(param8.length) : 0;
            _loc19_ = 0;
            while(_loc19_ < _loc21_)
            {
               _loc20_ = param8[_loc19_];
               _loc20_.index = param7[int(_loc13_ + _loc20_.offset)];
               _loc19_++;
            }
            if(param9 != null)
            {
               param9.index = param7[int(_loc13_ + param9.offset)];
               if(param10 != null)
               {
                  param10.index = param7[int(_loc13_ + param10.offset)];
                  param11.index = param7[int(_loc13_ + param11.offset)];
               }
            }
            _loc16_ = this.applyVertexChannels(param1,param4,_loc16_,param8,param9,param10,param11);
            _loc19_ = 0;
            while(_loc19_ < _loc21_)
            {
               _loc20_ = param8[_loc19_];
               _loc20_.index = param7[int(_loc14_ + _loc20_.offset)];
               _loc19_++;
            }
            if(param9 != null)
            {
               param9.index = param7[int(_loc14_ + param9.offset)];
               if(param10 != null)
               {
                  param10.index = param7[int(_loc14_ + param10.offset)];
                  param11.index = param7[int(_loc14_ + param11.offset)];
               }
            }
            _loc17_ = this.applyVertexChannels(param1,param4,_loc17_,param8,param9,param10,param11);
            _loc19_ = 0;
            while(_loc19_ < _loc21_)
            {
               _loc20_ = param8[_loc19_];
               _loc20_.index = param7[int(_loc15_ + _loc20_.offset)];
               _loc19_++;
            }
            if(param9 != null)
            {
               param9.index = param7[int(_loc15_ + param9.offset)];
               if(param10 != null)
               {
                  param10.index = param7[int(_loc15_ + param10.offset)];
                  param11.index = param7[int(_loc15_ + param11.offset)];
               }
            }
            _loc18_ = this.applyVertexChannels(param1,param4,_loc18_,param8,param9,param10,param11);
            this.addTriFaceToGeometry(param1,_loc16_,_loc17_,_loc18_);
            _loc12_++;
         }
      }
      
      private function vertexChannelsEquals(param1:DaeVertex, param2:Vector.<VertexChannelData>, param3:VertexChannelData, param4:VertexChannelData, param5:VertexChannelData) : Boolean
      {
         var _loc6_:int = 0;
         var _loc7_:Vector.<int> = null;
         var _loc8_:int = 0;
         var _loc9_:VertexChannelData = null;
         if(param2 != null)
         {
            _loc6_ = int(param2.length);
            _loc7_ = param1.uvChannels;
            _loc8_ = 0;
            while(_loc8_ < _loc6_)
            {
               _loc9_ = param2[_loc8_];
               if(_loc7_[_loc8_] != _loc9_.index)
               {
                  return false;
               }
               _loc8_++;
            }
         }
         if(param3 != null)
         {
            if(param1.normalIndex != param3.index)
            {
               return false;
            }
            if(param4 != null)
            {
               if(param1.tangentIndex != param4.index)
               {
                  return false;
               }
               if(param1.biNormalIndex != param5.index)
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      private function setVertexChannels(param1:Geometry, param2:Vector.<DaeVertex>, param3:Vertex, param4:Vector.<VertexChannelData>, param5:VertexChannelData, param6:VertexChannelData, param7:VertexChannelData) : void
      {
         var _loc9_:int = 0;
         var _loc10_:Vector.<Number> = null;
         var _loc11_:int = 0;
         var _loc12_:Vector.<int> = null;
         var _loc13_:int = 0;
         var _loc14_:VertexChannelData = null;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc8_:DaeVertex = new DaeVertex();
         param2[param3.index] = _loc8_;
         if(param4 != null)
         {
            _loc11_ = int(param4.length);
            _loc12_ = _loc8_.uvChannels;
            _loc13_ = 0;
            while(_loc13_ < _loc11_)
            {
               _loc14_ = param4[_loc13_];
               _loc12_[_loc13_] = _loc14_.index;
               _loc9_ = _loc14_.stride * _loc14_.index;
               _loc10_ = _loc14_.values;
               _loc15_ = _loc10_[_loc9_];
               _loc16_ = 1 - _loc10_[int(_loc9_ + 1)];
               if(_loc13_ > 0)
               {
                  _loc14_.channel[param3.index] = new Point(_loc15_,_loc16_);
               }
               else
               {
                  param3._u = _loc15_;
                  param3._v = _loc16_;
               }
               _loc13_++;
            }
         }
         if(param5 != null)
         {
            _loc8_.normalIndex = param5.index;
            _loc9_ = param5.stride * param5.index;
            _loc10_ = param5.values;
            param3.normal = new Vector3D(_loc10_[_loc9_],_loc10_[int(_loc9_ + 1)],_loc10_[int(_loc9_ + 2)]);
            if(param6 != null)
            {
               _loc8_.tangentIndex = param6.index;
               _loc8_.biNormalIndex = param7.index;
               _loc9_ = param6.stride * param6.index;
               _loc10_ = param6.values;
               param3.tangent = new Vector3D(_loc10_[_loc9_],_loc10_[int(_loc9_ + 1)],_loc10_[int(_loc9_ + 2)]);
               _loc9_ = param7.stride * param7.index;
               _loc10_ = param7.values;
               this.fillBiNormalDirectional(param3.normal,param3.tangent,_loc10_[_loc9_],_loc10_[int(_loc9_ + 1)],_loc10_[int(_loc9_ + 2)]);
            }
         }
      }
      
      public function fillInMesh(param1:Geometry, param2:Vector.<Vertex>, param3:Vector.<DaeVertex>, param4:DaeInstanceMaterial = null) : void
      {
         var _loc7_:Vector.<VertexChannelData> = null;
         var _loc8_:Material = null;
         var _loc10_:int = 0;
         var _loc14_:XML = null;
         var _loc15_:Array = null;
         var _loc16_:DaeMaterial = null;
         var _loc17_:int = 0;
         var _loc18_:VertexChannelData = null;
         var _loc19_:Vector.<Point> = null;
         var _loc20_:DaeSource = null;
         var _loc21_:int = 0;
         var _loc22_:DaeInput = null;
         var _loc23_:DaeInput = null;
         var _loc24_:DaeSource = null;
         var _loc25_:DaeSource = null;
         var _loc26_:int = 0;
         var _loc27_:Vertex = null;
         var _loc28_:DaeVertex = null;
         var _loc29_:XMLList = null;
         var _loc30_:int = 0;
         var _loc31_:XML = null;
         var _loc32_:Array = null;
         var _loc5_:XML = data.@count[0];
         if(_loc5_ == null)
         {
            document.logger.logNotEnoughDataError(data);
            return;
         }
         var _loc6_:int = parseInt(_loc5_.toString(),10);
         var _loc9_:int = -1;
         if(param4 != null)
         {
            _loc16_ = param4.material;
            _loc16_.parse();
            if(_loc16_.mainTexCoords != null)
            {
               _loc9_ = param4.getBindVertexInputSetNum(_loc16_.mainTexCoords);
            }
            _loc16_.used = true;
            _loc8_ = _loc16_.material;
         }
         _loc7_ = this.getTexCoordsDatas(_loc9_);
         if(_loc7_ != null)
         {
            _loc17_ = int(_loc7_.length);
            if(_loc17_ > 32)
            {
               _loc17_ = 32;
               _loc7_.length = 32;
            }
            if(_loc17_ > 1)
            {
               if(param1.uvChannels == null)
               {
                  param1.uvChannels = [];
               }
               _loc10_ = 1;
               while(_loc10_ < _loc17_)
               {
                  _loc18_ = _loc7_[_loc10_];
                  _loc19_ = param1.uvChannels[int(_loc10_ - 1)];
                  if(_loc19_ == null)
                  {
                     _loc19_ = new Vector.<Point>(param1.vertexIdCounter + 1);
                     param1.uvChannels[int(_loc10_ - 1)] = _loc19_;
                     ++param1.numAdditionalUVChannels;
                  }
                  _loc18_.channel = _loc19_;
                  _loc10_++;
               }
            }
         }
         var _loc11_:VertexChannelData = null;
         if(this.normalsInput != null)
         {
            _loc20_ = this.normalsInput.prepareSource(3);
            if(_loc20_ != null)
            {
               _loc11_ = new VertexChannelData(_loc20_.numbers,_loc20_.stride,this.normalsInput.offset);
               param1.hasNormals = true;
            }
         }
         var _loc12_:VertexChannelData = null;
         var _loc13_:VertexChannelData = null;
         if(_loc7_ != null && _loc11_ != null && this.biNormalsInputs.length > 0 && this.tangentsInputs.length > 0)
         {
            _loc21_ = VertexChannelData(_loc7_[0]).inputSet;
            _loc22_ = this.findInputBySet(this.tangentsInputs,_loc21_);
            _loc23_ = this.findInputBySet(this.biNormalsInputs,_loc21_);
            if(_loc23_ == null || _loc22_ == null)
            {
               _loc23_ = this.biNormalsInputs[0];
               _loc22_ = this.tangentsInputs[0];
            }
            _loc24_ = _loc22_.prepareSource(3);
            _loc25_ = _loc23_.prepareSource(3);
            if(_loc24_ != null && _loc25_ != null)
            {
               _loc12_ = new VertexChannelData(_loc24_.numbers,_loc24_.stride,_loc22_.offset);
               _loc13_ = new VertexChannelData(_loc25_.numbers,_loc25_.stride,_loc23_.offset);
               param1.hasTangents = true;
            }
         }
         if(_loc7_ != null || _loc11_ != null)
         {
            _loc26_ = _loc7_ != null ? int(_loc7_.length) : 0;
            for each(_loc27_ in param2)
            {
               _loc28_ = param3[_loc27_.index];
               if(_loc28_ != null)
               {
                  while(_loc27_ != null)
                  {
                     _loc28_ = param3[_loc27_.index];
                     _loc10_ = 0;
                     while(_loc10_ < _loc26_)
                     {
                        _loc28_.uvChannels[_loc10_] = -1;
                        _loc10_++;
                     }
                     _loc28_.normalIndex = -1;
                     _loc28_.tangentIndex = -1;
                     _loc28_.biNormalIndex = -1;
                     _loc27_ = _loc27_.value;
                  }
               }
            }
         }
         switch(this.type)
         {
            case "polygons":
               if(data.ph.length() > 0)
               {
               }
               _loc29_ = data.p;
               _loc30_ = _loc29_.length();
               _loc10_ = 0;
               while(_loc10_ < _loc30_)
               {
                  _loc15_ = parseIntsArray(_loc29_[_loc10_]);
                  this.fillInPolygon(param1,_loc8_,param2,param3,this.verticesInput.offset,_loc15_.length / this.inputsStride,_loc15_,_loc7_,_loc11_,_loc12_,_loc13_);
                  _loc10_++;
               }
               break;
            case "polylist":
               _loc14_ = data.p[0];
               if(_loc14_ == null)
               {
                  document.logger.logNotEnoughDataError(data);
                  return;
               }
               _loc15_ = parseIntsArray(_loc14_);
               _loc31_ = data.vcount[0];
               if(_loc31_ != null)
               {
                  _loc32_ = parseIntsArray(_loc31_);
                  if(_loc32_.length < _loc6_)
                  {
                     return;
                  }
                  this.fillInPolylist(param1,_loc8_,param2,param3,this.verticesInput.offset,_loc6_,_loc15_,_loc32_,_loc7_,_loc11_,_loc12_,_loc13_);
                  break;
               }
               if(_loc15_.length > 3)
               {
                  this.fillInPolygon(param1,_loc8_,param2,param3,this.verticesInput.offset,_loc6_,_loc15_,_loc7_,_loc11_,_loc12_,_loc13_);
               }
               break;
            case "triangles":
               _loc14_ = data.p[0];
               if(_loc14_ == null)
               {
                  document.logger.logNotEnoughDataError(data);
                  return;
               }
               _loc15_ = parseIntsArray(_loc14_);
               this.fillInTriangles(param1,_loc8_,param2,param3,this.verticesInput.offset,_loc6_,_loc15_,_loc7_,_loc11_,_loc12_,_loc13_);
         }
      }
      
      public function verticesEquals(otherVertices:DaeVertices) : Boolean
      {
         var _loc2_:DaeVertices = document.findVertices(this.verticesInput.source);
         if(_loc2_ == null)
         {
            document.logger.logNotFoundError(this.verticesInput.source);
         }
         return _loc2_ == otherVertices;
      }
      
      private function fillInPolylist(param1:Geometry, param2:Material, param3:Vector.<Vertex>, param4:Vector.<DaeVertex>, param5:int, param6:int, param7:Array, param8:Array, param9:Vector.<VertexChannelData> = null, param10:VertexChannelData = null, param11:VertexChannelData = null, param12:VertexChannelData = null) : void
      {
         var _loc15_:int = 0;
         var _loc16_:Vector.<Vertex> = null;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:Vertex = null;
         var _loc20_:int = 0;
         var _loc21_:int = 0;
         var _loc22_:VertexChannelData = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         while(_loc14_ < param6)
         {
            _loc15_ = int(param8[_loc14_]);
            if(_loc15_ >= 3)
            {
               _loc16_ = new Vector.<Vertex>(_loc15_);
               _loc17_ = 0;
               while(_loc17_ < _loc15_)
               {
                  _loc18_ = this.inputsStride * (_loc13_ + _loc17_);
                  _loc19_ = param3[param7[int(_loc18_ + param5)]];
                  if(param9 != null)
                  {
                     _loc20_ = int(param9.length);
                     _loc21_ = 0;
                     while(_loc21_ < _loc20_)
                     {
                        _loc22_ = param9[_loc21_];
                        _loc22_.index = param7[int(_loc18_ + _loc22_.offset)];
                        _loc21_++;
                     }
                  }
                  if(param10 != null)
                  {
                     param10.index = param7[int(_loc18_ + param10.offset)];
                     if(param11 != null)
                     {
                        param11.index = param7[int(_loc18_ + param11.offset)];
                        param12.index = param7[int(_loc18_ + param12.offset)];
                     }
                  }
                  _loc16_[_loc17_] = this.applyVertexChannels(param1,param4,_loc19_,param9,param10,param11,param12);
                  _loc17_++;
               }
               this.addFaceToGeometry(param1,_loc16_);
               _loc13_ += _loc15_;
            }
            _loc14_++;
         }
      }
      
      private function getTexCoordsDatas(mainSetNum:int) : Vector.<VertexChannelData>
      {
         var _loc3_:int = 0;
         var _loc6_:DaeInput = null;
         var _loc7_:DaeSource = null;
         var _loc8_:VertexChannelData = null;
         var _loc2_:DaeInput = this.findInputBySet(this.texCoordsInputs,mainSetNum);
         var _loc4_:int = int(this.texCoordsInputs.length);
         var _loc5_:Vector.<VertexChannelData> = new Vector.<VertexChannelData>();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc6_ = this.texCoordsInputs[_loc3_];
            _loc7_ = _loc6_.prepareSource(2);
            if(_loc7_ != null)
            {
               _loc8_ = new VertexChannelData(_loc7_.numbers,_loc7_.stride,_loc6_.offset,_loc6_.setNum);
               if(_loc6_ == _loc2_)
               {
                  _loc5_.unshift(_loc8_);
               }
               else
               {
                  _loc5_.push(_loc8_);
               }
            }
            _loc3_++;
         }
         return _loc5_.length > 0 ? _loc5_ : null;
      }
      
      private function applyVertexChannels(param1:Geometry, param2:Vector.<DaeVertex>, param3:Vertex, param4:Vector.<VertexChannelData>, param5:VertexChannelData, param6:VertexChannelData, param7:VertexChannelData) : Vertex
      {
         if(param4 == null && param5 == null)
         {
            return param3;
         }
         var _loc8_:DaeVertex = param2[param3.index];
         if(_loc8_ == null)
         {
            this.setVertexChannels(param1,param2,param3,param4,param5,param6,param7);
            return param3;
         }
         if(this.vertexChannelsEquals(_loc8_,param4,param5,param6,param7))
         {
            return param3;
         }
         while(param3.value != null)
         {
            param3 = param3.value;
            _loc8_ = param2[param3.index];
            if(this.vertexChannelsEquals(_loc8_,param4,param5,param6,param7))
            {
               return param3;
            }
         }
         var _loc9_:Vertex = param1.addVertex(param3._x,param3._y,param3._z);
         param3.value = _loc9_;
         _loc9_.index = param1.vertexIdCounter;
         this.setVertexChannels(param1,param2,_loc9_,param4,param5,param6,param7);
         return _loc9_;
      }
      
      public function get materialSymbol() : String
      {
         var _loc1_:XML = data.@material[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
      
      private function fillInPolygon(param1:Geometry, param2:Material, param3:Vector.<Vertex>, param4:Vector.<DaeVertex>, param5:int, param6:int, param7:Array, param8:Vector.<VertexChannelData> = null, param9:VertexChannelData = null, param10:VertexChannelData = null, param11:VertexChannelData = null) : void
      {
         var _loc14_:int = 0;
         var _loc15_:Vertex = null;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:VertexChannelData = null;
         var _loc12_:Vector.<Vertex> = new Vector.<Vertex>(param6);
         var _loc13_:int = 0;
         while(_loc13_ < param6)
         {
            _loc14_ = this.inputsStride * _loc13_;
            _loc15_ = param3[param7[int(_loc14_ + param5)]];
            if(param8 != null)
            {
               _loc16_ = int(param8.length);
               _loc17_ = 0;
               while(_loc17_ < _loc16_)
               {
                  _loc18_ = param8[_loc17_];
                  _loc18_.index = param7[int(_loc14_ + _loc18_.offset)];
                  _loc17_++;
               }
            }
            if(param9 != null)
            {
               param9.index = param7[int(_loc14_ + param9.offset)];
               if(param10 != null)
               {
                  param10.index = param7[int(_loc14_ + param10.offset)];
                  param11.index = param7[int(_loc14_ + param11.offset)];
               }
            }
            _loc12_[_loc13_] = this.applyVertexChannels(param1,param4,_loc15_,param8,param9,param10,param11);
            _loc13_++;
         }
         this.addFaceToGeometry(param1,_loc12_);
      }
      
      private function addFaceToGeometry(geometry:Geometry, value:Vector.<Vertex>) : void
      {
         var _loc7_:Wrapper = null;
         var _loc3_:Face = new Face();
         var _loc4_:Wrapper = null;
         var _loc5_:int = 0;
         var _loc6_:int = int(value.length);
         while(_loc5_ < _loc6_)
         {
            _loc7_ = new Wrapper();
            _loc7_.vertex = value[_loc5_];
            if(_loc4_ != null)
            {
               _loc4_.next = _loc7_;
            }
            else
            {
               _loc3_.wrapper = _loc7_;
            }
            _loc4_ = _loc7_;
            _loc5_++;
         }
         _loc3_.geometry = geometry;
         geometry._faces[int(geometry.faceIdCounter++)] = _loc3_;
      }
      
      private function addTriFaceToGeometry(geometry:Geometry, a:Vertex, b:Vertex, c:Vertex) : void
      {
         var _loc5_:Face = new Face();
         var _loc6_:Wrapper = new Wrapper();
         _loc6_.vertex = a;
         var _loc7_:Wrapper = new Wrapper();
         _loc7_.vertex = b;
         var _loc8_:Wrapper = new Wrapper();
         _loc8_.vertex = c;
         _loc6_.next = _loc7_;
         _loc7_.next = _loc8_;
         _loc8_.next = null;
         _loc5_.wrapper = _loc6_;
         _loc5_.geometry = geometry;
         geometry._faces[int(geometry.faceIdCounter++)] = _loc5_;
      }
      
      private function fillBiNormalDirectional(normal:Vector3D, tangent:Vector3D, biNormalX:Number, biNormalY:Number, biNormalZ:Number) : void
      {
         var _loc6_:Number = normal.y * tangent.z - normal.z * tangent.y;
         var _loc7_:Number = normal.z * tangent.x - normal.x * tangent.z;
         var _loc8_:Number = normal.x * tangent.y - normal.y * tangent.x;
         var _loc9_:Number = _loc6_ * biNormalX + _loc7_ * biNormalY + _loc8_ * biNormalZ;
         tangent.w = _loc9_ < 0 ? -1 : 1;
      }
      
      private function findInputBySet(inputs:Vector.<DaeInput>, setNum:int) : DaeInput
      {
         var _loc5_:DaeInput = null;
         var _loc3_:int = 0;
         var _loc4_:int = int(inputs.length);
         while(_loc3_ < _loc4_)
         {
            _loc5_ = inputs[_loc3_];
            if(_loc5_.setNum == setNum)
            {
               return _loc5_;
            }
            _loc3_++;
         }
         return null;
      }
   }
}

import flash.geom.Point;

class VertexChannelData
{
   
   public var index:int;
   
   public var values:Vector.<Number>;
   
   public var channel:Vector.<Point>;
   
   public var offset:int;
   
   public var inputSet:int;
   
   public var stride:int;
   
   public function VertexChannelData(values:Vector.<Number>, stride:int, offset:int, inputSet:int = 0)
   {
      super();
      this.values = values;
      this.stride = stride;
      this.offset = offset;
      this.inputSet = inputSet;
   }
}
