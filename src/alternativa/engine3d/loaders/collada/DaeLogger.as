package alternativa.engine3d.loaders.collada
{
   public class DaeLogger
   {
      
      public function DaeLogger()
      {
         super();
      }
      
      public function logSkewError(element:XML) : void
      {
         this.logError("<skew> don\'t supported",element);
      }
      
      private function logMessage(message:String, element:XML) : void
      {
         var _loc4_:String = element.nodeKind() == "attribute" ? "@" + element.localName() : element.localName() + "";
         var _loc5_:* = element.parent();
         while(_loc5_ != null)
         {
            _loc4_ = _loc5_.localName() + "" + "." + _loc4_;
            _loc5_ = _loc5_.parent();
         }
         trace(message,"| \"" + _loc4_ + "\"");
      }
      
      private function logError(message:String, element:XML) : void
      {
         this.logMessage("[ERROR] " + message,element);
      }
      
      public function logNotFoundError(element:XML) : void
      {
         this.logError("Element with url \"" + element.toString() + "\" not found",element);
      }
      
      public function logExternalError(element:XML) : void
      {
         this.logError("External urls don\'t supported",element);
      }
      
      public function logJointInAnotherSceneError(element:XML) : void
      {
         this.logError("Joints in different scenes don\'t supported",element);
      }
      
      public function logInstanceNodeError(element:XML) : void
      {
         this.logError("<instance_node> don\'t supported",element);
      }
      
      public function logNotEnoughDataError(element:XML) : void
      {
         this.logError("Not enough data",element);
      }
   }
}

