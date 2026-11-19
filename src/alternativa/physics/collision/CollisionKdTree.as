package alternativa.physics.collision
{
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionKdTree
   {
      
      private static const §_-IB§:BoundBox = new BoundBox();
      
      private static const §_-Ii§:Vector.<Number> = new Vector.<Number>();
      
      private static const §_-2q§:Vector.<Number> = new Vector.<Number>();
      
      private static const §_-Du§:Vector.<Number> = new Vector.<Number>();
      
      private static const §_-DD§:Vector.<Number> = new Vector.<Number>(6);
      
      private static const §_-8W§:Vector.<Number> = new Vector.<Number>(6);
      
      public var §_-O5§:Number = 0.1;
      
      public var §_-Ge§:int = 1;
      
      public var §_-2T§:CollisionKdNode;
      
      public var §_-Gx§:Vector.<CollisionPrimitive>;
      
      public var §_-G9§:int;
      
      public var §_-35§:Vector.<BoundBox> = new Vector.<BoundBox>();
      
      private var §_-17§:int;
      
      private var §_-6I§:Number;
      
      private var §_-2V§:Number;
      
      public function CollisionKdTree()
      {
         super();
      }
      
      public function §_-5U§(param1:Vector.<CollisionPrimitive>, param2:BoundBox = null) : void
      {
         var _loc5_:CollisionPrimitive = null;
         var _loc6_:BoundBox = null;
         this.§_-Gx§ = param1.concat();
         this.§_-G9§ = this.§_-Gx§.length;
         this.§_-2T§ = new CollisionKdNode();
         this.§_-2T§.indices = new Vector.<int>();
         var _loc3_:BoundBox = this.§_-2T§.§_-96§ = param2 != null ? param2 : new BoundBox();
         var _loc4_:int = 0;
         while(_loc4_ < this.§_-G9§)
         {
            _loc5_ = this.§_-Gx§[_loc4_];
            _loc6_ = this.§_-35§[_loc4_] = _loc5_.calculateAABB();
            _loc3_.§_-BG§(_loc6_);
            this.§_-2T§.indices[_loc4_] = _loc4_;
            _loc4_++;
         }
         this.§_-35§.length = this.§_-G9§;
         this.§_-47§(this.§_-2T§);
         §_-Ii§.length = §_-2q§.length = §_-Du§.length = 0;
      }
      
      private function §_-47§(param1:CollisionKdNode) : void
      {
         var _loc4_:BoundBox = null;
         var _loc6_:int = 0;
         var _loc7_:* = 0;
         var _loc15_:BoundBox = null;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc2_:Vector.<int> = param1.indices;
         var _loc3_:int = int(_loc2_.length);
         if(_loc3_ <= this.§_-Ge§)
         {
            return;
         }
         _loc4_ = param1.§_-96§;
         §_-IB§.minX = _loc4_.minX + this.§_-O5§;
         §_-IB§.minY = _loc4_.minY + this.§_-O5§;
         §_-IB§.minZ = _loc4_.minZ + this.§_-O5§;
         §_-IB§.maxX = _loc4_.maxX - this.§_-O5§;
         §_-IB§.maxY = _loc4_.maxY - this.§_-O5§;
         §_-IB§.maxZ = _loc4_.maxZ - this.§_-O5§;
         var _loc5_:Number = this.§_-O5§ * 2;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc10_:* = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc15_ = this.§_-35§[_loc2_[_loc6_]];
            if(_loc15_.maxX - _loc15_.minX <= _loc5_)
            {
               if(_loc15_.minX <= §_-IB§.minX)
               {
                  var _loc18_:Number;
                  §_-Ii§[_loc18_ = _loc8_++] = _loc4_.minX;
               }
               else if(_loc15_.maxX >= §_-IB§.maxX)
               {
                  §_-Ii§[_loc18_ = _loc8_++] = _loc4_.maxX;
               }
               else
               {
                  §_-Ii§[_loc18_ = _loc8_++] = (_loc15_.minX + _loc15_.maxX) * 0.5;
               }
            }
            else
            {
               if(_loc15_.minX > §_-IB§.minX)
               {
                  §_-Ii§[_loc18_ = _loc8_++] = _loc15_.minX;
               }
               if(_loc15_.maxX < §_-IB§.maxX)
               {
                  §_-Ii§[_loc18_ = _loc8_++] = _loc15_.maxX;
               }
            }
            if(_loc15_.maxY - _loc15_.minY <= _loc5_)
            {
               if(_loc15_.minY <= §_-IB§.minY)
               {
                  §_-2q§[_loc18_ = _loc9_++] = _loc4_.minY;
               }
               else if(_loc15_.maxY >= §_-IB§.maxY)
               {
                  §_-2q§[_loc18_ = _loc9_++] = _loc4_.maxY;
               }
               else
               {
                  §_-2q§[_loc18_ = _loc9_++] = (_loc15_.minY + _loc15_.maxY) * 0.5;
               }
            }
            else
            {
               if(_loc15_.minY > §_-IB§.minY)
               {
                  §_-2q§[_loc18_ = _loc9_++] = _loc15_.minY;
               }
               if(_loc15_.maxY < §_-IB§.maxY)
               {
                  §_-2q§[_loc18_ = _loc9_++] = _loc15_.maxY;
               }
            }
            if(_loc15_.maxZ - _loc15_.minZ <= _loc5_)
            {
               if(_loc15_.minZ <= §_-IB§.minZ)
               {
                  §_-Du§[_loc18_ = _loc10_++] = _loc4_.minZ;
               }
               else if(_loc15_.maxZ >= §_-IB§.maxZ)
               {
                  §_-Du§[_loc18_ = _loc10_++] = _loc4_.maxZ;
               }
               else
               {
                  §_-Du§[_loc18_ = _loc10_++] = (_loc15_.minZ + _loc15_.maxZ) * 0.5;
               }
            }
            else
            {
               if(_loc15_.minZ > §_-IB§.minZ)
               {
                  §_-Du§[_loc18_ = _loc10_++] = _loc15_.minZ;
               }
               if(_loc15_.maxZ < §_-IB§.maxZ)
               {
                  §_-Du§[_loc18_ = _loc10_++] = _loc15_.maxZ;
               }
            }
            _loc6_++;
         }
         this.§_-17§ = -1;
         this.§_-2V§ = 1e+308;
         §_-DD§[0] = _loc4_.minX;
         §_-DD§[1] = _loc4_.minY;
         §_-DD§[2] = _loc4_.minZ;
         §_-DD§[3] = _loc4_.maxX;
         §_-DD§[4] = _loc4_.maxY;
         §_-DD§[5] = _loc4_.maxZ;
         this.§_-Ai§(param1,0,_loc8_,§_-Ii§,§_-DD§);
         this.§_-Ai§(param1,1,_loc9_,§_-2q§,§_-DD§);
         this.§_-Ai§(param1,2,_loc10_,§_-Du§,§_-DD§);
         if(this.§_-17§ < 0)
         {
            return;
         }
         var _loc11_:Boolean = this.§_-17§ == 0;
         var _loc12_:Boolean = this.§_-17§ == 1;
         param1.§finally§ = this.§_-17§;
         param1.§_-Mo§ = this.§_-6I§;
         param1.§_-Ov§ = new CollisionKdNode();
         param1.§_-Ov§.parent = param1;
         param1.§_-Ov§.§_-96§ = _loc4_.clone();
         param1.§_-8P§ = new CollisionKdNode();
         param1.§_-8P§.parent = param1;
         param1.§_-8P§.§_-96§ = _loc4_.clone();
         if(_loc11_)
         {
            param1.§_-Ov§.§_-96§.maxX = param1.§_-8P§.§_-96§.minX = this.§_-6I§;
         }
         else if(_loc12_)
         {
            param1.§_-Ov§.§_-96§.maxY = param1.§_-8P§.§_-96§.minY = this.§_-6I§;
         }
         else
         {
            param1.§_-Ov§.§_-96§.maxZ = param1.§_-8P§.§_-96§.minZ = this.§_-6I§;
         }
         var _loc13_:Number = this.§_-6I§ - this.§_-O5§;
         var _loc14_:Number = this.§_-6I§ + this.§_-O5§;
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc15_ = this.§_-35§[_loc2_[_loc6_]];
            _loc16_ = _loc11_ ? _loc15_.minX : (_loc12_ ? _loc15_.minY : _loc15_.minZ);
            _loc17_ = _loc11_ ? _loc15_.maxX : (_loc12_ ? _loc15_.maxY : _loc15_.maxZ);
            if(_loc17_ <= _loc14_)
            {
               if(_loc16_ < _loc13_)
               {
                  if(param1.§_-Ov§.indices == null)
                  {
                     param1.§_-Ov§.indices = new Vector.<int>();
                  }
                  param1.§_-Ov§.indices.push(_loc2_[_loc6_]);
                  _loc2_[_loc6_] = -1;
               }
               else
               {
                  if(param1.§_-HM§ == null)
                  {
                     param1.§_-HM§ = new Vector.<int>();
                  }
                  param1.§_-HM§.push(_loc2_[_loc6_]);
                  _loc2_[_loc6_] = -1;
               }
            }
            else if(_loc16_ >= _loc13_)
            {
               if(param1.§_-8P§.indices == null)
               {
                  param1.§_-8P§.indices = new Vector.<int>();
               }
               param1.§_-8P§.indices.push(_loc2_[_loc6_]);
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
            param1.indices = null;
         }
         if(param1.§_-HM§ != null)
         {
            param1.§_-Ah§ = new CollisionKdTree2D(this,param1);
            param1.§_-Ah§.§_-5U§();
         }
         if(param1.§_-Ov§.indices != null)
         {
            this.§_-47§(param1.§_-Ov§);
         }
         if(param1.§_-8P§.indices != null)
         {
            this.§_-47§(param1.§_-8P§);
         }
      }
      
      private function §_-Ai§(param1:CollisionKdNode, param2:int, param3:int, param4:Vector.<Number>, param5:Vector.<Number>) : void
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
         var _loc6_:int = (param2 + 1) % 3;
         var _loc7_:int = (param2 + 2) % 3;
         var _loc8_:Number = (param5[_loc6_ + 3] - param5[_loc6_]) * (param5[_loc7_ + 3] - param5[_loc7_]);
         var _loc9_:int = 0;
         while(_loc9_ < param3)
         {
            _loc10_ = param4[_loc9_];
            if(!isNaN(_loc10_))
            {
               _loc11_ = _loc10_ - this.§_-O5§;
               _loc12_ = _loc10_ + this.§_-O5§;
               _loc13_ = _loc8_ * (_loc10_ - param5[param2]);
               _loc14_ = _loc8_ * (param5[int(param2 + 3)] - _loc10_);
               _loc15_ = 0;
               _loc16_ = 0;
               _loc17_ = false;
               _loc18_ = int(param1.indices.length);
               _loc19_ = 0;
               while(_loc19_ < _loc18_)
               {
                  _loc21_ = this.§_-35§[param1.indices[_loc19_]];
                  §_-8W§[0] = _loc21_.minX;
                  §_-8W§[1] = _loc21_.minY;
                  §_-8W§[2] = _loc21_.minZ;
                  §_-8W§[3] = _loc21_.maxX;
                  §_-8W§[4] = _loc21_.maxY;
                  §_-8W§[5] = _loc21_.maxZ;
                  if(§_-8W§[param2 + 3] <= _loc12_)
                  {
                     if(§_-8W§[param2] < _loc11_)
                     {
                        _loc15_++;
                     }
                  }
                  else
                  {
                     if(§_-8W§[param2] < _loc11_)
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
                  if(_loc20_ < this.§_-2V§)
                  {
                     this.§_-17§ = param2;
                     this.§_-2V§ = _loc20_;
                     this.§_-6I§ = _loc10_;
                  }
               }
               _loc19_ = _loc9_ + 1;
               while(_loc19_ < param3)
               {
                  if(param4[_loc19_] >= _loc10_ - this.§_-O5§ && param4[_loc19_] <= _loc10_ + this.§_-O5§)
                  {
                     param4[_loc19_] = NaN;
                  }
                  _loc19_++;
               }
            }
            _loc9_++;
         }
      }
      
      public function §_-MZ§() : void
      {
         this.§_-Ep§("",this.§_-2T§);
      }
      
      private function §_-Ep§(param1:String, param2:CollisionKdNode) : void
      {
         if(param2 == null)
         {
            return;
         }
         trace(param1,param2.§finally§ == -1 ? "end" : (param2.§finally§ == 0 ? "X" : (param2.§finally§ == 1 ? "Y" : "Z")),"splitCoord=" + this.§_-6I§,"bound",param2.§_-96§,"objs:",param2.indices);
         this.§_-Ep§(param1 + "-",param2.§_-Ov§);
         this.§_-Ep§(param1 + "+",param2.§_-8P§);
      }
   }
}

