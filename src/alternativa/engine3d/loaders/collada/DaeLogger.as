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
         this.logError("<skew> don\'t supported",param1);
      }
      
      private function logMessage(param1:String, param2:XML) : void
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
      
      private function logError(param1:String, param2:XML) : void
      {
         this.logMessage("[ERROR] " + param1,param2);
      }
      
      public function logNotFoundError(param1:XML) : void
      {
         this.logError("Element with url \"" + param1.toString() + "\" not found",param1);
      }
      
      public function logExternalError(param1:XML) : void
      {
         this.logError("External urls don\'t supported",param1);
      }
      
      public function logJointInAnotherSceneError(param1:XML) : void
      {
         this.logError("Joints in different scenes don\'t supported",param1);
      }
      
      public function logInstanceNodeError(param1:XML) : void
      {
         this.logError("<instance_node> don\'t supported",param1);
      }
      
      public function logNotEnoughDataError(param1:XML) : void
      {
         this.logError("Not enough data",param1);
      }
   }
}

