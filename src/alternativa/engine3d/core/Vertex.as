package alternativa.engine3d.core
{
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Vector3D;
   
   use namespace alternativa3d;
   
   public class Vertex
   {
      
      alternativa3d static var §_-Cr§:Vertex;
      
      alternativa3d var geometry:Geometry;
      
      public var §_-Di§:Number = 0;
      
      public var §_-75§:Vector3D;
      
      alternativa3d var index:int;
      
      public var §_-5F§:Vector.<Number>;
      
      public var §_-Br§:Number = 0;
      
      alternativa3d var offset:Number;
      
      public var §_-4c§:Vector3D;
      
      alternativa3d var value:Vertex;
      
      alternativa3d var next:Vertex;
      
      public var §_-4§:Number = 0;
      
      public var §_-JQ§:Number = 0;
      
      public var §with§:Number = 0;
      
      public var §_-H0§:Vector.<Number>;
      
      public var §_-1u§:Vector.<uint>;
      
      public function Vertex()
      {
         super();
      }
      
      alternativa3d static function §_-OF§(param1:int) : Vertex
      {
         var _loc3_:Vertex = null;
         var _loc2_:Vertex = alternativa3d::§_-Cr§;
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
            §_-Cr§ = _loc3_.next;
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
         return this.§with§;
      }
      
      public function set z(param1:Number) : void
      {
         this.§_-Di§ = param1;
         this.geometry.reset();
      }
      
      public function set v(param1:Number) : void
      {
         this.§_-4§ = param1;
         this.geometry.reset();
      }
      
      public function set §_-DZ§(param1:Vector.<Number>) : void
      {
         this.§_-5F§ = param1;
         this.geometry.reset();
      }
      
      public function get z() : Number
      {
         return this.§_-Di§;
      }
      
      public function set §_-0i§(param1:Vector.<uint>) : void
      {
         this.§_-1u§ = param1;
         this.geometry.reset();
      }
      
      public function get §_-0i§() : Vector.<uint>
      {
         return this.§_-1u§;
      }
      
      public function set §_-5u§(param1:Vector.<Number>) : void
      {
         this.§_-H0§ = param1;
         this.geometry.reset();
      }
      
      public function set y(param1:Number) : void
      {
         this.§with§ = param1;
         this.geometry.reset();
      }
      
      public function get §_-5u§() : Vector.<Number>
      {
         return this.§_-H0§;
      }
      
      public function get §_-DZ§() : Vector.<Number>
      {
         return this.§_-5F§;
      }
      
      alternativa3d function clone() : Vertex
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Vertex = new Vertex();
         _loc1_.§_-JQ§ = this.§_-JQ§;
         _loc1_.§with§ = this.§with§;
         _loc1_.§_-Di§ = this.§_-Di§;
         _loc1_.§_-Br§ = this.§_-Br§;
         _loc1_.§_-4§ = this.§_-4§;
         if(this.§_-H0§ != null)
         {
            _loc3_ = int(this.§_-H0§.length);
            _loc1_.§_-H0§ = new Vector.<Number>(_loc3_);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _loc1_.§_-H0§[_loc2_] = this.§_-H0§[_loc2_];
               _loc2_++;
            }
         }
         if(this.§_-1u§ != null)
         {
            _loc3_ = int(this.§_-1u§.length);
            _loc1_.§_-1u§ = new Vector.<uint>(_loc3_);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _loc1_.§_-1u§[_loc2_] = this.§_-1u§[_loc2_];
               _loc2_++;
            }
         }
         if(this.§_-5F§ != null)
         {
            _loc3_ = int(this.§_-5F§.length);
            _loc1_.§_-5F§ = new Vector.<Number>(_loc3_);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _loc1_.§_-5F§[_loc2_] = this.§_-5F§[_loc2_];
               _loc2_++;
            }
         }
         return _loc1_;
      }
      
      alternativa3d function §_-9-§() : Vertex
      {
         var _loc1_:Vertex = null;
         if(alternativa3d::§_-Cr§ != null)
         {
            _loc1_ = alternativa3d::§_-Cr§;
            §_-Cr§ = _loc1_.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new Vertex();
      }
      
      public function get v() : Number
      {
         return this.§_-4§;
      }
      
      public function set §_-71§(param1:Number) : void
      {
         this.§_-Br§ = param1;
         this.geometry.reset();
      }
      
      public function set x(param1:Number) : void
      {
         this.§_-JQ§ = param1;
         this.geometry.reset();
      }
      
      public function get x() : Number
      {
         return this.§_-JQ§;
      }
      
      public function get §_-71§() : Number
      {
         return this.§_-Br§;
      }
   }
}

