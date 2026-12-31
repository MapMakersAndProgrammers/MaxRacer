package alternativa.engine3d.loaders.collada
{
   import alternativa.engine3d.animation.keys.Track;
   import alternativa.engine3d.animation.keys.NumberKey;
   import alternativa.engine3d.animation.keys.NumberTrack;
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class DaeChannel extends DaeElement
   {
      
      public static const §_-BX§:String = "undefined";
      
      public static const §super§:String = "x";
      
      public static const §_-1R§:String = "y";
      
      public static const §_-3i§:String = "z";
      
      public static const §_-D9§:String = "scaleX";
      
      public static const §_-4-§:String = "scaleY";
      
      public static const §_-8n§:String = "scaleZ";
      
      public static const §_-37§:String = "rotationX";
      
      public static const §_-9V§:String = "rotationY";
      
      public static const §_-Oj§:String = "rotationZ";
      
      public static const §_-Os§:String = "translate";
      
      public static const §_-HS§:String = "scale";
      
      public static const §_-Fw§:String = "matrix";
      
      public var §_-Ao§:Vector.<Track>;
      
      public var §_-Nc§:String = "undefined";
      
      public var §_-D7§:String;
      
      public function DaeChannel(param1:XML, param2:DaeDocument)
      {
         super(param1,param2);
      }
      
      public function get node() : DaeNode
      {
         var _loc2_:Array = null;
         var _loc3_:DaeNode = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc1_:XML = data.@target[0];
         if(_loc1_ != null)
         {
            _loc2_ = _loc1_.toString().split("/");
            _loc3_ = §_-6v§.findNodeByID(_loc2_[0]);
            if(_loc3_ != null)
            {
               _loc2_.pop();
               _loc4_ = 1;
               _loc5_ = int(_loc2_.length);
               while(_loc4_ < _loc5_)
               {
                  _loc6_ = _loc2_[_loc4_];
                  _loc3_ = _loc3_.getNodeBySid(_loc6_);
                  if(_loc3_ == null)
                  {
                     return null;
                  }
                  _loc4_++;
               }
               return _loc3_;
            }
         }
         return null;
      }
      
      override protected function parseImplementation() : Boolean
      {
         this.§_-1n§();
         this.§for §();
         return true;
      }
      
      private function §_-1n§() : void
      {
         var _loc6_:XML = null;
         var _loc12_:XML = null;
         var _loc13_:XML = null;
         var _loc14_:String = null;
         var _loc15_:Array = null;
         var _loc1_:XML = data.@target[0];
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:Array = _loc1_.toString().split("/");
         var _loc3_:String = _loc2_.pop();
         var _loc4_:Array = _loc3_.split(".");
         var _loc5_:int = int(_loc4_.length);
         var _loc7_:DaeNode = this.node;
         if(_loc7_ == null)
         {
            return;
         }
         this.§_-D7§ = _loc7_.§_-D7§;
         var _loc8_:XMLList = _loc7_.data.children();
         var _loc9_:int = 0;
         var _loc10_:int = _loc8_.length();
         while(_loc9_ < _loc10_)
         {
            _loc12_ = _loc8_[_loc9_];
            _loc13_ = _loc12_.@sid[0];
            if(_loc13_ != null && _loc13_.toString() == _loc4_[0])
            {
               _loc6_ = _loc12_;
               break;
            }
            _loc9_++;
         }
         var _loc11_:String = _loc6_ != null ? _loc6_.localName() as String : null;
         if(_loc5_ > 1)
         {
            _loc14_ = _loc4_[1];
            switch(_loc11_)
            {
               case "translate":
                  switch(_loc14_)
                  {
                     case "X":
                        this.§_-Nc§ = §super§;
                        break;
                     case "Y":
                        this.§_-Nc§ = §_-1R§;
                        break;
                     case "Z":
                        this.§_-Nc§ = §_-3i§;
                  }
                  break;
               case "rotate":
                  _loc15_ = §_-D-§(_loc6_);
                  switch(_loc15_.indexOf(1))
                  {
                     case 0:
                        this.§_-Nc§ = §_-37§;
                        break;
                     case 1:
                        this.§_-Nc§ = §_-9V§;
                        break;
                     case 2:
                        this.§_-Nc§ = §_-Oj§;
                  }
                  break;
               case "scale":
                  switch(_loc14_)
                  {
                     case "X":
                        this.§_-Nc§ = §_-D9§;
                        break;
                     case "Y":
                        this.§_-Nc§ = §_-4-§;
                        break;
                     case "Z":
                        this.§_-Nc§ = §_-8n§;
                  }
            }
         }
         else
         {
            switch(_loc11_)
            {
               case "translate":
                  this.§_-Nc§ = §_-Os§;
                  break;
               case "scale":
                  this.§_-Nc§ = §_-HS§;
                  break;
               case "matrix":
                  this.§_-Nc§ = §_-Fw§;
            }
         }
      }
      
      private function §for §() : void
      {
         var _loc2_:NumberTrack = null;
         var _loc3_:Number = NaN;
         var _loc4_:NumberKey = null;
         var _loc1_:DaeSampler = §_-6v§.findSampler(data.@source[0]);
         if(_loc1_ != null)
         {
            _loc1_.§_-JN§();
            if(this.§_-Nc§ == §_-Fw§)
            {
               this.§_-Ao§ = Vector.<Track>([_loc1_.§_-9c§(this.§_-D7§)]);
               return;
            }
            if(this.§_-Nc§ == §_-Os§)
            {
               this.§_-Ao§ = _loc1_.§_-Ec§(this.§_-D7§,"x","y","z");
               return;
            }
            if(this.§_-Nc§ == §_-HS§)
            {
               this.§_-Ao§ = _loc1_.§_-Ec§(this.§_-D7§,"scaleX","scaleY","scaleZ");
               return;
            }
            if(this.§_-Nc§ == §_-37§ || this.§_-Nc§ == §_-9V§ || this.§_-Nc§ == §_-Oj§)
            {
               _loc2_ = _loc1_.§_-C6§(this.§_-D7§,this.§_-Nc§);
               _loc3_ = Math.PI / 180;
               _loc4_ = _loc2_.keyList;
               while(_loc4_ != null)
               {
                  _loc4_._value *= _loc3_;
                  _loc4_ = _loc4_.next;
               }
               this.§_-Ao§ = Vector.<Track>([_loc2_]);
               return;
            }
            if(this.§_-Nc§ == §super§ || this.§_-Nc§ == §_-1R§ || this.§_-Nc§ == §_-3i§ || this.§_-Nc§ == §_-D9§ || this.§_-Nc§ == §_-4-§ || this.§_-Nc§ == §_-8n§)
            {
               this.§_-Ao§ = Vector.<Track>([_loc1_.§_-C6§(this.§_-D7§,this.§_-Nc§)]);
            }
         }
         else
         {
            §_-6v§.logger.logNotFoundError(data.@source[0]);
         }
      }
   }
}

