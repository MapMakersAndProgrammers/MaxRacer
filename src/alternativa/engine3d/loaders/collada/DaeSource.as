package alternativa.engine3d.loaders.collada
{
   use namespace collada;
   
   public class DaeSource extends DaeElement
   {
      
      public var §_-G2§:Vector.<int>;
      
      private const §_-6t§:String = "Name_array";
      
      private const §_-E§:String = "int_array";
      
      public var numbers:Vector.<Number>;
      
      public var §_-7g§:Vector.<String>;
      
      private const §_-79§:String = "float_array";
      
      public var stride:int;
      
      public function DaeSource(param1:XML, param2:DaeDocument)
      {
         super(param1,param2);
         this.§_-Hx§();
      }
      
      private function §_-A5§(param1:int, param2:int, param3:int, param4:Array, param5:String) : int
      {
         var _loc10_:XML = null;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc6_:XMLList = this.accessor.param;
         var _loc7_:int = Math.max(this.§_-56§(_loc6_),param3);
         switch(param5)
         {
            case this.§_-79§:
               this.numbers = new Vector.<Number>(int(_loc7_ * param2));
               break;
            case this.§_-E§:
               this.§_-G2§ = new Vector.<int>(int(_loc7_ * param2));
               break;
            case this.§_-6t§:
               this.§_-7g§ = new Vector.<String>(int(_loc7_ * param2));
         }
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         while(_loc9_ < _loc7_)
         {
            _loc10_ = _loc6_[_loc9_];
            if(_loc10_ == null || _loc10_.hasOwnProperty("@name"))
            {
               switch(param5)
               {
                  case this.§_-79§:
                     _loc11_ = 0;
                     while(_loc11_ < param2)
                     {
                        _loc12_ = param4[int(param1 + param3 * _loc11_ + _loc9_)];
                        if(_loc12_.indexOf(",") != -1)
                        {
                           _loc12_ = _loc12_.replace(/,/,".");
                        }
                        this.numbers[int(_loc7_ * _loc11_ + _loc8_)] = parseFloat(_loc12_);
                        _loc11_++;
                     }
                     break;
                  case this.§_-E§:
                     _loc11_ = 0;
                     while(_loc11_ < param2)
                     {
                        this.§_-G2§[int(_loc7_ * _loc11_ + _loc8_)] = parseInt(param4[int(param1 + param3 * _loc11_ + _loc9_)],10);
                        _loc11_++;
                     }
                     break;
                  case this.§_-6t§:
                     _loc11_ = 0;
                     while(_loc11_ < param2)
                     {
                        this.§_-7g§[int(_loc7_ * _loc11_ + _loc8_)] = param4[int(param1 + param3 * _loc11_ + _loc9_)];
                        _loc11_++;
                     }
               }
               _loc8_++;
            }
            _loc9_++;
         }
         return _loc7_;
      }
      
      private function get accessor() : XML
      {
         return data.technique_common.accessor[0];
      }
      
      private function §_-Hx§() : void
      {
         var _loc4_:XML = null;
         var _loc5_:DaeArray = null;
         var _loc1_:XMLList = data.children();
         var _loc2_:int = 0;
         var _loc3_:int = _loc1_.length();
         while(_loc2_ < _loc3_)
         {
            _loc4_ = _loc1_[_loc2_];
            switch(_loc4_.localName())
            {
               case this.§_-79§:
               case this.§_-E§:
               case this.§_-6t§:
                  _loc5_ = new DaeArray(_loc4_,§_-6v§);
                  if(_loc5_.id != null)
                  {
                     §_-6v§.arrays[_loc5_.id] = _loc5_;
                  }
            }
            _loc2_++;
         }
      }
      
      private function §_-56§(param1:XMLList) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = param1.length();
         while(_loc3_ < _loc4_)
         {
            if(param1[_loc3_].@name[0] != null)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      override protected function parseImplementation() : Boolean
      {
         var _loc2_:XML = null;
         var _loc3_:DaeArray = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:XML = null;
         var _loc7_:XML = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc1_:XML = this.accessor;
         if(_loc1_ != null)
         {
            _loc2_ = _loc1_.@source[0];
            _loc3_ = _loc2_ == null ? null : §_-6v§.findArray(_loc2_);
            if(_loc3_ != null)
            {
               _loc4_ = _loc1_.@count[0];
               if(_loc4_ != null)
               {
                  _loc5_ = parseInt(_loc4_.toString(),10);
                  _loc6_ = _loc1_.@offset[0];
                  _loc7_ = _loc1_.@stride[0];
                  _loc8_ = _loc6_ == null ? 0 : int(parseInt(_loc6_.toString(),10));
                  _loc9_ = _loc7_ == null ? 1 : int(parseInt(_loc7_.toString(),10));
                  _loc3_.§_-JN§();
                  if(_loc3_.§_-BJ§.length < _loc8_ + _loc5_ * _loc9_)
                  {
                     §_-6v§.logger.logNotEnoughDataError(_loc1_);
                     return false;
                  }
                  this.stride = this.§_-A5§(_loc8_,_loc5_,_loc9_,_loc3_.§_-BJ§,_loc3_.type);
                  return true;
               }
            }
            else
            {
               §_-6v§.logger.logNotFoundError(_loc2_);
            }
         }
         return false;
      }
   }
}

