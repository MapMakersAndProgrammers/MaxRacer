package alternativa.engine3d.core
{
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Vector3D;
   
   use namespace alternativa3d;
   
   public class Vertex
   {
      
      alternativa3d static var collector:Vertex;
      
      alternativa3d var geometry:Geometry;
      
      public var _z:Number = 0;
      
      public var tangent:Vector3D;
      
      alternativa3d var index:int;
      
      public var _jointsWeights:Vector.<Number>;
      
      public var _u:Number = 0;
      
      alternativa3d var offset:Number;
      
      public var normal:Vector3D;
      
      alternativa3d var value:Vertex;
      
      alternativa3d var next:Vertex;
      
      public var _v:Number = 0;
      
      public var _x:Number = 0;
      
      public var _y:Number = 0;
      
      public var _attributes:Vector.<Number>;
      
      public var _jointsIndices:Vector.<uint>;
      
      public function Vertex()
      {
         super();
      }
      
      alternativa3d static function createList(param1:int) : Vertex
      {
         var _loc3_:Vertex = null;
         var _loc2_:Vertex = alternativa3d::collector;
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_;
            while(param1 > 1)
            {
               if(_loc3_.next == null)
               {
                  while(param1 > 1)
                  {
                     _loc3_.next = new Vertex();
                     _loc3_ = _loc3_.next;
                     param1--;
                  }
                  break;
               }
               _loc3_ = _loc3_.next;
               param1--;
            }
            collector = _loc3_.next;
            _loc3_.next = null;
         }
         else
         {
            _loc2_ = new Vertex();
            _loc3_ = _loc2_;
            while(param1 > 1)
            {
               _loc3_.next = new Vertex();
               _loc3_ = _loc3_.next;
               param1--;
            }
         }
         return _loc2_;
      }
      
      public function get y() : Number
      {
         return this._y;
      }
      
      public function set z(param1:Number) : void
      {
         this._z = param1;
         this.geometry.reset();
      }
      
      public function set v(param1:Number) : void
      {
         this._v = param1;
         this.geometry.reset();
      }
      
      public function set jointsWeights(param1:Vector.<Number>) : void
      {
         this._jointsWeights = param1;
         this.geometry.reset();
      }
      
      public function get z() : Number
      {
         return this._z;
      }
      
      public function set jointsIndices(param1:Vector.<uint>) : void
      {
         this._jointsIndices = param1;
         this.geometry.reset();
      }
      
      public function get jointsIndices() : Vector.<uint>
      {
         return this._jointsIndices;
      }
      
      public function set attributes(param1:Vector.<Number>) : void
      {
         this._attributes = param1;
         this.geometry.reset();
      }
      
      public function set y(param1:Number) : void
      {
         this._y = param1;
         this.geometry.reset();
      }
      
      public function get attributes() : Vector.<Number>
      {
         return this._attributes;
      }
      
      public function get jointsWeights() : Vector.<Number>
      {
         return this._jointsWeights;
      }
      
      alternativa3d function clone() : Vertex
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Vertex = new Vertex();
         _loc1_._x = this._x;
         _loc1_._y = this._y;
         _loc1_._z = this._z;
         _loc1_._u = this._u;
         _loc1_._v = this._v;
         if(this._attributes != null)
         {
            _loc3_ = int(this._attributes.length);
            _loc1_._attributes = new Vector.<Number>(_loc3_);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _loc1_._attributes[_loc2_] = this._attributes[_loc2_];
               _loc2_++;
            }
         }
         if(this._jointsIndices != null)
         {
            _loc3_ = int(this._jointsIndices.length);
            _loc1_._jointsIndices = new Vector.<uint>(_loc3_);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _loc1_._jointsIndices[_loc2_] = this._jointsIndices[_loc2_];
               _loc2_++;
            }
         }
         if(this._jointsWeights != null)
         {
            _loc3_ = int(this._jointsWeights.length);
            _loc1_._jointsWeights = new Vector.<Number>(_loc3_);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _loc1_._jointsWeights[_loc2_] = this._jointsWeights[_loc2_];
               _loc2_++;
            }
         }
         return _loc1_;
      }
      
      alternativa3d function create() : Vertex
      {
         var _loc1_:Vertex = null;
         if(alternativa3d::collector != null)
         {
            _loc1_ = alternativa3d::collector;
            collector = _loc1_.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new Vertex();
      }
      
      public function get v() : Number
      {
         return this._v;
      }
      
      public function set u(param1:Number) : void
      {
         this._u = param1;
         this.geometry.reset();
      }
      
      public function set x(param1:Number) : void
      {
         this._x = param1;
         this.geometry.reset();
      }
      
      public function get x() : Number
      {
         return this._x;
      }
      
      public function get u() : Number
      {
         return this._u;
      }
   }
}

