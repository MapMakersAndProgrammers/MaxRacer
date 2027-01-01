package realtimelib
{
   import flash.text.TextField;
   import flash.utils.getTimer;
   
   public class Logger
   {
      
      public static var txtArea:TextField;
      
      public function Logger()
      {
         super();
      }
      
      public static function log(param1:String) : void
      {
         txtArea.appendText(getTimer() + ": " + param1 + "\n");
         txtArea.scrollV = txtArea.maxScrollV;
      }
      
      public static function write(param1:String) : void
      {
         txtArea.appendText(param1);
         txtArea.scrollV = txtArea.maxScrollV;
      }
   }
}

