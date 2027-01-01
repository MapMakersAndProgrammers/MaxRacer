package
{
   import flash.text.TextField;
   import flash.utils.getTimer;
   
   public class Logger
   {
      
      public static var §_-G§:TextField;
      
      public function Logger()
      {
         super();
      }
      
      public static function log(param1:String) : void
      {
         §_-G§.appendText(getTimer() + ": " + param1 + "\n");
         §_-G§.scrollV = §_-G§.maxScrollV;
      }
      
      public static function §_-A2§(param1:String) : void
      {
         §_-G§.appendText(param1);
         §_-G§.scrollV = §_-G§.maxScrollV;
      }
   }
}

