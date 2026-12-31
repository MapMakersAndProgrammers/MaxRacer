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
      
      public function Box(width:Number = 100, length:Number = 100, height:Number = 100, widthSegments:uint = 1, lengthSegments:uint = 1, heightSegments:uint = 1, reverse:Boolean = false, triangulate:Boolean = false, material:Material = null)
      {
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         super();
         if(widthSegments <= 0 || lengthSegments <= 0 || heightSegments <= 0)
         {
            return;
         }
         this.material = material;
         geometry = new Geometry();
         var _loc13_:int = widthSegments + 1;
         var _loc14_:int = lengthSegments + 1;
         var _loc15_:int = heightSegments + 1;
         var _loc16_:Number = width * 0.5;
         var _loc17_:Number = length * 0.5;
         var _loc18_:Number = height * 0.5;
         var _loc19_:Number = 1 / widthSegments;
         var _loc20_:Number = 1 / lengthSegments;
         var _loc21_:Number = 1 / heightSegments;
         var _loc22_:Number = width / widthSegments;
         var _loc23_:Number = length / lengthSegments;
         var _loc24_:Number = height / heightSegments;
         var _loc25_:Vector.<Vertex> = new Vector.<Vertex>();
         var _loc26_:* = 0;
         _loc10_ = 0;
         while(_loc10_ < _loc13_)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc14_)
            {
               var _loc28_:Number;
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc10_ * _loc22_ - _loc16_,_loc11_ * _loc23_ - _loc17_,-_loc18_,(widthSegments - _loc10_) * _loc19_,(lengthSegments - _loc11_) * _loc20_);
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
               if(_loc10_ < widthSegments && _loc11_ < lengthSegments)
               {
                  this.createFace(_loc25_[(_loc10_ + 1) * _loc14_ + _loc11_ + 1],_loc25_[(_loc10_ + 1) * _loc14_ + _loc11_],_loc25_[_loc10_ * _loc14_ + _loc11_],_loc25_[_loc10_ * _loc14_ + _loc11_ + 1],0,0,-1,_loc18_,reverse,triangulate);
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
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc10_ * _loc22_ - _loc16_,_loc11_ * _loc23_ - _loc17_,_loc18_,_loc10_ * _loc19_,(lengthSegments - _loc11_) * _loc20_);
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
               if(_loc10_ < widthSegments && _loc11_ < lengthSegments)
               {
                  this.createFace(_loc25_[_loc27_ + _loc10_ * _loc14_ + _loc11_],_loc25_[_loc27_ + (_loc10_ + 1) * _loc14_ + _loc11_],_loc25_[_loc27_ + (_loc10_ + 1) * _loc14_ + _loc11_ + 1],_loc25_[_loc27_ + _loc10_ * _loc14_ + _loc11_ + 1],0,0,1,_loc18_,reverse,triangulate);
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
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc10_ * _loc22_ - _loc16_,-_loc17_,_loc12_ * _loc24_ - _loc18_,_loc10_ * _loc19_,(heightSegments - _loc12_) * _loc21_);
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
               if(_loc10_ < widthSegments && _loc12_ < heightSegments)
               {
                  this.createFace(_loc25_[_loc27_ + _loc10_ * _loc15_ + _loc12_],_loc25_[_loc27_ + (_loc10_ + 1) * _loc15_ + _loc12_],_loc25_[_loc27_ + (_loc10_ + 1) * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + _loc10_ * _loc15_ + _loc12_ + 1],0,-1,0,_loc17_,reverse,triangulate);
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
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc10_ * _loc22_ - _loc16_,_loc17_,_loc12_ * _loc24_ - _loc18_,(widthSegments - _loc10_) * _loc19_,(heightSegments - _loc12_) * _loc21_);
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
               if(_loc10_ < widthSegments && _loc12_ < heightSegments)
               {
                  this.createFace(_loc25_[_loc27_ + _loc10_ * _loc15_ + _loc12_],_loc25_[_loc27_ + _loc10_ * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + (_loc10_ + 1) * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + (_loc10_ + 1) * _loc15_ + _loc12_],0,1,0,_loc17_,reverse,triangulate);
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
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(-_loc16_,_loc11_ * _loc23_ - _loc17_,_loc12_ * _loc24_ - _loc18_,(lengthSegments - _loc11_) * _loc20_,(heightSegments - _loc12_) * _loc21_);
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
               if(_loc11_ < lengthSegments && _loc12_ < heightSegments)
               {
                  this.createFace(_loc25_[_loc27_ + _loc11_ * _loc15_ + _loc12_],_loc25_[_loc27_ + _loc11_ * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + (_loc11_ + 1) * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + (_loc11_ + 1) * _loc15_ + _loc12_],-1,0,0,_loc16_,reverse,triangulate);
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
               _loc25_[_loc28_ = _loc26_++] = this.createVertex(_loc16_,_loc11_ * _loc23_ - _loc17_,_loc12_ * _loc24_ - _loc18_,_loc11_ * _loc20_,(heightSegments - _loc12_) * _loc21_);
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
               if(_loc11_ < lengthSegments && _loc12_ < heightSegments)
               {
                  this.createFace(_loc25_[_loc27_ + _loc11_ * _loc15_ + _loc12_],_loc25_[_loc27_ + (_loc11_ + 1) * _loc15_ + _loc12_],_loc25_[_loc27_ + (_loc11_ + 1) * _loc15_ + _loc12_ + 1],_loc25_[_loc27_ + _loc11_ * _loc15_ + _loc12_ + 1],1,0,0,_loc16_,reverse,triangulate);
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
      
      private function createVertex(x:Number, y:Number, z:Number, u:Number, v:Number) : Vertex
      {
         var _loc6_:Vertex = new Vertex();
         _loc6_._x = x;
         _loc6_._y = y;
         _loc6_._z = z;
         _loc6_._u = u;
         _loc6_._v = v;
         _loc6_.geometry = geometry;
         var _loc7_:Number;
         geometry._vertices[_loc7_ = geometry.vertexIdCounter++] = _loc6_;
         return _loc6_;
      }
      
      private function createFace(a:Vertex, b:Vertex, c:Vertex, d:Vertex, nx:Number, ny:Number, nz:Number, no:Number, reverse:Boolean, triangulate:Boolean) : void
      {
         var _loc11_:Vertex = null;
         var _loc12_:Face = null;
         if(reverse)
         {
            nx = -nx;
            ny = -ny;
            nz = -nz;
            no = -no;
            _loc11_ = a;
            a = d;
            d = _loc11_;
            _loc11_ = b;
            b = c;
            c = _loc11_;
         }
         if(triangulate)
         {
            _loc12_ = new Face();
            _loc12_.geometry = geometry;
            _loc12_.wrapper = new Wrapper();
            _loc12_.wrapper.vertex = a;
            _loc12_.wrapper.next = new Wrapper();
            _loc12_.wrapper.next.vertex = b;
            _loc12_.wrapper.next.next = new Wrapper();
            _loc12_.wrapper.next.next.vertex = c;
            _loc12_.normalX = nx;
            _loc12_.normalY = ny;
            _loc12_.normalZ = nz;
            _loc12_.offset = no;
            var _loc13_:Number;
            geometry._faces[_loc13_ = geometry.faceIdCounter++] = _loc12_;
            _loc12_ = new Face();
            _loc12_.geometry = geometry;
            _loc12_.wrapper = new Wrapper();
            _loc12_.wrapper.vertex = a;
            _loc12_.wrapper.next = new Wrapper();
            _loc12_.wrapper.next.vertex = c;
            _loc12_.wrapper.next.next = new Wrapper();
            _loc12_.wrapper.next.next.vertex = d;
            _loc12_.normalX = nx;
            _loc12_.normalY = ny;
            _loc12_.normalZ = nz;
            _loc12_.offset = no;
            var _loc14_:Number;
            geometry._faces[_loc14_ = geometry.faceIdCounter++] = _loc12_;
         }
         else
         {
            _loc12_ = new Face();
            _loc12_.geometry = geometry;
            _loc12_.wrapper = new Wrapper();
            _loc12_.wrapper.vertex = a;
            _loc12_.wrapper.next = new Wrapper();
            _loc12_.wrapper.next.vertex = b;
            _loc12_.wrapper.next.next = new Wrapper();
            _loc12_.wrapper.next.next.vertex = c;
            _loc12_.wrapper.next.next.next = new Wrapper();
            _loc12_.wrapper.next.next.next.vertex = d;
            _loc12_.normalX = nx;
            _loc12_.normalY = ny;
            _loc12_.normalZ = nz;
            _loc12_.offset = no;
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

