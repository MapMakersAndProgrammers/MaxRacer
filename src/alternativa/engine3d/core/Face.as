package alternativa.engine3d.core
{
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Point;
   import flash.geom.Vector3D;
   
   use namespace alternativa3d;
   
   public class Face
   {
      
      alternativa3d static var §_-Cr§:Face;
      
      alternativa3d var offset:Number;
      
      alternativa3d var §_-NT§:Wrapper;
      
      alternativa3d var §_-Kv§:Number;
      
      alternativa3d var geometry:Geometry;
      
      alternativa3d var next:Face;
      
      alternativa3d var §_-Gn§:Number;
      
      alternativa3d var §_-Go§:Number;
      
      public function Face()
      {
         super();
      }
      
      alternativa3d static function §_-9-§() : Face
      {
         var _loc1_:Face = null;
         if(alternativa3d::§_-Cr§ != null)
         {
            _loc1_ = alternativa3d::§_-Cr§;
            §_-Cr§ = _loc1_.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new Face();
      }
      
      alternativa3d function §_-9-§() : Face
      {
         var _loc1_:Face = null;
         if(alternativa3d::§_-Cr§ != null)
         {
            _loc1_ = alternativa3d::§_-Cr§;
            §_-Cr§ = _loc1_.next;
            _loc1_.next = null;
            return _loc1_;
         }
         return new Face();
      }
      
      public function get §_-4c§() : Vector3D
      {
         var _loc1_:Wrapper = this.§_-NT§;
         var _loc2_:Vertex = _loc1_.§_-CC§;
         _loc1_ = _loc1_.next;
         var _loc3_:Vertex = _loc1_.§_-CC§;
         _loc1_ = _loc1_.next;
         var _loc4_:Vertex = _loc1_.§_-CC§;
         var _loc5_:Number = _loc3_.§_-JQ§ - _loc2_.§_-JQ§;
         var _loc6_:Number = _loc3_.§with§ - _loc2_.§with§;
         var _loc7_:Number = _loc3_.§_-Di§ - _loc2_.§_-Di§;
         var _loc8_:Number = _loc4_.§_-JQ§ - _loc2_.§_-JQ§;
         var _loc9_:Number = _loc4_.§with§ - _loc2_.§with§;
         var _loc10_:Number = _loc4_.§_-Di§ - _loc2_.§_-Di§;
         var _loc11_:Number = _loc10_ * _loc6_ - _loc9_ * _loc7_;
         var _loc12_:Number = _loc8_ * _loc7_ - _loc10_ * _loc5_;
         var _loc13_:Number = _loc9_ * _loc5_ - _loc8_ * _loc6_;
         var _loc14_:Number = _loc11_ * _loc11_ + _loc12_ * _loc12_ + _loc13_ * _loc13_;
         if(_loc14_ > 0.001)
         {
            _loc14_ = 1 / Math.sqrt(_loc14_);
            _loc11_ *= _loc14_;
            _loc12_ *= _loc14_;
            _loc13_ *= _loc14_;
         }
         this.§_-Kv§ = _loc11_;
         this.§_-Gn§ = _loc12_;
         this.§_-Go§ = _loc13_;
         return new Vector3D(_loc11_,_loc12_,_loc13_,_loc2_.§_-JQ§ * _loc11_ + _loc2_.§with§ * _loc12_ + _loc2_.§_-Di§ * _loc13_);
      }
      
      public function get vertices() : Vector.<Vertex>
      {
         var _loc1_:Vector.<Vertex> = new Vector.<Vertex>();
         var _loc2_:int = 0;
         var _loc3_:Wrapper = this.§_-NT§;
         while(_loc3_ != null)
         {
            _loc1_[_loc2_] = _loc3_.§_-CC§;
            _loc2_++;
            _loc3_ = _loc3_.next;
         }
         return _loc1_;
      }
      
      alternativa3d function §_-5Z§() : void
      {
         var _loc1_:Wrapper = null;
         var _loc2_:Vertex = null;
         var _loc3_:Vertex = null;
         var _loc4_:Vertex = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Wrapper = null;
         var _loc17_:Wrapper = null;
         var _loc18_:Wrapper = null;
         var _loc19_:Wrapper = null;
         var _loc20_:Wrapper = null;
         if(this.§_-NT§.next.next.next != null)
         {
            _loc15_ = -1e+22;
            _loc1_ = this.§_-NT§;
            while(_loc1_ != null)
            {
               _loc19_ = _loc1_.next != null ? _loc1_.next : this.§_-NT§;
               _loc20_ = _loc19_.next != null ? _loc19_.next : this.§_-NT§;
               _loc2_ = _loc1_.§_-CC§;
               _loc3_ = _loc19_.§_-CC§;
               _loc4_ = _loc20_.§_-CC§;
               _loc5_ = _loc3_.§_-JQ§ - _loc2_.§_-JQ§;
               _loc6_ = _loc3_.§with§ - _loc2_.§with§;
               _loc7_ = _loc3_.§_-Di§ - _loc2_.§_-Di§;
               _loc8_ = _loc4_.§_-JQ§ - _loc2_.§_-JQ§;
               _loc9_ = _loc4_.§with§ - _loc2_.§with§;
               _loc10_ = _loc4_.§_-Di§ - _loc2_.§_-Di§;
               _loc11_ = _loc10_ * _loc6_ - _loc9_ * _loc7_;
               _loc12_ = _loc8_ * _loc7_ - _loc10_ * _loc5_;
               _loc13_ = _loc9_ * _loc5_ - _loc8_ * _loc6_;
               _loc14_ = _loc11_ * _loc11_ + _loc12_ * _loc12_ + _loc13_ * _loc13_;
               if(_loc14_ > _loc15_)
               {
                  _loc15_ = _loc14_;
                  _loc16_ = _loc1_;
               }
               _loc1_ = _loc1_.next;
            }
            if(_loc16_ != this.§_-NT§)
            {
               _loc17_ = this.§_-NT§.next.next.next;
               while(_loc17_.next != null)
               {
                  _loc17_ = _loc17_.next;
               }
               _loc18_ = this.§_-NT§;
               while(_loc18_.next != _loc16_ && _loc18_.next != null)
               {
                  _loc18_ = _loc18_.next;
               }
               _loc17_.next = this.§_-NT§;
               _loc18_.next = null;
               this.§_-NT§ = _loc16_;
            }
         }
         _loc1_ = this.§_-NT§;
         _loc2_ = _loc1_.§_-CC§;
         _loc1_ = _loc1_.next;
         _loc3_ = _loc1_.§_-CC§;
         _loc1_ = _loc1_.next;
         _loc4_ = _loc1_.§_-CC§;
         _loc5_ = _loc3_.§_-JQ§ - _loc2_.§_-JQ§;
         _loc6_ = _loc3_.§with§ - _loc2_.§with§;
         _loc7_ = _loc3_.§_-Di§ - _loc2_.§_-Di§;
         _loc8_ = _loc4_.§_-JQ§ - _loc2_.§_-JQ§;
         _loc9_ = _loc4_.§with§ - _loc2_.§with§;
         _loc10_ = _loc4_.§_-Di§ - _loc2_.§_-Di§;
         _loc11_ = _loc10_ * _loc6_ - _loc9_ * _loc7_;
         _loc12_ = _loc8_ * _loc7_ - _loc10_ * _loc5_;
         _loc13_ = _loc9_ * _loc5_ - _loc8_ * _loc6_;
         _loc14_ = _loc11_ * _loc11_ + _loc12_ * _loc12_ + _loc13_ * _loc13_;
         if(_loc14_ > 0)
         {
            _loc14_ = 1 / Math.sqrt(_loc14_);
            _loc11_ *= _loc14_;
            _loc12_ *= _loc14_;
            _loc13_ *= _loc14_;
            this.§_-Kv§ = _loc11_;
            this.§_-Gn§ = _loc12_;
            this.§_-Go§ = _loc13_;
         }
         this.offset = _loc2_.§_-JQ§ * _loc11_ + _loc2_.§with§ * _loc12_ + _loc2_.§_-Di§ * _loc13_;
      }
      
      public function §_-1x§(param1:Vector3D) : Point
      {
         var _loc32_:Vector3D = null;
         if(this.§_-Kv§ != this.§_-Kv§)
         {
            _loc32_ = this.§_-4c§;
            this.§_-Kv§ = _loc32_.x;
            this.§_-Gn§ = _loc32_.y;
            this.§_-Go§ = _loc32_.z;
         }
         var _loc2_:Vertex = this.§_-NT§.§_-CC§;
         var _loc3_:Vertex = this.§_-NT§.next.§_-CC§;
         var _loc4_:Vertex = this.§_-NT§.next.next.§_-CC§;
         var _loc5_:Number = _loc3_.x - _loc2_.x;
         var _loc6_:Number = _loc3_.y - _loc2_.y;
         var _loc7_:Number = _loc3_.z - _loc2_.z;
         var _loc8_:Number = _loc3_.§_-71§ - _loc2_.§_-71§;
         var _loc9_:Number = _loc3_.v - _loc2_.v;
         var _loc10_:Number = _loc4_.x - _loc2_.x;
         var _loc11_:Number = _loc4_.y - _loc2_.y;
         var _loc12_:Number = _loc4_.z - _loc2_.z;
         var _loc13_:Number = _loc4_.§_-71§ - _loc2_.§_-71§;
         var _loc14_:Number = _loc4_.v - _loc2_.v;
         var _loc15_:Number = -this.§_-Kv§ * _loc11_ * _loc7_ + _loc10_ * this.§_-Gn§ * _loc7_ + this.§_-Kv§ * _loc6_ * _loc12_ - _loc5_ * this.§_-Gn§ * _loc12_ - _loc10_ * _loc6_ * this.§_-Go§ + _loc5_ * _loc11_ * this.§_-Go§;
         var _loc16_:Number = (-this.§_-Gn§ * _loc12_ + _loc11_ * this.§_-Go§) / _loc15_;
         var _loc17_:Number = (this.§_-Kv§ * _loc12_ - _loc10_ * this.§_-Go§) / _loc15_;
         var _loc18_:Number = (-this.§_-Kv§ * _loc11_ + _loc10_ * this.§_-Gn§) / _loc15_;
         var _loc19_:Number = (_loc2_.x * this.§_-Gn§ * _loc12_ - this.§_-Kv§ * _loc2_.y * _loc12_ - _loc2_.x * _loc11_ * this.§_-Go§ + _loc10_ * _loc2_.y * this.§_-Go§ + this.§_-Kv§ * _loc11_ * _loc2_.z - _loc10_ * this.§_-Gn§ * _loc2_.z) / _loc15_;
         var _loc20_:Number = (this.§_-Gn§ * _loc7_ - _loc6_ * this.§_-Go§) / _loc15_;
         var _loc21_:Number = (-this.§_-Kv§ * _loc7_ + _loc5_ * this.§_-Go§) / _loc15_;
         var _loc22_:Number = (this.§_-Kv§ * _loc6_ - _loc5_ * this.§_-Gn§) / _loc15_;
         var _loc23_:Number = (this.§_-Kv§ * _loc2_.y * _loc7_ - _loc2_.x * this.§_-Gn§ * _loc7_ + _loc2_.x * _loc6_ * this.§_-Go§ - _loc5_ * _loc2_.y * this.§_-Go§ - this.§_-Kv§ * _loc6_ * _loc2_.z + _loc5_ * this.§_-Gn§ * _loc2_.z) / _loc15_;
         var _loc24_:Number = _loc8_ * _loc16_ + _loc13_ * _loc20_;
         var _loc25_:Number = _loc8_ * _loc17_ + _loc13_ * _loc21_;
         var _loc26_:Number = _loc8_ * _loc18_ + _loc13_ * _loc22_;
         var _loc27_:Number = _loc8_ * _loc19_ + _loc13_ * _loc23_ + _loc2_.§_-71§;
         var _loc28_:Number = _loc9_ * _loc16_ + _loc14_ * _loc20_;
         var _loc29_:Number = _loc9_ * _loc17_ + _loc14_ * _loc21_;
         var _loc30_:Number = _loc9_ * _loc18_ + _loc14_ * _loc22_;
         var _loc31_:Number = _loc9_ * _loc19_ + _loc14_ * _loc23_ + _loc2_.v;
         return new Point(_loc24_ * param1.x + _loc25_ * param1.y + _loc26_ * param1.z + _loc27_,_loc28_ * param1.x + _loc29_ * param1.y + _loc30_ * param1.z + _loc31_);
      }
   }
}

