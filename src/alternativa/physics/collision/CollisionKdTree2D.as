package alternativa.physics.collision
{
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionKdTree2D
   {
      
      private static const §_-IB§:BoundBox = new BoundBox();
      
      private static const §_-Ii§:Vector.<Number> = new Vector.<Number>();
      
      private static const §_-2q§:Vector.<Number> = new Vector.<Number>();
      
      private static const §_-Du§:Vector.<Number> = new Vector.<Number>();
      
      private static const §_-DD§:Vector.<Number> = new Vector.<Number>(6);
      
      private static const §_-8W§:Vector.<Number> = new Vector.<Number>(6);
      
      public var §_-O5§:Number = 0.1;
      
      public var §_-Ge§:int = 1;
      
      public var §_-8V§:CollisionKdTree;
      
      public var §_-MF§:CollisionKdNode;
      
      public var §_-2T§:CollisionKdNode;
      
      private var §_-17§:int;
      
      private var §_-2V§:Number;
      
      private var §_-6I§:Number;
      
      public function CollisionKdTree2D(param1:CollisionKdTree, param2:CollisionKdNode)
      {
         super();
         this.§_-8V§ = param1;
         this.§_-MF§ = param2;
      }
      
      public function §_-5U§() : void
      {
         this.§_-2T§ = new CollisionKdNode();
         this.§_-2T§.§_-96§ = this.§_-MF§.§_-96§.clone();
         this.§_-2T§.indices = new Vector.<int>();
         var _loc1_:int = int(this.§_-MF§.§_-HM§.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.§_-2T§.indices[_loc2_] = this.§_-MF§.§_-HM§[_loc2_];
            _loc2_++;
         }
         this.§_-47§(this.§_-2T§);
         §_-Ii§.length = §_-2q§.length = §_-Du§.length = 0;
      }
      
      private function §_-47§(param1:CollisionKdNode) : void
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
         if(param1.indices.length <= this.§_-Ge§)
         {
            return;
         }
         _loc2_ = param1.indices;
         _loc5_ = param1.§_-96§;
         §_-IB§.minX = _loc5_.minX + this.§_-O5§;
         §_-IB§.minY = _loc5_.minY + this.§_-O5§;
         §_-IB§.minZ = _loc5_.minZ + this.§_-O5§;
         §_-IB§.maxX = _loc5_.maxX - this.§_-O5§;
         §_-IB§.maxY = _loc5_.maxY - this.§_-O5§;
         §_-IB§.maxZ = _loc5_.maxZ - this.§_-O5§;
         var _loc6_:Number = this.§_-O5§ * 2;
         var _loc7_:Vector.<BoundBox> = this.§_-8V§.§_-35§;
         var _loc11_:int = int(_loc2_.length);
         _loc3_ = 0;
         while(_loc3_ < _loc11_)
         {
            _loc16_ = _loc7_[_loc2_[_loc3_]];
            if(this.§_-MF§.§finally§ != 0)
            {
               if(_loc16_.minX > §_-IB§.minX)
               {
                  var _loc19_:Number;
                  §_-Ii§[_loc19_ = _loc8_++] = _loc16_.minX;
               }
               if(_loc16_.maxX < §_-IB§.maxX)
               {
                  §_-Ii§[_loc19_ = _loc8_++] = _loc16_.maxX;
               }
            }
            if(this.§_-MF§.§finally§ != 1)
            {
               if(_loc16_.minY > §_-IB§.minY)
               {
                  §_-2q§[_loc19_ = _loc9_++] = _loc16_.minY;
               }
               if(_loc16_.maxY < §_-IB§.maxY)
               {
                  §_-2q§[_loc19_ = _loc9_++] = _loc16_.maxY;
               }
            }
            if(this.§_-MF§.§finally§ != 2)
            {
               if(_loc16_.minZ > §_-IB§.minZ)
               {
                  §_-Du§[_loc19_ = _loc10_++] = _loc16_.minZ;
               }
               if(_loc16_.maxZ < §_-IB§.maxZ)
               {
                  §_-Du§[_loc19_ = _loc10_++] = _loc16_.maxZ;
               }
            }
            _loc3_++;
         }
         this.§_-17§ = -1;
         this.§_-2V§ = 1e+308;
         §_-DD§[0] = _loc5_.minX;
         §_-DD§[1] = _loc5_.minY;
         §_-DD§[2] = _loc5_.minZ;
         §_-DD§[3] = _loc5_.maxX;
         §_-DD§[4] = _loc5_.maxY;
         §_-DD§[5] = _loc5_.maxZ;
         if(this.§_-MF§.§finally§ != 0)
         {
            this.§_-Ai§(param1,0,_loc8_,§_-Ii§,§_-DD§);
         }
         if(this.§_-MF§.§finally§ != 1)
         {
            this.§_-Ai§(param1,1,_loc9_,§_-2q§,§_-DD§);
         }
         if(this.§_-MF§.§finally§ != 2)
         {
            this.§_-Ai§(param1,2,_loc10_,§_-Du§,§_-DD§);
         }
         if(this.§_-17§ < 0)
         {
            return;
         }
         var _loc12_:Boolean = this.§_-17§ == 0;
         var _loc13_:Boolean = this.§_-17§ == 1;
         param1.§finally§ = this.§_-17§;
         param1.§_-Mo§ = this.§_-6I§;
         param1.§_-Ov§ = new CollisionKdNode();
         param1.§_-Ov§.parent = param1;
         param1.§_-Ov§.§_-96§ = _loc5_.clone();
         param1.§_-8P§ = new CollisionKdNode();
         param1.§_-8P§.parent = param1;
         param1.§_-8P§.§_-96§ = _loc5_.clone();
         if(_loc12_)
         {
            param1.§_-Ov§.§_-96§.maxX = param1.§_-8P§.§_-96§.minX = this.§_-6I§;
         }
         else if(_loc13_)
         {
            param1.§_-Ov§.§_-96§.maxY = param1.§_-8P§.§_-96§.minY = this.§_-6I§;
         }
         else
         {
            param1.§_-Ov§.§_-96§.maxZ = param1.§_-8P§.§_-96§.minZ = this.§_-6I§;
         }
         var _loc14_:Number = this.§_-6I§ - this.§_-O5§;
         var _loc15_:Number = this.§_-6I§ + this.§_-O5§;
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
                  if(param1.§_-Ov§.indices == null)
                  {
                     param1.§_-Ov§.indices = new Vector.<int>();
                  }
                  param1.§_-Ov§.indices.push(_loc2_[_loc3_]);
                  _loc2_[_loc3_] = -1;
               }
            }
            else if(_loc17_ >= _loc14_)
            {
               if(_loc18_ > _loc15_)
               {
                  if(param1.§_-8P§.indices == null)
                  {
                     param1.§_-8P§.indices = new Vector.<int>();
                  }
                  param1.§_-8P§.indices.push(_loc2_[_loc3_]);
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
            param1.indices = null;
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
         var _loc6_:int = (param2 + 1) % 3;
         var _loc7_:int = (param2 + 2) % 3;
         var _loc8_:Number = (param5[_loc6_ + 3] - param5[_loc6_]) * (param5[_loc7_ + 3] - param5[_loc7_]);
         var _loc9_:Vector.<BoundBox> = this.§_-8V§.§_-35§;
         var _loc10_:int = 0;
         while(_loc10_ < param3)
         {
            _loc11_ = param4[_loc10_];
            if(!isNaN(_loc11_))
            {
               _loc12_ = _loc11_ - this.§_-O5§;
               _loc13_ = _loc11_ + this.§_-O5§;
               _loc14_ = _loc8_ * (_loc11_ - param5[param2]);
               _loc15_ = _loc8_ * (param5[int(param2 + 3)] - _loc11_);
               _loc16_ = 0;
               _loc17_ = 0;
               _loc18_ = false;
               _loc19_ = int(param1.indices.length);
               _loc20_ = 0;
               while(_loc20_ < _loc19_)
               {
                  _loc22_ = _loc9_[param1.indices[_loc20_]];
                  §_-8W§[0] = _loc22_.minX;
                  §_-8W§[1] = _loc22_.minY;
                  §_-8W§[2] = _loc22_.minZ;
                  §_-8W§[3] = _loc22_.maxX;
                  §_-8W§[4] = _loc22_.maxY;
                  §_-8W§[5] = _loc22_.maxZ;
                  if(§_-8W§[param2 + 3] <= _loc13_)
                  {
                     if(§_-8W§[param2] < _loc12_)
                     {
                        _loc16_++;
                     }
                  }
                  else
                  {
                     if(§_-8W§[param2] < _loc12_)
                     {
                        _loc18_ = true;
                        break;
                     }
                     _loc17_++;
                  }
                  _loc20_++;
               }
               _loc21_ = _loc14_ * _loc16_ + _loc15_ * _loc17_;
               if(!_loc18_ && _loc21_ < this.§_-2V§)
               {
                  this.§_-17§ = param2;
                  this.§_-2V§ = _loc21_;
                  this.§_-6I§ = _loc11_;
               }
               _loc20_ = _loc10_ + 1;
               while(_loc20_ < param3)
               {
                  if(param4[_loc20_] >= _loc11_ - this.§_-O5§ && param4[_loc20_] <= _loc11_ + this.§_-O5§)
                  {
                     param4[_loc20_] = NaN;
                  }
                  _loc20_++;
               }
            }
            _loc10_++;
         }
      }
   }
}

