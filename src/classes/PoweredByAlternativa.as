package classes
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.GlowFilter;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class PoweredByAlternativa extends Sprite
   {
      
      [Embed(source="/_assets/poweredByAlternativa.png")]
      private static const POWERED_BY_ALTERNATIVA:Class;
      
      public function PoweredByAlternativa()
      {
         super();
         addChild(new POWERED_BY_ALTERNATIVA());
         buttonMode = true;
         useHandCursor = true;
         tabEnabled = false;
         addEventListener(MouseEvent.CLICK,function():void
         {
            navigateToURL(new URLRequest("http://alternativaplatform.com"),"_blank");
         });
         addEventListener(MouseEvent.MOUSE_OVER,function():void
         {
            filters = [new GlowFilter(16777096,1,1.2,1.2,3,BitmapFilterQuality.HIGH)];
         });
         addEventListener(MouseEvent.MOUSE_OUT,function():void
         {
            filters = null;
         });
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         stage.removeEventListener(Event.RESIZE,this.onResize);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         x = stage.stageWidth - width;
         y = stage.stageHeight - height;
         stage.addEventListener(Event.RESIZE,this.onResize);
      }
      
      private function onResize(param1:Event) : void
      {
         x = stage.stageWidth - width;
         y = stage.stageHeight - height;
      }
   }
}

