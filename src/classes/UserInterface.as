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
      private static const §_-2k§:Class;
      
      [Embed(source="/_assets/5_classes.§_-JR§.jpg")]
      private static const §_-Je§:Class;
      
      [Embed(source="/_assets/7_classes.§_-Ae§.jpg")]
      private static const §_-2g§:Class;
      
      [Embed(source="/_assets/42_classes.§_-MI§.jpg")]
      private static const §_-39§:Class;
      
      [Embed(source="/_assets/45_classes.§_-A0§.png")]
      private static const §_-NC§:Class;
      
      [Embed(source="/_assets/8_classes.§_-MY§.png")]
      private static const §_-Gc§:Class;
      
      [Embed(source="/_assets/25_classes.§_-65§.png")]
      private static const §_-4J§:Class;
      
      [Embed(source="/_assets/28_classes.§_-AM§.png")]
      private static const §_-5l§:Class;
      
      [Embed(source="/_assets/19_classes.§_-4t§.png")]
      private static const §_-0g§:Class;
      
      [Embed(source="/_assets/43_classes.§_-ER§.png")]
      private static const §_-M1§:Class;
      
      [Embed(source="/_assets/44_classes.§ use§.png")]
      private static const §_-8U§:Class;
      
      [Embed(source="/_assets/27_classes.§_-Ap§.png")]
      private static const §_-K6§:Class;
      
      private var §_-F8§:Sprite;
      
      private var §_-2h§:Sprite;
      
      private var listener3:Function;
      
      private var userList:Sprite;
      
      private var §_-6A§:Sprite;
      
      public var §_-Ji§:Sprite;
      
      private var listener2:Function;
      
      private var §_-J-§:Bitmap;
      
      private var §_-AZ§:Bitmap;
      
      public var §_-In§:Sprite;
      
      public var §_-El§:Sprite;
      
      private var §_-KB§:Shape;
      
      private var §_-IZ§:Bitmap;
      
      private var §_-EM§:Bitmap;
      
      public var §_-5C§:Boolean = false;
      
      private var §_-74§:Bitmap;
      
      private var §try§:Bitmap;
      
      private var §_-It§:Bitmap;
      
      private var §_-Dv§:Bitmap;
      
      private const names:Array;
      
      private var §_-Bz§:Sprite;
      
      private var §_-5I§:Bitmap;
      
      public var § try§:Sprite;
      
      public var §_-Ds§:Sprite;
      
      private var §_-ES§:int = -1;
      
      public var §_-1T§:TextField;
      
      private var §_-K3§:Sprite;
      
      private var listener1:Function;
      
      public var §_-B§:Bitmap;
      
      public function UserInterface()
      {
         this.names = "Emma Aiden Madison Jacob Ava Ethan Emily Ryan Isabella Matthew Kaitlyn Jack Sophia Noah Olivia NicholasAbigail Joshua Hailey Logan Hannah Andrew Sarah Michael Madeline Caden Lily Dylan Ella Tyler Alyssa Connor Riley Jackson Chloe Caleb Lauren Jayden Grace Alexander Kaylee Nathan Samantha Brayden Brianna Zachary Mia Benjamin Alexis William Addison James Mackenzie Daniel Natalie Gavin Taylor Evan Zoe Luke Sydney Joseph Anna Landon Elizabeth Christopher Isabelle Mason Avery Cameron Maya Anthony Savannah Owen Makayla Gabriel Kayla Austin Julia Lucas Megan Christianorgan John Jasmine Sean Katherine Elijah Ashley David Allison Samuel Kylie Carter Arianna Hunter Jordan Brandon Keira Alex Gabriella Jordan Rachel Liam Peyton Thomas Brooklyn Justin Brooke Dominic Victoria Ian Claire Jake Abby Colin Audrey Hayden Rebecca Jonathan Katie Isaiah Alexandra Cole Sophie Adam Camryn Tristan Kate Isaac Amelia Max Paige Kyle Caroline Aaron Leah Nathaniel Aubrey Wyatt Lillian Robert Gabrielle Chase Jessica Riley Ashlyn Carson Charlotte Brady Jayden Jason Kennedy Parker Jenna Charlie Gracie Devin Alexa Cooper Kendall Blake Molly Eric Lucy Xavier Ellie Sebastian Trinity Brian Faith Henry Mckenna Seth Amanda Steven Nevaeh Brody Nicole Bryce Gianna Will Maggie Brendan Destiny Patrick Jada Sam Angelina Julian Erin Drew Marissa Miles Juliana Kevin Bailey Peyton Layla Ben"
         .split(" ");
         this.§_-K3§ = new Sprite();
         this.§_-Dv§ = new §_-Je§();
         this.§_-EM§ = new §_-2g§();
         this.§_-B§ = new §_-39§();
         this.§_-Ji§ = new Sprite();
         this.§_-In§ = new Sprite();
         this.§_-El§ = new Sprite();
         this.§_-74§ = new §_-NC§();
         this.§_-It§ = new §_-Gc§();
         this.§_-AZ§ = new §_-4J§();
         this.§_-2h§ = new Sprite();
         this.§_-5I§ = new §_-5l§();
         this.§_-IZ§ = new §_-0g§();
         this.§_-Bz§ = new Sprite();
         this.§_-1T§ = new TextField();
         this.§ try§ = new Sprite();
         this.§_-Ds§ = new Sprite();
         this.§_-F8§ = new Sprite();
         this.§_-J-§ = new §_-M1§();
         this.§_-KB§ = new Shape();
         this.§try§ = new §_-K6§();
         this.userList = new Sprite();
         this.§_-6A§ = new Sprite();
         super();
         Font.registerFont(§_-2k§);
         this.§_-EM§.x = 2;
         this.§_-EM§.y = 57;
         this.§_-EM§.scaleX = 0.05;
         this.§_-K3§.addChild(this.§_-Dv§);
         this.§_-K3§.addChild(this.§_-EM§);
         this.§_-B§.y = 55;
         this.§_-K3§.addChild(this.§_-B§);
         this.§_-K3§.addChild(this.§_-Ji§);
         this.§_-K3§.addChild(this.§_-In§);
         this.§_-K3§.addChild(this.§_-El§);
         this.§_-Ji§.buttonMode = true;
         this.§_-Ji§.useHandCursor = true;
         this.§_-Ji§.graphics.lineStyle(3,16777215);
         this.§_-Ji§.graphics.beginFill(16198684);
         this.§_-Ji§.graphics.drawRect(0,0,107,28);
         this.§_-Ji§.x = 256;
         this.§_-Ji§.y = 57;
         this.§_-Ji§.blendMode = BlendMode.ADD;
         this.§_-Ji§.tabEnabled = false;
         this.§_-Ji§.addEventListener(MouseEvent.MOUSE_OVER,function():void
         {
            §_-Ji§.alpha = 1;
            §_-In§.alpha = 0;
            §_-El§.alpha = 0;
         });
         this.§_-In§.buttonMode = true;
         this.§_-In§.useHandCursor = true;
         this.§_-In§.graphics.lineStyle(3,16777215);
         this.§_-In§.graphics.beginFill(16198684);
         this.§_-In§.graphics.drawRect(0,0,109,28);
         this.§_-In§.x = 128;
         this.§_-In§.y = 57;
         this.§_-In§.alpha = 0;
         this.§_-In§.blendMode = BlendMode.ADD;
         this.§_-In§.tabEnabled = false;
         this.§_-In§.addEventListener(MouseEvent.MOUSE_OVER,function():void
         {
            §_-Ji§.alpha = 0;
            §_-In§.alpha = 1;
            §_-El§.alpha = 0;
         });
         this.§_-El§.buttonMode = true;
         this.§_-El§.useHandCursor = true;
         this.§_-El§.graphics.lineStyle(3,16777215);
         this.§_-El§.graphics.beginFill(16198684);
         this.§_-El§.graphics.drawRect(0,0,107,28);
         this.§_-El§.x = 2;
         this.§_-El§.y = 57;
         this.§_-El§.alpha = 0;
         this.§_-El§.blendMode = BlendMode.ADD;
         this.§_-El§.tabEnabled = false;
         this.§_-El§.addEventListener(MouseEvent.MOUSE_OVER,function():void
         {
            §_-Ji§.alpha = 0;
            §_-In§.alpha = 0;
            §_-El§.alpha = 1;
         });
         this.§_-1T§.multiline = false;
         this.§_-1T§.antiAliasType = "advanced";
         this.§_-1T§.defaultTextFormat = new TextFormat("Square",17,16777215,null,null,null,null,null,TextFormatAlign.CENTER);
         this.§_-1T§.embedFonts = true;
         this.§_-1T§.x = 45;
         this.§_-1T§.y = 38;
         this.§_-1T§.width = 230;
         this.§_-1T§.height = 23;
         this.§_-1T§.type = TextFieldType.INPUT;
         this.§_-1T§.maxChars = 20;
         this.§_-1T§.tabEnabled = false;
         this.names.sort();
         this.names.unshift("Player5");
         this.names.unshift("Player4");
         this.names.unshift("Player3");
         this.names.unshift("Player2");
         this.names.unshift("Player1");
         this.names.unshift("");
         this.§_-1T§.type = TextFieldType.DYNAMIC;
         this.§_-E5§();
         this.§ try§.buttonMode = true;
         this.§ try§.useHandCursor = true;
         this.§ try§.graphics.lineStyle(3,16777215);
         this.§ try§.graphics.beginFill(16198684);
         this.§ try§.graphics.drawRect(0,0,116,36);
         this.§ try§.x = 36;
         this.§ try§.y = 76;
         this.§ try§.blendMode = BlendMode.ADD;
         this.§ try§.tabEnabled = false;
         this.§ try§.addEventListener(MouseEvent.MOUSE_OVER,function():void
         {
            § try§.alpha = 1;
            §_-Ds§.alpha = 0;
         });
         this.§_-Bz§.graphics.beginFill(0,0);
         this.§_-Bz§.graphics.drawRect(31,113,252,46);
         this.§_-Bz§.addEventListener(MouseEvent.MOUSE_DOWN,this.§_-Cm§);
         this.§_-IZ§.x = 31;
         this.§_-IZ§.y = 152;
         this.§_-2h§.addChild(this.§_-5I§);
         this.§_-2h§.addChild(this.§_-1T§);
         this.§_-2h§.addChild(this.§ try§);
         this.§_-2h§.addChild(this.§_-Ds§);
         this.§_-2h§.addChild(this.§_-Bz§);
         this.§_-2h§.addChild(this.§_-IZ§);
         this.§try§.x = 71;
         this.§try§.y = 69;
         this.§_-KB§.x = 111;
         this.§_-KB§.y = 109;
         this.§_-KB§.rotation = 90;
         this.§_-KB§.graphics.beginFill(15080469);
         this.§_-KB§.graphics.moveTo(0,0);
         this.§_-KB§.graphics.lineTo(5,0);
         this.§_-KB§.graphics.lineTo(38,37);
         this.§_-KB§.graphics.lineTo(37,38);
         this.§_-KB§.graphics.lineTo(0,5);
         this.§_-F8§.addChild(this.§_-J-§);
         this.§_-F8§.addChild(this.§_-KB§);
         this.§_-F8§.addChild(this.§try§);
         this.userList.x = 35;
         this.userList.filters = [new GlowFilter(593943,0.3,10,10,2.5,BitmapFilterQuality.HIGH),new DropShadowFilter(0,0,593943,0.6,34,34,2,BitmapFilterQuality.HIGH)];
         mouseEnabled = false;
         this.§_-K3§.mouseEnabled = false;
         this.§_-2h§.mouseEnabled = false;
         this.userList.mouseEnabled = false;
         this.userList.mouseChildren = false;
         this.§_-F8§.mouseEnabled = false;
         this.§_-6A§.alpha = 0;
         this.§_-6A§.visible = false;
         this.§_-6A§.tabEnabled = false;
         this.§_-6A§.graphics.beginFill(16777215);
         this.§_-6A§.graphics.drawRect(0,0,100,100);
         this.§_-6A§.blendMode = BlendMode.SUBTRACT;
         addChild(this.§_-6A§);
         addEventListener(Event.ADDED_TO_STAGE,this.§_-MO§);
         addEventListener(Event.REMOVED_FROM_STAGE,this.§_-Aq§);
      }
      
      public function §_-FQ§(param1:Function, param2:Function, param3:Function = null) : void
      {
         this.listener1 = param1;
         this.listener2 = param2;
         this.listener3 = param3;
         this.§_-6A§.visible = true;
         addEventListener(Event.ENTER_FRAME,this.§_-91§);
         this.§_-5C§ = true;
      }
      
      public function set speed(param1:Number) : void
      {
         param1 = Math.abs(param1);
         if(param1 > 1)
         {
            param1 = 1;
         }
         this.§_-KB§.rotation = 90 + 225 * param1;
      }
      
      public function §_-J3§(param1:Event = null) : void
      {
         var _loc2_:Number = this.§_-IZ§.y + 6 - 1;
         if(_loc2_ < 125)
         {
            _loc2_ = 125;
         }
         this.§_-IZ§.y = _loc2_ - 6;
      }
      
      private function §_-MO§(param1:Event) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         stage.addEventListener(Event.RESIZE,this.§_-5n§);
         this.§_-5n§();
      }
      
      public function §_-O4§(param1:Event = null) : void
      {
         var _loc2_:Number = this.§_-IZ§.x + 6 - 2;
         if(_loc2_ < 37)
         {
            _loc2_ = 37;
         }
         this.§_-IZ§.x = _loc2_ - 6;
      }
      
      private function §_-Cm§(param1:MouseEvent) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_MOVE,this.§_-18§);
         this.§_-18§();
      }
      
      private function §_-91§(param1:Event) : void
      {
         if(this.listener1 != null)
         {
            this.§_-6A§.alpha += 0.04 - this.§_-6A§.alpha / 50;
            if(this.§_-6A§.alpha >= 1)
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
            this.§_-6A§.alpha -= 0.04 - this.§_-6A§.alpha / 50;
            if(this.§_-6A§.alpha <= 0)
            {
               this.§_-6A§.visible = false;
               removeEventListener(Event.ENTER_FRAME,this.§_-91§);
               this.§_-5C§ = false;
            }
         }
      }
      
      public function §_-2A§() : void
      {
         if(this.§ try§.alpha == 0)
         {
            this.§ try§.alpha = 1;
            this.§_-Ds§.alpha = 0;
         }
         else
         {
            this.§ try§.alpha = 0;
            this.§_-Ds§.alpha = 1;
         }
      }
      
      public function §_-E5§() : void
      {
         ++this.§_-ES§;
         if(this.§_-ES§ == this.names.length)
         {
            this.§_-ES§ = 0;
         }
         this.§_-1T§.text = this.names[this.§_-ES§];
      }
      
      private function §_-18§(param1:MouseEvent = null) : void
      {
         var _loc2_:Number = this.§_-2h§.mouseX;
         var _loc3_:Number = this.§_-2h§.mouseY;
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
         this.§_-IZ§.x = _loc2_ - 6;
         this.§_-IZ§.y = _loc3_ - 6;
      }
      
      public function §_-L-§() : void
      {
         if(this.§_-K3§.parent != null)
         {
            removeChild(this.§_-K3§);
         }
         addChild(this.§_-74§);
         addChild(this.§_-It§);
         addChild(this.§_-AZ§);
         addChild(this.§_-2h§);
         if(this.§_-F8§.parent != null)
         {
            removeChild(this.§_-F8§);
         }
         if(this.userList.parent != null)
         {
            removeChild(this.userList);
         }
         addChild(this.§_-6A§);
      }
      
      public function §_-8T§() : void
      {
         if(this.§_-K3§.parent != null)
         {
            removeChild(this.§_-K3§);
         }
         if(this.§_-74§.parent != null)
         {
            removeChild(this.§_-74§);
         }
         if(this.§_-It§.parent != null)
         {
            removeChild(this.§_-It§);
         }
         if(this.§_-AZ§.parent != null)
         {
            removeChild(this.§_-AZ§);
         }
         if(this.§_-2h§.parent != null)
         {
            removeChild(this.§_-2h§);
         }
         addChild(this.§_-F8§);
         addChild(this.userList);
         addChild(this.§_-6A§);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.§_-18§);
      }
      
      public function §_-1H§(param1:Event = null) : void
      {
         var _loc2_:Number = this.§_-IZ§.x + 6 + 2;
         if(_loc2_ > 276)
         {
            _loc2_ = 276;
         }
         this.§_-IZ§.x = _loc2_ - 6;
      }
      
      public function §_-B4§(param1:Event = null) : void
      {
         var _loc2_:Number = this.§_-IZ§.y + 6 + 1;
         if(_loc2_ > 158)
         {
            _loc2_ = 158;
         }
         this.§_-IZ§.y = _loc2_ - 6;
      }
      
      public function set §_-CG§(param1:Number) : void
      {
         this.§_-EM§.scaleX = param1;
      }
      
      public function §_-7k§() : void
      {
         --this.§_-ES§;
         if(this.§_-ES§ < 0)
         {
            this.§_-ES§ = this.names.length - 1;
         }
         this.§_-1T§.text = this.names[this.§_-ES§];
      }
      
      public function get color() : int
      {
         return this.§_-5I§.bitmapData.getPixel(this.§_-IZ§.x + 6,this.§_-IZ§.y + 6);
      }
      
      public function §_-Km§(param1:Array) : void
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
      
      private function §_-5n§(param1:Event = null) : void
      {
         this.§_-K3§.x = stage.stageWidth - this.§_-K3§.width >> 1;
         this.§_-K3§.y = stage.stageHeight - this.§_-K3§.height >> 1;
         this.§_-It§.x = stage.stageWidth - this.§_-It§.width;
         this.§_-AZ§.y = stage.stageHeight - this.§_-AZ§.height;
         this.§_-2h§.x = stage.stageWidth - this.§_-2h§.width;
         this.§_-2h§.y = stage.stageHeight - this.§_-2h§.height;
         this.§_-F8§.x = stage.stageWidth - this.§_-F8§.width;
         this.§_-F8§.y = stage.stageHeight - this.§_-F8§.height;
         this.userList.y = stage.stageHeight - 35;
         this.§_-6A§.width = stage.stageWidth;
         this.§_-6A§.height = stage.stageHeight;
      }
      
      private function §_-Aq§(param1:Event) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         stage.removeEventListener(Event.RESIZE,this.§_-5n§);
      }
      
      public function §_-HO§() : void
      {
         addChild(this.§_-K3§);
         addChild(this.§_-6A§);
      }
   }
}

