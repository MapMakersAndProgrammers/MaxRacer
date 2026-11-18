package alternativa.engine3d.loaders.collada
{
   public class DaeLogger
   {
      
      public function DaeLogger()
      {
         super();
      }
      
      public function logSkewError(param1:XML) : void
      {
         this.§_-3G§("<skew> don\'t supported",param1);
      }
      
      private function §_-Iz§(param1:String, param2:XML) : void
      {
         var _loc4_:String = param2.nodeKind() == "attribute" ? "@" + param2.localName() : param2.localName() + "";
         var _loc5_:* = param2.parent();
         while(_loc5_ != null)
         {
            _loc4_ = _loc5_.localName() + "" + "." + _loc4_;
            _loc5_ = _loc5_.parent();
         }
         trace(param1,"| \"" + _loc4_ + "\"");
      }
      
      private function §_-3G§(param1:String, param2:XML) : void
      {
         this.§_-Iz§("[ERROR] " + param1,param2);
      }
      
      public function logNotFoundError(param1:XML) : void
      {
         this.§_-3G§("Element with url \"" + param1.toString() + "\" not found",param1);
      }
      
      public function §_-B-§(param1:XML) : void
      {
         this.§_-3G§("External urls don\'t supported",param1);
      }
      
      public function §_-9g§(param1:XML) : void
      {
         this.§_-3G§("Joints in different scenes don\'t supported",param1);
      }
      
      public function logInstanceNodeError(param1:XML) : void
      {
         this.§_-3G§("<instance_node> don\'t supported",param1);
      }
      
      public function logNotEnoughDataError(param1:XML) : void
      {
         this.§_-3G§("Not enough data",param1);
      }
   }
}

