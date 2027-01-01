package alternativa.engine3d.core
{
   import alternativa.engine3d.lights.DirectionalLight;
   import alternativa.engine3d.lights.OmniLight;
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.alternativa3d;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.display.StageAlign;
   import flash.display3D.Context3DClearMask;
   import flash.events.Event;
   import flash.geom.Matrix3D;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.geom.Vector3D;
   import flash.system.System;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   use namespace alternativa3d;
   
   public class Camera3D extends Object3D
   {
      
      private static const cachedContext3dCachedPrograms:Dictionary = new Dictionary(true);
      
      private static var planeMesh:Mesh = createPlaneMesh();
      
      public var farClipping:Number;
      
      private var timerTextField:TextField;
      
      public var nearClipping:Number;
      
      alternativa3d var currentNearClipping:Number;
      
      private var timeSum:int;
      
      private var timeCount:int;
      
      alternativa3d var globalMatrix:Matrix3D = new Matrix3D();
      
      private var timer:int;
      
      alternativa3d var context3dCachedPrograms:Object;
      
      private var graph:Bitmap;
      
      alternativa3d var transparentObjects:Vector.<Object3D> = new Vector.<Object3D>();
      
      public var shadowCaster:DirectionalLight;
      
      public var fpsUpdatePeriod:int = 10;
      
      private var _diagramVerticalMargin:Number = 2;
      
      alternativa3d var numTriangles:int;
      
      private var fpsUpdateCounter:int;
      
      private var previousPeriodTime:int;
      
      private var _diagram:Sprite = this.createDiagram();
      
      public var omniLights:Vector.<OmniLight>;
      
      public var sortTransparentObjects:Boolean = false;
      
      private var previousFrameTime:int;
      
      public var view:View;
      
      private var _diagramHorizontalMargin:Number = 2;
      
      public var directionalLights:Vector.<DirectionalLight>;
      
      private var trianglesTextField:TextField;
      
      alternativa3d var focalLength:Number;
      
      private var timerUpdateCounter:int;
      
      private var maxMemory:int;
      
      alternativa3d var projectionMatrixData:Vector.<Number> = new Vector.<Number>(16);
      
      public var fog:Fog;
      
      alternativa3d var currentFarClipping:Number;
      
      alternativa3d var numDirectionalLights:int;
      
      alternativa3d var numDraws:int;
      
      private var memoryTextField:TextField;
      
      public var fov:Number = 1.5707963267948966;
      
      public var timerUpdatePeriod:int = 10;
      
      private var _diagramAlign:String = "TR";
      
      private var drawsTextField:TextField;
      
      private var rect:Rectangle;
      
      alternativa3d var numTransparent:int = 0;
      
      public var window:Rectangle;
      
      private var fpsTextField:TextField;
      
      public function Camera3D(nearClipping:Number, farClipping:Number)
      {
         super();
         this.nearClipping = nearClipping;
         this.farClipping = farClipping;
      }
      
      private static function createPlaneMesh() : Mesh
      {
         var _loc1_:Mesh = new Mesh();
         var _loc2_:Geometry = new Geometry();
         _loc2_.addQuadFace(_loc2_.addVertex(-1,1,0,0,1),_loc2_.addVertex(1,1,0,1,1),_loc2_.addVertex(1,-1,0,1,0),_loc2_.addVertex(-1,-1,0,0,0));
         _loc1_.geometry = _loc2_;
         return _loc1_;
      }
      
      public function startTimer() : void
      {
         this.timer = getTimer();
      }
      
      public function projectGlobal(point:Vector3D) : Vector3D
      {
         if(this.view == null)
         {
            throw new Error("It is necessary to have view set.");
         }
         composeMatrix();
         var _loc2_:Object3D = this;
         while(_loc2_._parent != null)
         {
            _loc2_ = _loc2_._parent;
            _loc2_.composeMatrix();
            cameraMatrix.append(_loc2_.cameraMatrix);
         }
         cameraMatrix.invert();
         var _loc3_:Vector3D = cameraMatrix.transformVector(point);
         var _loc4_:Number = this.view._width * 0.5;
         var _loc5_:Number = this.view._height * 0.5;
         this.focalLength = Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_) / Math.tan(this.fov * 0.5);
         _loc3_.x = _loc3_.x * this.focalLength / _loc3_.z + _loc4_;
         _loc3_.y = _loc3_.y * this.focalLength / _loc3_.z + _loc5_;
         return _loc3_;
      }
      
      private function createDiagram() : Sprite
      {
         var diagram:Sprite = null;
         diagram = new Sprite();
         diagram.mouseEnabled = false;
         diagram.mouseChildren = false;
         diagram.addEventListener(Event.ADDED_TO_STAGE,function():void
         {
            fpsTextField = new TextField();
            fpsTextField.defaultTextFormat = new TextFormat("Tahoma",10,13421772);
            fpsTextField.autoSize = TextFieldAutoSize.LEFT;
            fpsTextField.text = "FPS:";
            fpsTextField.selectable = false;
            fpsTextField.x = -3;
            fpsTextField.y = -5;
            diagram.addChild(fpsTextField);
            fpsTextField = new TextField();
            fpsTextField.defaultTextFormat = new TextFormat("Tahoma",10,13421772);
            fpsTextField.autoSize = TextFieldAutoSize.RIGHT;
            fpsTextField.text = Number(diagram.stage.frameRate).toFixed(2);
            fpsTextField.selectable = false;
            fpsTextField.x = -3;
            fpsTextField.y = -5;
            fpsTextField.width = 85;
            diagram.addChild(fpsTextField);
            timerTextField = new TextField();
            timerTextField.defaultTextFormat = new TextFormat("Tahoma",10,26367);
            timerTextField.autoSize = TextFieldAutoSize.LEFT;
            timerTextField.text = "MS:";
            timerTextField.selectable = false;
            timerTextField.x = -3;
            timerTextField.y = 4;
            diagram.addChild(timerTextField);
            timerTextField = new TextField();
            timerTextField.defaultTextFormat = new TextFormat("Tahoma",10,26367);
            timerTextField.autoSize = TextFieldAutoSize.RIGHT;
            timerTextField.text = "";
            timerTextField.selectable = false;
            timerTextField.x = -3;
            timerTextField.y = 4;
            timerTextField.width = 85;
            diagram.addChild(timerTextField);
            memoryTextField = new TextField();
            memoryTextField.defaultTextFormat = new TextFormat("Tahoma",10,13421568);
            memoryTextField.autoSize = TextFieldAutoSize.LEFT;
            memoryTextField.text = "MEM:";
            memoryTextField.selectable = false;
            memoryTextField.x = -3;
            memoryTextField.y = 13;
            diagram.addChild(memoryTextField);
            memoryTextField = new TextField();
            memoryTextField.defaultTextFormat = new TextFormat("Tahoma",10,13421568);
            memoryTextField.autoSize = TextFieldAutoSize.RIGHT;
            memoryTextField.text = bytesToString(System.totalMemory);
            memoryTextField.selectable = false;
            memoryTextField.x = -3;
            memoryTextField.y = 13;
            memoryTextField.width = 85;
            diagram.addChild(memoryTextField);
            drawsTextField = new TextField();
            drawsTextField.defaultTextFormat = new TextFormat("Tahoma",10,52224);
            drawsTextField.autoSize = TextFieldAutoSize.LEFT;
            drawsTextField.text = "DRW:";
            drawsTextField.selectable = false;
            drawsTextField.x = -3;
            drawsTextField.y = 22;
            diagram.addChild(drawsTextField);
            drawsTextField = new TextField();
            drawsTextField.defaultTextFormat = new TextFormat("Tahoma",10,52224);
            drawsTextField.autoSize = TextFieldAutoSize.RIGHT;
            drawsTextField.text = "0";
            drawsTextField.selectable = false;
            drawsTextField.x = -3;
            drawsTextField.y = 22;
            drawsTextField.width = 72;
            diagram.addChild(drawsTextField);
            trianglesTextField = new TextField();
            trianglesTextField.defaultTextFormat = new TextFormat("Tahoma",10,16724736);
            trianglesTextField.autoSize = TextFieldAutoSize.LEFT;
            trianglesTextField.text = "TRI:";
            trianglesTextField.selectable = false;
            trianglesTextField.x = -3;
            trianglesTextField.y = 31;
            diagram.addChild(trianglesTextField);
            trianglesTextField = new TextField();
            trianglesTextField.defaultTextFormat = new TextFormat("Tahoma",10,16724736);
            trianglesTextField.autoSize = TextFieldAutoSize.RIGHT;
            trianglesTextField.text = "0";
            trianglesTextField.selectable = false;
            trianglesTextField.x = -3;
            trianglesTextField.y = 31;
            trianglesTextField.width = 72;
            diagram.addChild(trianglesTextField);
            graph = new Bitmap(new BitmapData(80,40,true,553648127));
            rect = new Rectangle(0,0,1,40);
            graph.x = 0;
            graph.y = 45;
            diagram.addChild(graph);
            previousPeriodTime = getTimer();
            previousFrameTime = previousPeriodTime;
            fpsUpdateCounter = 0;
            maxMemory = 0;
            timerUpdateCounter = 0;
            timeSum = 0;
            timeCount = 0;
            diagram.stage.addEventListener(Event.ENTER_FRAME,updateDiagram,false,-1000);
            diagram.stage.addEventListener(Event.RESIZE,resizeDiagram,false,-1000);
            resizeDiagram();
         });
         diagram.addEventListener(Event.REMOVED_FROM_STAGE,function():void
         {
            diagram.removeChild(fpsTextField);
            diagram.removeChild(memoryTextField);
            diagram.removeChild(drawsTextField);
            diagram.removeChild(trianglesTextField);
            diagram.removeChild(timerTextField);
            diagram.removeChild(graph);
            fpsTextField = null;
            memoryTextField = null;
            drawsTextField = null;
            trianglesTextField = null;
            timerTextField = null;
            graph.bitmapData.dispose();
            graph = null;
            rect = null;
            diagram.stage.removeEventListener(Event.ENTER_FRAME,updateDiagram);
            diagram.stage.removeEventListener(Event.RESIZE,resizeDiagram);
         });
         return diagram;
      }
      
      override public function clone() : Object3D
      {
         var _loc1_:Camera3D = new Camera3D(this.nearClipping,this.farClipping);
         _loc1_.cloneBaseProperties(this);
         _loc1_.fov = this.fov;
         _loc1_.nearClipping = this.nearClipping;
         _loc1_.farClipping = this.farClipping;
         return _loc1_;
      }
      
      public function stopTimer() : void
      {
         this.timeSum += getTimer() - this.timer;
         ++this.timeCount;
      }
      
      public function get diagramVerticalMargin() : Number
      {
         return this._diagramVerticalMargin;
      }
      
      private function resizeDiagram(e:Event = null) : void
      {
         var _loc2_:Point = null;
         if(this._diagram.stage != null)
         {
            _loc2_ = this._diagram.parent.globalToLocal(new Point());
            if(this._diagramAlign == StageAlign.TOP_LEFT || this._diagramAlign == StageAlign.LEFT || this._diagramAlign == StageAlign.BOTTOM_LEFT)
            {
               this._diagram.x = Math.round(_loc2_.x + this._diagramHorizontalMargin);
            }
            if(this._diagramAlign == StageAlign.TOP || this._diagramAlign == StageAlign.BOTTOM)
            {
               this._diagram.x = Math.round(_loc2_.x + this._diagram.stage.stageWidth / 2 - this.graph.width / 2);
            }
            if(this._diagramAlign == StageAlign.TOP_RIGHT || this._diagramAlign == StageAlign.RIGHT || this._diagramAlign == StageAlign.BOTTOM_RIGHT)
            {
               this._diagram.x = Math.round(_loc2_.x + this._diagram.stage.stageWidth - this._diagramHorizontalMargin - this.graph.width);
            }
            if(this._diagramAlign == StageAlign.TOP_LEFT || this._diagramAlign == StageAlign.TOP || this._diagramAlign == StageAlign.TOP_RIGHT)
            {
               this._diagram.y = Math.round(_loc2_.y + this._diagramVerticalMargin);
            }
            if(this._diagramAlign == StageAlign.LEFT || this._diagramAlign == StageAlign.RIGHT)
            {
               this._diagram.y = Math.round(_loc2_.y + this._diagram.stage.stageHeight / 2 - (this.graph.y + this.graph.height) / 2);
            }
            if(this._diagramAlign == StageAlign.BOTTOM_LEFT || this._diagramAlign == StageAlign.BOTTOM || this._diagramAlign == StageAlign.BOTTOM_RIGHT)
            {
               this._diagram.y = Math.round(_loc2_.y + this._diagram.stage.stageHeight - this._diagramVerticalMargin - this.graph.y - this.graph.height);
            }
         }
      }
      
      private function formatInt(num:int) : String
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(num < 1000)
         {
            return "" + num;
         }
         if(num < 1000000)
         {
            _loc2_ = num % 1000;
            if(_loc2_ < 10)
            {
               _loc3_ = "00" + _loc2_;
            }
            else if(_loc2_ < 100)
            {
               _loc3_ = "0" + _loc2_;
            }
            else
            {
               _loc3_ = "" + _loc2_;
            }
            return int(num / 1000) + " " + _loc3_;
         }
         _loc2_ = num % 1000000 / 1000;
         if(_loc2_ < 10)
         {
            _loc3_ = "00" + _loc2_;
         }
         else if(_loc2_ < 100)
         {
            _loc3_ = "0" + _loc2_;
         }
         else
         {
            _loc3_ = "" + _loc2_;
         }
         _loc2_ = num % 1000;
         if(_loc2_ < 10)
         {
            _loc3_ += " 00" + _loc2_;
         }
         else if(_loc2_ < 100)
         {
            _loc3_ += " 0" + _loc2_;
         }
         else
         {
            _loc3_ += " " + _loc2_;
         }
         return int(num / 1000000) + " " + _loc3_;
      }
      
      alternativa3d function drawMaterial(material:Material) : void
      {
         planeMesh.geometry.update(this.view._context3d);
         material.update(this.view._context3d);
         material.drawMesh(planeMesh,this);
      }
      
      public function render() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Object3D = null;
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:DirectionalLight = null;
         var _loc9_:OmniLight = null;
         var _loc10_:* = 0;
         this.numDraws = 0;
         this.numTriangles = 0;
         if(this.view != null && this.view._context3d != null)
         {
            this.context3dCachedPrograms = cachedContext3dCachedPrograms[this.view._context3d];
            if(this.context3dCachedPrograms == null)
            {
               this.context3dCachedPrograms = new Object();
               cachedContext3dCachedPrograms[this.view._context3d] = this.context3dCachedPrograms;
            }
            _loc1_ = this.view._width * 0.5;
            _loc2_ = this.view._height * 0.5;
            if(this.window != null)
            {
            }
            this.focalLength = Math.sqrt(_loc1_ * _loc1_ + _loc2_ * _loc2_) / Math.tan(this.fov * 0.5);
            if(this.window)
            {
               this.projectionMatrixData[0] = this.focalLength / _loc1_ * this.window.width / this.view._width;
               this.projectionMatrixData[5] = -this.focalLength / _loc2_ * this.window.height / this.view._height;
            }
            else
            {
               this.projectionMatrixData[0] = this.focalLength / _loc1_;
               this.projectionMatrixData[5] = -this.focalLength / _loc2_;
            }
            this.projectionMatrixData[10] = this.farClipping / (this.farClipping - this.nearClipping);
            this.projectionMatrixData[11] = 1;
            this.projectionMatrixData[14] = -this.nearClipping * this.farClipping / (this.farClipping - this.nearClipping);
            projectionMatrix.rawData = this.projectionMatrixData;
            composeMatrix();
            this.globalMatrix.identity();
            this.globalMatrix.append(cameraMatrix);
            _loc3_ = this;
            while(_loc3_._parent != null)
            {
               _loc3_ = _loc3_._parent;
               _loc3_.composeMatrix();
               this.globalMatrix.append(_loc3_.cameraMatrix);
            }
            _loc5_ = (this.view.backgroundColor >> 16) / 255;
            _loc6_ = (this.view.backgroundColor >> 8 & 0xFF) / 255;
            _loc7_ = (this.view.backgroundColor & 0xFF) / 255;
            this.view._context3d.clear(_loc5_,_loc6_,_loc7_,this.view.backgroundAlpha,1,0,this.view.clearMask);
            if(_loc3_ != this && _loc3_.visible)
            {
               this.numDirectionalLights = this.directionalLights == null ? 0 : int(this.directionalLights.length);
               if(this.numDirectionalLights > 0)
               {
                  for each(_loc8_ in this.directionalLights)
                  {
                     if(_loc8_ != this.shadowCaster)
                     {
                        _loc8_.calcLightMatrix(this,_loc3_);
                     }
                  }
               }
               if(this.omniLights != null)
               {
                  cameraMatrix.identity();
                  cameraMatrix.append(this.globalMatrix);
                  cameraMatrix.invert();
                  for each(_loc9_ in this.omniLights)
                  {
                     _loc9_.composeMatrix();
                     _loc3_ = _loc9_;
                     while(_loc3_._parent != null)
                     {
                        _loc3_ = _loc3_._parent;
                        _loc3_.composeMatrix();
                        _loc9_.cameraMatrix.append(_loc3_.cameraMatrix);
                     }
                     _loc9_.globalCoords[0] = 0;
                     _loc9_.globalCoords[1] = 0;
                     _loc9_.globalCoords[2] = 0;
                     _loc9_.cameraMatrix.transformVectors(_loc9_.globalCoords,_loc9_.globalCoords);
                     _loc9_.cameraMatrix.append(cameraMatrix);
                     _loc9_.cameraCoords[0] = 0;
                     _loc9_.cameraCoords[1] = 0;
                     _loc9_.cameraCoords[2] = 0;
                     _loc9_.cameraMatrix.transformVectors(_loc9_.cameraCoords,_loc9_.cameraCoords);
                  }
               }
               if(this.shadowCaster != null)
               {
                  _loc10_ = int(this.shadowCaster.numSplits - 1);
                  while(_loc10_ >= 0)
                  {
                     this.shadowCaster.update(this,_loc3_,this.view._context3d,_loc10_);
                     if(_loc10_ < this.shadowCaster.numSplits - 1)
                     {
                        this.view._context3d.clear(0,0,0,1,1,0,Context3DClearMask.DEPTH);
                     }
                     this.currentNearClipping = this.shadowCaster.currentSplitNear;
                     this.currentFarClipping = this.shadowCaster.currentSplitFar;
                     this.projectionMatrixData[10] = this.currentFarClipping / (this.currentFarClipping - this.currentNearClipping);
                     this.projectionMatrixData[14] = -this.currentNearClipping * this.currentFarClipping / (this.currentFarClipping - this.currentNearClipping);
                     projectionMatrix.rawData = this.projectionMatrixData;
                     cameraMatrix.identity();
                     cameraMatrix.append(this.globalMatrix);
                     cameraMatrix.invert();
                     _loc3_.composeMatrix();
                     _loc3_.cameraMatrix.append(cameraMatrix);
                     if(_loc3_.cullingInCamera(this,63) >= 0)
                     {
                        _loc3_.draw(this);
                        if(this.sortTransparentObjects && this.numTransparent > 1)
                        {
                           this.sortByDistance();
                        }
                        _loc4_ = 0;
                        while(_loc4_ < this.numTransparent)
                        {
                           this.transparentObjects[_loc4_].draw(this);
                           _loc4_++;
                        }
                        this.numTransparent = 0;
                        this.transparentObjects.length = 0;
                     }
                     _loc10_--;
                  }
               }
               else
               {
                  this.currentNearClipping = this.nearClipping;
                  this.currentFarClipping = this.farClipping;
                  cameraMatrix.identity();
                  cameraMatrix.append(this.globalMatrix);
                  cameraMatrix.invert();
                  _loc3_.composeMatrix();
                  _loc3_.cameraMatrix.append(cameraMatrix);
                  if(_loc3_.cullingInCamera(this,63) >= 0)
                  {
                     _loc3_.draw(this);
                     if(this.sortTransparentObjects && this.numTransparent > 1)
                     {
                        this.sortByDistance();
                     }
                     _loc4_ = 0;
                     while(_loc4_ < this.numTransparent)
                     {
                        this.transparentObjects[_loc4_].draw(this);
                        _loc4_++;
                     }
                     this.numTransparent = 0;
                     this.transparentObjects.length = 0;
                  }
               }
            }
            this.view._context3d.present();
         }
      }
      
      private function sortByDistance() : void
      {
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:Object3D = null;
         var _loc7_:* = 0;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc1_:Vector.<int> = new Vector.<int>();
         var _loc5_:int = 0;
         var _loc6_:int = this.numTransparent - 1;
         _loc1_[0] = _loc5_;
         _loc1_[1] = _loc6_;
         _loc7_ = 2;
         _loc2_ = 0;
         while(_loc2_ < this.numTransparent)
         {
            _loc4_ = this.transparentObjects[_loc2_];
            _loc4_.distance = _loc4_.cameraMatrix.position.z;
            _loc2_++;
         }
         while(_loc7_ > 0)
         {
            _loc6_ = _loc1_[--_loc7_];
            _loc5_ = _loc1_[--_loc7_];
            _loc3_ = _loc6_;
            _loc2_ = _loc5_;
            _loc4_ = this.transparentObjects[_loc6_ + _loc5_ >> 1];
            _loc9_ = _loc4_.distance;
            while(true)
            {
               _loc8_ = (this.transparentObjects[_loc2_] as Object3D).distance;
               if(_loc8_ <= _loc9_)
               {
                  while(true)
                  {
                     _loc10_ = (this.transparentObjects[_loc3_] as Object3D).distance;
                     if(_loc10_ >= _loc9_)
                     {
                        break;
                     }
                     _loc3_--;
                  }
                  if(_loc2_ <= _loc3_)
                  {
                     _loc4_ = this.transparentObjects[_loc2_];
                     var _loc11_:Number;
                     this.transparentObjects[_loc11_ = _loc2_++] = this.transparentObjects[_loc3_];
                     var _loc12_:Number;
                     this.transparentObjects[_loc12_ = _loc3_--] = _loc4_;
                  }
                  if(_loc2_ > _loc3_)
                  {
                     break;
                  }
               }
               else
               {
                  _loc2_++;
               }
            }
            if(_loc5_ < _loc3_)
            {
               _loc1_[_loc11_ = _loc7_++] = _loc5_;
               _loc1_[_loc12_ = _loc7_++] = _loc3_;
            }
            if(_loc2_ < _loc6_)
            {
               _loc1_[_loc11_ = _loc7_++] = _loc2_;
               _loc1_[_loc12_ = _loc7_++] = _loc6_;
            }
         }
      }
      
      public function set diagramHorizontalMargin(value:Number) : void
      {
         this._diagramHorizontalMargin = value;
         this.resizeDiagram();
      }
      
      public function renderToOmniShadowMap() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Object3D = null;
         if(this.view != null && this.view._context3d != null)
         {
            this.currentNearClipping = this.nearClipping;
            this.currentFarClipping = this.farClipping;
            _loc1_ = this.view._width * 0.5;
            _loc2_ = this.view._height * 0.5;
            this.focalLength = Math.sqrt(_loc1_ * _loc1_ + _loc2_ * _loc2_) / Math.tan(this.fov * 0.5);
            this.projectionMatrixData[0] = this.focalLength / _loc1_;
            this.projectionMatrixData[5] = -this.focalLength / _loc2_;
            this.projectionMatrixData[10] = this.farClipping / (this.farClipping - this.nearClipping);
            this.projectionMatrixData[11] = 1;
            this.projectionMatrixData[14] = -this.nearClipping * this.farClipping / (this.farClipping - this.nearClipping);
            projectionMatrix.rawData = this.projectionMatrixData;
            composeMatrix();
            this.globalMatrix.identity();
            this.globalMatrix.append(cameraMatrix);
            _loc3_ = this;
            while(_loc3_._parent != null)
            {
               _loc3_ = _loc3_._parent;
               _loc3_.composeMatrix();
               this.globalMatrix.append(_loc3_.cameraMatrix);
            }
            this.view._context3d.clear(1,0,0);
            if(_loc3_ != this && _loc3_.visible)
            {
               cameraMatrix.identity();
               cameraMatrix.append(this.globalMatrix);
               cameraMatrix.invert();
               _loc3_.composeMatrix();
               _loc3_.cameraMatrix.append(cameraMatrix);
               if(_loc3_.cullingInCamera(this,63) >= 0)
               {
                  _loc3_.drawToOmniShadowMap(this);
               }
            }
         }
      }
      
      public function get diagram() : DisplayObject
      {
         return this._diagram;
      }
      
      private function updateDiagram(e:Event) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         var _loc4_:int = getTimer();
         var _loc5_:int = this._diagram.stage.frameRate;
         if(++this.fpsUpdateCounter == this.fpsUpdatePeriod)
         {
            _loc2_ = 1000 * this.fpsUpdatePeriod / (_loc4_ - this.previousPeriodTime);
            if(_loc2_ > _loc5_)
            {
               _loc2_ = _loc5_;
            }
            _loc3_ = _loc2_ * 100 % 100;
            this.fpsTextField.text = int(_loc2_) + "." + (_loc3_ >= 10 ? _loc3_ : (_loc3_ > 0 ? "0" + _loc3_ : "00"));
            this.previousPeriodTime = _loc4_;
            this.fpsUpdateCounter = 0;
         }
         _loc2_ = 1000 / (_loc4_ - this.previousFrameTime);
         if(_loc2_ > _loc5_)
         {
            _loc2_ = _loc5_;
         }
         this.graph.bitmapData.scroll(1,0);
         this.graph.bitmapData.fillRect(this.rect,553648127);
         this.graph.bitmapData.setPixel32(0,40 * (1 - _loc2_ / _loc5_),4291611852);
         this.previousFrameTime = _loc4_;
         if(++this.timerUpdateCounter == this.timerUpdatePeriod)
         {
            if(this.timeCount > 0)
            {
               _loc2_ = this.timeSum / this.timeCount;
               _loc3_ = _loc2_ * 100 % 100;
               this.timerTextField.text = int(_loc2_) + "." + (_loc3_ >= 10 ? _loc3_ : (_loc3_ > 0 ? "0" + _loc3_ : "00"));
            }
            else
            {
               this.timerTextField.text = "";
            }
            this.timerUpdateCounter = 0;
            this.timeSum = 0;
            this.timeCount = 0;
         }
         var _loc6_:int = int(System.totalMemory);
         _loc2_ = _loc6_ / 1048576;
         _loc3_ = _loc2_ * 100 % 100;
         this.memoryTextField.text = int(_loc2_) + "." + (_loc3_ >= 10 ? _loc3_ : (_loc3_ > 0 ? "0" + _loc3_ : "00"));
         if(_loc6_ > this.maxMemory)
         {
            this.maxMemory = _loc6_;
         }
         this.graph.bitmapData.setPixel32(0,40 * (1 - _loc6_ / this.maxMemory),4291611648);
         this.drawsTextField.text = this.formatInt(this.numDraws);
         this.trianglesTextField.text = this.formatInt(this.numTriangles);
      }
      
      public function get diagramHorizontalMargin() : Number
      {
         return this._diagramHorizontalMargin;
      }
      
      public function set diagramAlign(value:String) : void
      {
         this._diagramAlign = value;
         this.resizeDiagram();
      }
      
      public function set diagramVerticalMargin(value:Number) : void
      {
         this._diagramVerticalMargin = value;
         this.resizeDiagram();
      }
      
      public function get diagramAlign() : String
      {
         return this._diagramAlign;
      }
      
      public function calculateRay(origin:Vector3D, direction:Vector3D, viewX:Number, viewY:Number) : void
      {
         if(this.view == null)
         {
            throw new Error("It is necessary to have view set.");
         }
         var _loc5_:Number = this.view._width * 0.5;
         var _loc6_:Number = this.view._height * 0.5;
         this.focalLength = Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_) / Math.tan(this.fov * 0.5);
         direction.x = viewX - _loc5_;
         direction.y = viewY - _loc6_;
         direction.z = this.focalLength;
         origin.x = direction.x * this.nearClipping / this.focalLength;
         origin.y = direction.y * this.nearClipping / this.focalLength;
         origin.z = this.nearClipping;
         composeMatrix();
         var _loc7_:Object3D = this;
         while(_loc7_._parent != null)
         {
            _loc7_ = _loc7_._parent;
            _loc7_.composeMatrix();
            cameraMatrix.append(_loc7_.cameraMatrix);
         }
         var _loc8_:Vector3D = cameraMatrix.transformVector(origin);
         var _loc9_:Vector3D = cameraMatrix.deltaTransformVector(direction);
         _loc9_.normalize();
         origin.x = _loc8_.x;
         origin.y = _loc8_.y;
         origin.z = _loc8_.z;
         direction.x = _loc9_.x;
         direction.y = _loc9_.y;
         direction.z = _loc9_.z;
      }
      
      private function bytesToString(bytes:int) : String
      {
         if(bytes < 1024)
         {
            return bytes + "b";
         }
         if(bytes < 10240)
         {
            return (bytes / 1024).toFixed(2) + "kb";
         }
         if(bytes < 102400)
         {
            return (bytes / 1024).toFixed(1) + "kb";
         }
         if(bytes < 1048576)
         {
            return (bytes >> 10) + "kb";
         }
         if(bytes < 10485760)
         {
            return (bytes / 1048576).toFixed(2);
         }
         if(bytes < 104857600)
         {
            return (bytes / 1048576).toFixed(1);
         }
         return String(bytes >> 20);
      }
   }
}

