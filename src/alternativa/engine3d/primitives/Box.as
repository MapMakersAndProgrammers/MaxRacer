package alternativa.engine3d.primitives
{
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Vertex;
   import alternativa.engine3d.core.Wrapper;
   import alternativa.engine3d.core.Face;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class Box extends Mesh
   {
      
      public function Box(param1:Number = 100, param2:Number = 100, param3:Number = 100, param4:uint = 1, param5:uint = 1, param6:uint = 1, param7:Boolean = false, param8:Boolean = false, param9:Material = null)
      {
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         super();
         if(param4 <= 0 || param5 <= 0 || param6 <= 0)
         {
            return;
         }
         this.material = param9;
         geometry = new Geometry();
         var _loc13_:int = param4 + 1;
         var _loc14_:int = param5 + 1;
         var _loc15_:int = param6 + 1;
         var _loc16_:Number = param1 * 0.5;
         var _loc17_:Number = param2 * 0.5;
         var _loc18_:Number = param3 * 0.5;
         var _loc19_:Number = 1 / param4;
         var _loc20_:Number = 1 / param5;
         var _loc21_:Number = 1 / param6;
         var _loc22_:Number = param1 / param4;
         var _loc23_:Number = param2 / param5;
         var _loc24_:Number = param3 / param6;
         var _loc25_:Vector.<Vertex> = new Vector.<Vertex>();
         var _loc26_:* = 0;
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc14_)
            {
               var _loc28_:Number;
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc10_ * _loc22_ - _loc16_,_loc11_ * _loc23_ - _loc17_,-_loc18_,(param4 - _loc10_) * _loc19_,(param5 - _loc11_) * _loc20_);
               _loc11_++;
            }
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc14_)
            {
               if(_loc10_ < param4 && _loc11_ < param5)
               {
                  this.createFace(_loc25_[(_loc10_ + 1) * _loc14_ + _loc11_ + 1],_loc25_[(_loc10_ + 1) * _loc14_ + _loc11_],_loc25_[_loc10_ * _loc14_ + _loc11_],_loc25_[_loc10_ * _loc14_ + _loc11_ + 1],0,0,-1,_loc18_,param7,param8);
               }
               _loc11_++;
            }
            _loc10_++;
         }
         var _loc27_:uint = _loc13_ * _loc14_;
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc14_)
            {
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc10_ * _loc22_ - _loc16_,_loc11_ * _loc23_ - _loc17_,_loc18_,_loc10_ * _loc19_,(param5 - _loc11_) * _loc20_);
               _loc11_++;
            }
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc14_)
            {
               if(_loc10_ < param4 && _loc11_ < param5)
               {
                  this.createFace(_loc25_[_loc27_ + _loc10_ * _loc14_ + _loc11_],_loc25_[_loc27_ + (_loc10_ + 1) * _loc14_ + _loc11_],_loc25_[_loc27_ + (_loc10_ + 1) * _loc14_ + _loc11_ + 1],_loc25_[_loc27_ + _loc10_ * _loc14_ + _loc11_ + 1],0,0,1,_loc18_,param7,param8);
               }
               _loc11_++;
            }
            _loc10_++;
         }
         _loc27_ += _loc13_ * _loc14_;
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc15_)
            {
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc10_ * _loc22_ - _loc16_,-_loc17_,_loc12_ * _loc24_ - _loc18_,_loc10_ * _loc19_,(param6 - _loc12_) * _loc21_);
               _loc12_++;
            }
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc15_)
            {
               if(_loc10_ < param4 && _loc12_ < param6)
               {
                  this.createFace(_loc25_[_loc27_ + _loc10_ * _loc15_ + _loc12_],_loc25_[_loc27_ + (_loc10_ + 1) * _loc15_ + _loc12_],_loc25_[_loc27_ + (_loc10_ + 1) * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + _loc10_ * _loc15_ + _loc12_ + 1],0,-1,0,_loc17_,param7,param8);
               }
               _loc12_++;
            }
            _loc10_++;
         }
         _loc27_ += _loc13_ * _loc15_;
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc15_)
            {
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc10_ * _loc22_ - _loc16_,_loc17_,_loc12_ * _loc24_ - _loc18_,(param4 - _loc10_) * _loc19_,(param6 - _loc12_) * _loc21_);
               _loc12_++;
            }
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc15_)
            {
               if(_loc10_ < param4 && _loc12_ < param6)
               {
                  this.createFace(_loc25_[_loc27_ + _loc10_ * _loc15_ + _loc12_],_loc25_[_loc27_ + _loc10_ * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + (_loc10_ + 1) * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + (_loc10_ + 1) * _loc15_ + _loc12_],0,1,0,_loc17_,param7,param8);
               }
               _loc12_++;
            }
            _loc10_++;
         }
         _loc27_ += _loc13_ * _loc15_;
         _loc11_ = 0;
         while(_loc11_ < _loc14_)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc15_)
            {
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(-_loc16_,_loc11_ * _loc23_ - _loc17_,_loc12_ * _loc24_ - _loc18_,(param5 - _loc11_) * _loc20_,(param6 - _loc12_) * _loc21_);
               _loc12_++;
            }
            _loc11_++;
         }
         _loc11_ = 0;
         while(_loc11_ < _loc14_)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc15_)
            {
               if(_loc11_ < param5 && _loc12_ < param6)
               {
                  this.createFace(_loc25_[_loc27_ + _loc11_ * _loc15_ + _loc12_],_loc25_[_loc27_ + _loc11_ * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + (_loc11_ + 1) * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + (_loc11_ + 1) * _loc15_ + _loc12_],-1,0,0,_loc16_,param7,param8);
               }
               _loc12_++;
            }
            _loc11_++;
         }
         _loc27_ += _loc14_ * _loc15_;
         _loc11_ = 0;
         while(_loc11_ < _loc14_)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc15_)
            {
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc16_,_loc11_ * _loc23_ - _loc17_,_loc12_ * _loc24_ - _loc18_,_loc11_ * _loc20_,(param6 - _loc12_) * _loc21_);
               _loc12_++;
            }
            _loc11_++;
         }
         _loc11_ = 0;
         while(_loc11_ < _loc14_)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc15_)
            {
               if(_loc11_ < param5 && _loc12_ < param6)
               {
                  this.createFace(_loc25_[_loc27_ + _loc11_ * _loc15_ + _loc12_],_loc25_[_loc27_ + (_loc11_ + 1) * _loc15_ + _loc12_],_loc25_[_loc27_ + (_loc11_ + 1) * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + _loc11_ * _loc15_ + _loc12_ + 1],1,0,0,_loc16_,param7,param8);
               }
               _loc12_++;
            }
            _loc11_++;
         }
         boundMinX = -_loc16_;
         boundMinY = -_loc17_;
         boundMinZ = -_loc18_;
         boundMaxX = _loc16_;
         boundMaxY = _loc17_;
         boundMaxZ = _loc18_;
      }
      
      private function createVertex(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Vertex
      {
         var _loc6_:Vertex = new Vertex();
         _loc6_._x = param1;
         _loc6_._y = param2;
         _loc6_._z = param3;
         _loc6_._u = param4;
         _loc6_._v = param5;
         _loc6_.geometry = geometry;
         var _loc7_:Number;
         geometry._vertices[_loc7_ = geometry.vertexIdCounter++] = _loc6_;
         return _loc6_;
      }
      
      private function createFace(param1:Vertex, param2:Vertex, param3:Vertex, param4:Vertex, param5:Number, param6:Number, param7:Number, param8:Number, param9:Boolean, param10:Boolean) : void
      {
         var _loc11_:Vertex = null;
         var _loc12_:Face = null;
         if(param9)
         {
            param5 = -param5;
            param6 = -param6;
            param7 = -param7;
            param8 = -param8;
            _loc11_ = param1;
            param1 = param4;
            param4 = _loc11_;
            _loc11_ = param2;
            param2 = param3;
            param3 = _loc11_;
         }
         if(param10)
         {
            _loc12_ = new Face();
            _loc12_.geometry = geometry;
            _loc12_.wrapper = new Wrapper();
            _loc12_.wrapper.vertex = param1;
            _loc12_.wrapper.next = new Wrapper();
            _loc12_.wrapper.next.vertex = param2;
            _loc12_.wrapper.next.next = new Wrapper();
            _loc12_.wrapper.next.next.vertex = param3;
            _loc12_.normalX = param5;
            _loc12_.normalY = param6;
            _loc12_.normalZ = param7;
            _loc12_.offset = param8;
            var _loc13_:Number;
            geometry._faces[_loc13_ = geometry.faceIdCounter++] = _loc12_;
            _loc12_ = new Face();
            _loc12_.geometry = geometry;
            _loc12_.wrapper = new Wrapper();
            _loc12_.wrapper.vertex = param1;
            _loc12_.wrapper.next = new Wrapper();
            _loc12_.wrapper.next.vertex = param3;
            _loc12_.wrapper.next.next = new Wrapper();
            _loc12_.wrapper.next.next.vertex = param4;
            _loc12_.normalX = param5;
            _loc12_.normalY = param6;
            _loc12_.normalZ = param7;
            _loc12_.offset = param8;
            var _loc14_:Number;
            geometry._faces[_loc14_ = geometry.faceIdCounter++] = _loc12_;
         }
         else
         {
            _loc12_ = new Face();
            _loc12_.geometry = geometry;
            _loc12_.wrapper = new Wrapper();
            _loc12_.wrapper.vertex = param1;
            _loc12_.wrapper.next = new Wrapper();
            _loc12_.wrapper.next.vertex = param2;
            _loc12_.wrapper.next.next = new Wrapper();
            _loc12_.wrapper.next.next.vertex = param3;
            _loc12_.wrapper.next.next.next = new Wrapper();
            _loc12_.wrapper.next.next.next.vertex = param4;
            _loc12_.normalX = param5;
            _loc12_.normalY = param6;
            _loc12_.normalZ = param7;
            _loc12_.offset = param8;
            geometry._faces[_loc13_ = geometry.faceIdCounter++] = _loc12_;
         }
      }
      
      override public function clone() : Object3D
      {
         var _loc1_:Box = new Box();
         _loc1_.cloneBaseProperties(this);
         _loc1_.material = material;
         _loc1_.geometry = geometry;
         return _loc1_;
      }
   }
}

