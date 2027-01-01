package classes
{
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   
   public class InfoText extends TextField
   {
      
      public function InfoText()
      {
         super();
         autoSize = TextFieldAutoSize.LEFT;
         selectable = false;
         defaultTextFormat = new TextFormat("Tahoma",10,11184810);
      }
      
      public function §_-A2§(param1:String) : void
      {
         appendText(param1 + "\n");
      }
   }
}

