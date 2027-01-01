package classes
{
   import flash.display.Bitmap;
   import flash.display.BlendMode;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import flash.text.Font;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   
   public class UserInterface extends Sprite
   {
      
      [Embed(source="/_assets/18_classes.§_-Fc§_Square.ttf", fontName="Square", fontFamily="Square721 BdEx BT", mimeType="application/x-font", fontWeight="bold", fontStyle="normal", unicodeRange="U+0020-0021,U+002D-002E,U+0030-003A,U+0041-005A,U+005F,U+0061-007A,U+2013-2014,U+2018-201A,U+201C-201E,U+2020-2022,U+2026-2026,U+2030-2030,U+2039-203A,U+20A3-20A3,U+2122-2122,U+2202-2202,U+2206-2206,U+220F-220F,U+2211-2212,U+2215-2215,U+2219-221A,U+221E-221E,U+222B-222B,U+2248-2248,U+2260-2260,U+2264-2265,U+25CA-25CA,U+F000-F002", advancedAntiAliasing="true", embedAsCFF="false")]
      private static const FONT_SQUARE:Class;
      
      [Embed(source="/_assets/5_classes.§_-JR§.jpg")]
      private static const LOADING_BACKGROUND:Class;
      
      [Embed(source="/_assets/7_classes.§_-Ae§.jpg")]
      private static const PROGRESS_BAR:Class;
      
      [Embed(source="/_assets/42_classes.§_-MI§.jpg")]
      private static const QUALITY_BUTTONS:Class;
      
      [Embed(source="/_assets/45_classes.§_-A0§.png")]
      private static const LOGO:Class;
      
      [Embed(source="/_assets/8_classes.§_-MY§.png")]
      private static const ADOBE_LOGO:Class;
      
      [Embed(source="/_assets/25_classes.§_-65§.png")]
      private static const CREDITS:Class;
      
      [Embed(source="/_assets/28_classes.§_-AM§.png")]
      private static const MENU_BACKGROUND:Class;
      
      [Embed(source="/_assets/19_classes.§_-4t§.png")]
      private static const COLOR_MARKER:Class;
      
      [Embed(source="/_assets/43_classes.§_-ER§.png")]
      private static const SPEEDOMETER:Class;
      
      [Embed(source="/_assets/44_classes.§ use§.png")]
      private static const SPEEDOMETER_NEEDLE:Class;
      
      [Embed(source="/_assets/27_classes.§_-Ap§.png")]
      private static const FLASH_LOGO:Class;
      
      private var speedometer:Sprite;
      
      private var menu:Sprite;
      
      private var listener3:Function;
      
      private var userList:Sprite;
      
      private var overlay:Sprite;
      
      public var highQualityButton:Sprite;
      
      private var listener2:Function;
      
      private var speedometerBackground:Bitmap;
      
      private var credits:Bitmap;
      
      public var mediumQualityButton:Sprite;
      
      public var lowQualityButton:Sprite;
      
      private var speedometerNeedle:Shape;
      
      private var colorMarker:Bitmap;
      
      private var progressBar:Bitmap;
      
      public var fading:Boolean = false;
      
      private var logo:Bitmap;
      
      private var flashLogo:Bitmap;
      
      private var adobeLogo:Bitmap;
      
      private var loadingBackground:Bitmap;
      
      private const names:Array;
      
      private var colorPicker:Sprite;
      
      private var menuBackground:Bitmap;
      
      public var singlePlayerButton:Sprite;
      
      public var multiPlayerButton:Sprite;
      
      private var nameIndex:int = -1;
      
      public var nameField:TextField;
      
      private var loadingScreen:Sprite;
      
      private var listener1:Function;
      
      public var quality:Bitmap;
      
      public function UserInterface()
      {
         this.names = "Emma Aiden Madison Jacob Ava Ethan Emily Ryan Isabella Matthew Kaitlyn Jack Sophia Noah Olivia NicholasAbigail Joshua Hailey Logan Hannah Andrew Sarah Michael Madeline Caden Lily Dylan Ella Tyler Alyssa Connor Riley Jackson Chloe Caleb Lauren Jayden Grace Alexander Kaylee Nathan Samantha Brayden Brianna Zachary Mia Benjamin Alexis William Addison James Mackenzie Daniel Natalie Gavin Taylor Evan Zoe Luke Sydney Joseph Anna Landon Elizabeth Christopher Isabelle Mason Avery Cameron Maya Anthony Savannah Owen Makayla Gabriel Kayla Austin Julia Lucas Megan Christianorgan John Jasmine Sean Katherine Elijah Ashley David Allison Samuel Kylie Carter Arianna Hunter Jordan Brandon Keira Alex Gabriella Jordan Rachel Liam Peyton Thomas Brooklyn Justin Brooke Dominic Victoria Ian Claire Jake Abby Colin Audrey Hayden Rebecca Jonathan Katie Isaiah Alexandra Cole Sophie Adam Camryn Tristan Kate Isaac Amelia Max Paige Kyle Caroline Aaron Leah Nathaniel Aubrey Wyatt Lillian Robert Gabrielle Chase Jessica Riley Ashlyn Carson Charlotte Brady Jayden Jason Kennedy Parker Jenna Charlie Gracie Devin Alexa Cooper Kendall Blake Molly Eric Lucy Xavier Ellie Sebastian Trinity Brian Faith Henry Mckenna Seth Amanda Steven Nevaeh Brody Nicole Bryce Gianna Will Maggie Brendan Destiny Patrick Jada Sam Angelina Julian Erin Drew Marissa Miles Juliana Kevin Bailey Peyton Layla Ben"
         .split(" ");
         this.loadingScreen = new Sprite();
         this.loadingBackground = new LOADING_BACKGROUND();
         this.progressBar = new PROGRESS_BAR();
         this.quality = new QUALITY_BUTTONS();
         this.highQualityButton = new Sprite();
         this.mediumQualityButton = new Sprite();
         this.lowQualityButton = new Sprite();
         this.logo = new LOGO();
         this.adobeLogo = new ADOBE_LOGO();
         this.credits = new CREDITS();
         this.menu = new Sprite();
         this.menuBackground = new MENU_BACKGROUND();
         this.colorMarker = new COLOR_MARKER();
         this.colorPicker = new Sprite();
         this.nameField = new TextField();
         this.singlePlayerButton = new Sprite();
         this.multiPlayerButton = new Sprite();
         this.speedometer = new Sprite();
         this.speedometerBackground = new SPEEDOMETER();
         this.speedometerNeedle = new Shape();
         this.flashLogo = new FLASH_LOGO();
         this.userList = new Sprite();
         this.overlay = new Sprite();
         super();
         Font.registerFont(FONT_SQUARE);
         this.progressBar.x = 2;
         this.progressBar.y = 57;
         this.progressBar.scaleX = 0.05;
         this.loadingScreen.addChild(this.loadingBackground);
         this.loadingScreen.addChild(this.progressBar);
         this.quality.y = 55;
         this.loadingScreen.addChild(this.quality);
         this.loadingScreen.addChild(this.highQualityButton);
         this.loadingScreen.addChild(this.mediumQualityButton);
         this.loadingScreen.addChild(this.lowQualityButton);
         this.highQualityButton.buttonMode = true;
         this.highQualityButton.useHandCursor = true;
         this.highQualityButton.graphics.lineStyle(3,16777215);
         this.highQualityButton.graphics.beginFill(16198684);
         this.highQualityButton.graphics.drawRect(0,0,107,28);
         this.highQualityButton.x = 256;
         this.highQualityButton.y = 57;
         this.highQualityButton.blendMode = BlendMode.ADD;
         this.highQualityButton.tabEnabled = false;
         this.highQualityButton.addEventListener(MouseEvent.MOUSE_OVER,function():void
         {
            highQualityButton.alpha = 1;
            mediumQualityButton.alpha = 0;
            lowQualityButton.alpha = 0;
         });
         this.mediumQualityButton.buttonMode = true;
         this.mediumQualityButton.useHandCursor = true;
         this.mediumQualityButton.graphics.lineStyle(3,16777215);
         this.mediumQualityButton.graphics.beginFill(16198684);
         this.mediumQualityButton.graphics.drawRect(0,0,109,28);
         this.mediumQualityButton.x = 128;
         this.mediumQualityButton.y = 57;
         this.mediumQualityButton.alpha = 0;
         this.mediumQualityButton.blendMode = BlendMode.ADD;
         this.mediumQualityButton.tabEnabled = false;
         this.mediumQualityButton.addEventListener(MouseEvent.MOUSE_OVER,function():void
         {
            highQualityButton.alpha = 0;
            mediumQualityButton.alpha = 1;
            lowQualityButton.alpha = 0;
         });
         this.lowQualityButton.buttonMode = true;
         this.lowQualityButton.useHandCursor = true;
         this.lowQualityButton.graphics.lineStyle(3,16777215);
         this.lowQualityButton.graphics.beginFill(16198684);
         this.lowQualityButton.graphics.drawRect(0,0,107,28);
         this.lowQualityButton.x = 2;
         this.lowQualityButton.y = 57;
         this.lowQualityButton.alpha = 0;
         this.lowQualityButton.blendMode = BlendMode.ADD;
         this.lowQualityButton.tabEnabled = false;
         this.lowQualityButton.addEventListener(MouseEvent.MOUSE_OVER,function():void
         {
            highQualityButton.alpha = 0;
            mediumQualityButton.alpha = 0;
            lowQualityButton.alpha = 1;
         });
         this.nameField.multiline = false;
         this.nameField.antiAliasType = "advanced";
         this.nameField.defaultTextFormat = new TextFormat("Square",17,16777215,null,null,null,null,null,TextFormatAlign.CENTER);
         this.nameField.embedFonts = true;
         this.nameField.x = 45;
         this.nameField.y = 38;
         this.nameField.width = 230;
         this.nameField.height = 23;
         this.nameField.type = TextFieldType.INPUT;
         this.nameField.maxChars = 20;
         this.nameField.tabEnabled = false;
         this.names.sort();
         this.names.unshift("Player5");
         this.names.unshift("Player4");
         this.names.unshift("Player3");
         this.names.unshift("Player2");
         this.names.unshift("Player1");
         this.names.unshift("");
         this.nameField.type = TextFieldType.DYNAMIC;
         this.nextName();
         this.singlePlayerButton.buttonMode = true;
         this.singlePlayerButton.useHandCursor = true;
         this.singlePlayerButton.graphics.lineStyle(3,16777215);
         this.singlePlayerButton.graphics.beginFill(16198684);
         this.singlePlayerButton.graphics.drawRect(0,0,116,36);
         this.singlePlayerButton.x = 36;
         this.singlePlayerButton.y = 76;
         this.singlePlayerButton.blendMode = BlendMode.ADD;
         this.singlePlayerButton.tabEnabled = false;
         this.singlePlayerButton.addEventListener(MouseEvent.MOUSE_OVER,function():void
         {
            singlePlayerButton.alpha = 1;
            multiPlayerButton.alpha = 0;
         });
         this.colorPicker.graphics.beginFill(0,0);
         this.colorPicker.graphics.drawRect(31,113,252,46);
         this.colorPicker.addEventListener(MouseEvent.MOUSE_DOWN,this.onColorPickerMouseDown);
         this.colorMarker.x = 31;
         this.colorMarker.y = 152;
         this.menu.addChild(this.menuBackground);
         this.menu.addChild(this.nameField);
         this.menu.addChild(this.singlePlayerButton);
         this.menu.addChild(this.multiPlayerButton);
         this.menu.addChild(this.colorPicker);
         this.menu.addChild(this.colorMarker);
         this.flashLogo.x = 71;
         this.flashLogo.y = 69;
         this.speedometerNeedle.x = 111;
         this.speedometerNeedle.y = 109;
         this.speedometerNeedle.rotation = 90;
         this.speedometerNeedle.graphics.beginFill(15080469);
         this.speedometerNeedle.graphics.moveTo(0,0);
         this.speedometerNeedle.graphics.lineTo(5,0);
         this.speedometerNeedle.graphics.lineTo(38,37);
         this.speedometerNeedle.graphics.lineTo(37,38);
         this.speedometerNeedle.graphics.lineTo(0,5);
         this.speedometer.addChild(this.speedometerBackground);
         this.speedometer.addChild(this.speedometerNeedle);
         this.speedometer.addChild(this.flashLogo);
         this.userList.x = 35;
         this.userList.filters = [new GlowFilter(593943,0.3,10,10,2.5,BitmapFilterQuality.HIGH),new DropShadowFilter(0,0,593943,0.6,34,34,2,BitmapFilterQuality.HIGH)];
         mouseEnabled = false;
         this.loadingScreen.mouseEnabled = false;
         this.menu.mouseEnabled = false;
         this.userList.mouseEnabled = false;
         this.userList.mouseChildren = false;
         this.speedometer.mouseEnabled = false;
         this.overlay.alpha = 0;
         this.overlay.visible = false;
         this.overlay.tabEnabled = false;
         this.overlay.graphics.beginFill(16777215);
         this.overlay.graphics.drawRect(0,0,100,100);
         this.overlay.blendMode = BlendMode.SUBTRACT;
         addChild(this.overlay);
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
      }
      
      public function fade(param1:Function, param2:Function, param3:Function = null) : void
      {
         this.listener1 = param1;
         this.listener2 = param2;
         this.listener3 = param3;
         this.overlay.visible = true;
         addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         this.fading = true;
      }
      
      public function set speed(param1:Number) : void
      {
         param1 = Math.abs(param1);
         if(param1 > 1)
         {
            param1 = 1;
         }
         this.speedometerNeedle.rotation = 90 + 225 * param1;
      }
      
      public function moveColorMarkerUp(param1:Event = null) : void
      {
         var _loc2_:Number = this.colorMarker.y + 6 - 1;
         if(_loc2_ < 125)
         {
            _loc2_ = 125;
         }
         this.colorMarker.y = _loc2_ - 6;
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         stage.addEventListener(Event.RESIZE,this.onResize);
         this.onResize();
      }
      
      public function moveColorMarkerLeft(param1:Event = null) : void
      {
         var _loc2_:Number = this.colorMarker.x + 6 - 2;
         if(_loc2_ < 37)
         {
            _loc2_ = 37;
         }
         this.colorMarker.x = _loc2_ - 6;
      }
      
      private function onColorPickerMouseDown(param1:MouseEvent) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_MOVE,this.updateColorMarker);
         this.updateColorMarker();
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         if(this.listener1 != null)
         {
            this.overlay.alpha += 0.04 - this.overlay.alpha / 50;
            if(this.overlay.alpha >= 1)
            {
               this.listener1.call();
               this.listener2.call();
               if(this.listener3 != null)
               {
                  this.listener3.call();
               }
               this.listener1 = null;
               this.listener2 = null;
               this.listener3 = null;
            }
         }
         else
         {
            this.overlay.alpha -= 0.04 - this.overlay.alpha / 50;
            if(this.overlay.alpha <= 0)
            {
               this.overlay.visible = false;
               removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
               this.fading = false;
            }
         }
      }
      
      public function togglePlayerMode() : void
      {
         if(this.singlePlayerButton.alpha == 0)
         {
            this.singlePlayerButton.alpha = 1;
            this.multiPlayerButton.alpha = 0;
         }
         else
         {
            this.singlePlayerButton.alpha = 0;
            this.multiPlayerButton.alpha = 1;
         }
      }
      
      public function nextName() : void
      {
         ++this.nameIndex;
         if(this.nameIndex == this.names.length)
         {
            this.nameIndex = 0;
         }
         this.nameField.text = this.names[this.nameIndex];
      }
      
      private function updateColorMarker(param1:MouseEvent = null) : void
      {
         var _loc2_:Number = this.menu.mouseX;
         var _loc3_:Number = this.menu.mouseY;
         if(_loc2_ < 37)
         {
            _loc2_ = 37;
         }
         if(_loc2_ > 276)
         {
            _loc2_ = 276;
         }
         if(_loc3_ < 125)
         {
            _loc3_ = 125;
         }
         if(_loc3_ > 158)
         {
            _loc3_ = 158;
         }
         this.colorMarker.x = _loc2_ - 6;
         this.colorMarker.y = _loc3_ - 6;
      }
      
      public function showMenu() : void
      {
         if(this.loadingScreen.parent != null)
         {
            removeChild(this.loadingScreen);
         }
         addChild(this.logo);
         addChild(this.adobeLogo);
         addChild(this.credits);
         addChild(this.menu);
         if(this.speedometer.parent != null)
         {
            removeChild(this.speedometer);
         }
         if(this.userList.parent != null)
         {
            removeChild(this.userList);
         }
         addChild(this.overlay);
      }
      
      public function showGame() : void
      {
         if(this.loadingScreen.parent != null)
         {
            removeChild(this.loadingScreen);
         }
         if(this.logo.parent != null)
         {
            removeChild(this.logo);
         }
         if(this.adobeLogo.parent != null)
         {
            removeChild(this.adobeLogo);
         }
         if(this.credits.parent != null)
         {
            removeChild(this.credits);
         }
         if(this.menu.parent != null)
         {
            removeChild(this.menu);
         }
         addChild(this.speedometer);
         addChild(this.userList);
         addChild(this.overlay);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.updateColorMarker);
      }
      
      public function moveColorMarkerRight(param1:Event = null) : void
      {
         var _loc2_:Number = this.colorMarker.x + 6 + 2;
         if(_loc2_ > 276)
         {
            _loc2_ = 276;
         }
         this.colorMarker.x = _loc2_ - 6;
      }
      
      public function moveColorMarkerDown(param1:Event = null) : void
      {
         var _loc2_:Number = this.colorMarker.y + 6 + 1;
         if(_loc2_ > 158)
         {
            _loc2_ = 158;
         }
         this.colorMarker.y = _loc2_ - 6;
      }
      
      public function set progress(param1:Number) : void
      {
         this.progressBar.scaleX = param1;
      }
      
      public function previousName() : void
      {
         --this.nameIndex;
         if(this.nameIndex < 0)
         {
            this.nameIndex = this.names.length - 1;
         }
         this.nameField.text = this.names[this.nameIndex];
      }
      
      public function get color() : int
      {
         return this.menuBackground.bitmapData.getPixel(this.colorMarker.x + 6,this.colorMarker.y + 6);
      }
      
      public function updateUserList(param1:Array) : void
      {
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:TextField = null;
         while(this.userList.numChildren > 0)
         {
            this.userList.removeChildAt(0);
         }
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1[_loc2_].split("|");
            _loc4_ = _loc3_[0];
            _loc5_ = int(_loc3_[1]);
            _loc6_ = new TextField();
            _loc6_.multiline = false;
            _loc6_.antiAliasType = "advanced";
            _loc6_.defaultTextFormat = new TextFormat("Square",13,_loc5_,null,null,null,null,null,TextFormatAlign.LEFT);
            _loc6_.embedFonts = true;
            _loc6_.autoSize = TextFieldAutoSize.LEFT;
            _loc6_.type = TextFieldType.DYNAMIC;
            _loc6_.tabEnabled = false;
            _loc6_.mouseEnabled = false;
            _loc6_.y = 3 - 16 * (_loc2_ + 1);
            _loc6_.text = _loc4_;
            this.userList.addChild(_loc6_);
            _loc2_++;
         }
      }
      
      private function onResize(param1:Event = null) : void
      {
         this.loadingScreen.x = stage.stageWidth - this.loadingScreen.width >> 1;
         this.loadingScreen.y = stage.stageHeight - this.loadingScreen.height >> 1;
         this.adobeLogo.x = stage.stageWidth - this.adobeLogo.width;
         this.credits.y = stage.stageHeight - this.credits.height;
         this.menu.x = stage.stageWidth - this.menu.width;
         this.menu.y = stage.stageHeight - this.menu.height;
         this.speedometer.x = stage.stageWidth - this.speedometer.width;
         this.speedometer.y = stage.stageHeight - this.speedometer.height;
         this.userList.y = stage.stageHeight - 35;
         this.overlay.width = stage.stageWidth;
         this.overlay.height = stage.stageHeight;
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         stage.removeEventListener(Event.RESIZE,this.onResize);
      }
      
      public function showLoadingScreen() : void
      {
         addChild(this.loadingScreen);
         addChild(this.overlay);
      }
   }
}

