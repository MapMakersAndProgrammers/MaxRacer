package classes
{
   import alternativa.physics.collision.primitives.CollisionBox;
   import alternativa.physics.collision.primitives.CollisionRect;
   import alternativa.engine3d.primitives.Box;
   import alternativa.math.Matrix4;
   import alternativa.math.Vector3;
   import alternativa.engine3d.materials.CommonMaterial;
   import alternativa.engine3d.materials.Material;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.engine3d.loaders.ParserCollada;
   import alternativa.engine3d.loaders.ParserA3D;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.core.Vertex;
   import alternativa.engine3d.core.Face;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.core.View;
   import flash.display.BitmapData;
   import flash.display3D.textures.Texture;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   public class Map extends EventDispatcher
   {
      
      private static var debugMaterial:UnlitMaterial;
      
      private static var debugMaterial2:UnlitMaterial;
      
      [Embed(source="/_assets/BMP0.jpg")]
      private static const BMP0:Class;
      
      [Embed(source="/_assets/BMP0_alpha.jpg")]
      private static const BMP0_alpha:Class;
      
      [Embed(source="/_assets/BMP3.jpg")]
      private static const BMP3:Class;
      
      [Embed(source="/_assets/BMP3_alpha.jpg")]
      private static const BMP3_alpha:Class;
      
      [Embed(source="/_assets/15_classes.§_-9Q§.jpg")]
      private static const §_-3J§:Class;
      
      public var §_-06§:Object3DContainer = new Object3DContainer();
      
      private var §_-F§:String;
      
      private var §_-99§:String;
      
      private var §_-EK§:String;
      
      private var §_-KN§:ParserA3D;
      
      private var §_-4j§:String;
      
      private var view:View;
      
      private var §_-3p§:Dictionary;
      
      public var §_-CG§:Number = 0.05;
      
      private var info:InfoText;
      
      private var §_-OG§:LoaderContext;
      
      private var §_-59§:Vector.<String>;
      
      public var §_-NK§:Object3DContainer;
      
      private var counter:int;
      
      public var collisionPrimitives:Vector.<CollisionPrimitive>;
      
      public function Map(param1:View, param2:InfoText = null)
      {
         super();
         this.view = param1;
         this.info = param2;
         if(debugMaterial == null)
         {
            debugMaterial = new UnlitMaterial(param1,ResourceUtils.§_-M7§(param1,new BitmapData(2,2,false,16776960),true));
            debugMaterial2 = new UnlitMaterial(param1,ResourceUtils.§_-M7§(param1,new BitmapData(2,2,false,65535),true));
         }
      }
      
      private function §_-FI§(param1:Event) : void
      {
         var _loc3_:Material = null;
         var _loc4_:URLLoader = null;
         var _loc5_:String = null;
         var _loc6_:CommonMaterial = null;
         this.§_-KN§ = new ParserA3D(this.view.context3d);
         var _loc2_:ByteArray = param1.target.data;
         _loc2_.uncompress();
         this.§_-KN§.parseByteArray(_loc2_);
         _loc2_.clear();
         this.§_-3p§ = new Dictionary();
         this.§_-3p§[this.§_-F§ + "car_body_diffuse.atf"] = true;
         this.§_-3p§[this.§_-F§ + "car_body_alpha.atf"] = true;
         this.§_-3p§[this.§_-F§ + "car_body_specular.atf"] = true;
         this.§_-3p§[this.§_-F§ + "car_wheel_diffuse.atf"] = true;
         this.§_-3p§[this.§_-F§ + "car_wheel_specular.atf"] = true;
         this.§_-3p§[this.§_-F§ + "car_dropshadow.atf"] = true;
         this.§_-3p§[this.§_-F§ + "car_shadowmap1.atf"] = true;
         this.§_-3p§[this.§_-F§ + "car_shadowmap2.atf"] = true;
         this.§_-3p§[this.§_-F§ + "car_shadowmap3.atf"] = true;
         this.§_-3p§[this.§_-F§ + "car_shadowmap4.atf"] = true;
         this.§_-3p§[this.§_-F§ + "skybox_left.atf"] = true;
         this.§_-3p§[this.§_-F§ + "skybox_right.atf"] = true;
         this.§_-3p§[this.§_-F§ + "skybox_back.atf"] = true;
         this.§_-3p§[this.§_-F§ + "skybox_front.atf"] = true;
         this.§_-3p§[this.§_-F§ + "skybox_bottom.atf"] = true;
         this.§_-3p§[this.§_-F§ + "skybox_top.atf"] = true;
         for each(_loc3_ in this.§_-KN§.materials)
         {
            if(_loc3_ is CommonMaterial)
            {
               _loc6_ = _loc3_ as CommonMaterial;
               if(_loc6_.diffuseMapURL != null)
               {
                  _loc5_ = _loc6_.diffuseMapURL.substr(_loc6_.diffuseMapURL.lastIndexOf("/") + 1);
                  if(_loc5_.indexOf(".png") >= 0)
                  {
                     _loc6_.diffuseMapURL = this.§_-F§ + "add_" + _loc5_.split(".")[0] + ".atf";
                     _loc6_.opacityMapURL = this.§_-F§ + "add_" + _loc5_.split(".")[0] + "_alpha.atf";
                     this.§_-3p§[_loc6_.diffuseMapURL] = true;
                     this.§_-3p§[_loc6_.opacityMapURL] = true;
                  }
                  else
                  {
                     _loc6_.diffuseMapURL = this.§_-F§ + _loc5_.split(".")[0] + ".atf";
                     this.§_-3p§[_loc6_.diffuseMapURL] = true;
                  }
               }
               if(_loc6_.emissionMapURL != null)
               {
                  _loc5_ = _loc6_.emissionMapURL.substr(_loc6_.emissionMapURL.lastIndexOf("/") + 1);
                  _loc6_.emissionMapURL = this.§_-F§ + _loc5_.split(".")[0] + ".atf";
                  this.§_-3p§[_loc6_.emissionMapURL] = true;
               }
               if(_loc6_.specularMapURL != null)
               {
                  _loc5_ = _loc6_.specularMapURL.substr(_loc6_.specularMapURL.lastIndexOf("/") + 1);
                  _loc6_.specularMapURL = this.§_-F§ + _loc5_.split(".")[0] + ".atf";
                  this.§_-3p§[_loc6_.specularMapURL] = true;
               }
            }
         }
         this.§_-CG§ = 0.1;
         _loc4_ = new URLLoader();
         _loc4_.dataFormat = URLLoaderDataFormat.TEXT;
         _loc4_.addEventListener(Event.COMPLETE,this.§_-OB§);
         _loc4_.addEventListener(IOErrorEvent.IO_ERROR,this.§_-OB§);
         _loc4_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.§_-OB§);
         _loc4_.load(new URLRequest(this.§_-EK§ + this.§_-99§));
      }
      
      private function §_-2i§(param1:Mesh, param2:Vector.<CollisionPrimitive>) : void
      {
         var _loc3_:Face = null;
         var _loc4_:Vertex = null;
         var _loc5_:Vertex = null;
         var _loc6_:Vertex = null;
         var _loc7_:Vector3 = null;
         var _loc8_:Vector3 = null;
         var _loc9_:Vector3 = null;
         var _loc10_:Vector3 = null;
         var _loc11_:CollisionRect = null;
         var _loc12_:Matrix4 = null;
         var _loc13_:Matrix4 = null;
         var _loc14_:Mesh = null;
         var _loc15_:Vector3 = null;
         param1.geometry.weldVertices(0.1,Number.MAX_VALUE);
         param1.geometry.weldFaces(0.1,Number.MAX_VALUE,0.1);
         for each(_loc3_ in param1.geometry.faces)
         {
            if(_loc3_.vertices.length != 4)
            {
               trace("!!! face is not quad");
            }
            else
            {
               _loc4_ = _loc3_.vertices[0];
               _loc5_ = _loc3_.vertices[1];
               _loc6_ = _loc3_.vertices[3];
               _loc7_ = new Vector3(_loc5_.x - _loc4_.x,_loc5_.y - _loc4_.y,_loc5_.z - _loc4_.z);
               _loc8_ = new Vector3(_loc6_.x - _loc4_.x,_loc6_.y - _loc4_.y,_loc6_.z - _loc4_.z);
               _loc9_ = new Vector3().cross2(_loc7_,_loc8_);
               _loc10_ = new Vector3(_loc7_.length() / 2,_loc8_.length() / 2,0);
               _loc11_ = new CollisionRect(_loc10_,1);
               _loc7_.normalize();
               _loc8_.normalize();
               _loc9_.normalize();
               _loc12_ = new Matrix4();
               _loc12_.setAxes(_loc7_,_loc8_,_loc9_,Vector3.ZERO);
               _loc7_.scale(_loc10_.x);
               _loc8_.scale(_loc10_.y);
               _loc12_.setPositionXYZ(_loc4_.x + _loc7_.x + _loc8_.x,_loc4_.y + _loc7_.y + _loc8_.y,_loc4_.z + _loc7_.z + _loc8_.z);
               _loc13_ = new Matrix4();
               _loc13_.setRotationMatrix(param1.rotationX,param1.rotationY,param1.rotationZ);
               _loc13_.setPositionXYZ(param1.x,param1.y,param1.z);
               _loc12_.append(_loc13_);
               _loc11_.transform.copy(_loc12_);
               param2.push(_loc11_);
               _loc14_ = new Mesh();
               _loc14_.material = debugMaterial2;
               _loc14_.geometry = new Geometry();
               _loc14_.geometry.addVerticesAndFaces(Vector.<Number>([-_loc10_.x,_loc10_.y,0,-_loc10_.x,-_loc10_.y,0,_loc10_.x,-_loc10_.y,0,_loc10_.x,_loc10_.y,0]),Vector.<Number>([0,0,0,1,1,1,1,0]),Vector.<uint>([0,1,2,0,2,3]));
               _loc15_ = new Vector3();
               _loc12_.getEulerAngles(_loc15_);
               _loc14_.rotationX = _loc15_.x;
               _loc14_.rotationY = _loc15_.y;
               _loc14_.rotationZ = _loc15_.z;
               _loc14_.x = _loc12_.d;
               _loc14_.y = _loc12_.h;
               _loc14_.z = _loc12_.l;
               this.§_-NK§.addChild(_loc14_);
            }
         }
      }
      
      private function §_-Gg§(param1:Mesh) : CollisionBox
      {
         param1.calculateBounds();
         var _loc2_:Vector3 = new Vector3((param1.boundMaxX - param1.boundMinX) / 2,(param1.boundMaxY - param1.boundMinY) / 2,(param1.boundMaxZ - param1.boundMinZ) / 2);
         var _loc3_:CollisionBox = new CollisionBox(_loc2_,1);
         var _loc4_:Matrix3D = new Matrix3D();
         _loc4_.appendTranslation(param1.boundMinX + _loc2_.x,param1.boundMinY + _loc2_.y,param1.boundMinZ + _loc2_.z);
         _loc4_.appendRotation(param1.rotationX * 180 / Math.PI,Vector3D.X_AXIS);
         _loc4_.appendRotation(param1.rotationY * 180 / Math.PI,Vector3D.Y_AXIS);
         _loc4_.appendRotation(param1.rotationZ * 180 / Math.PI,Vector3D.Z_AXIS);
         _loc4_.appendTranslation(param1.x,param1.y,param1.z);
         var _loc5_:Vector.<Number> = _loc4_.rawData;
         var _loc6_:Matrix4 = new Matrix4();
         _loc6_.a = _loc5_[0];
         _loc6_.b = _loc5_[4];
         _loc6_.c = _loc5_[8];
         _loc6_.d = _loc5_[12];
         _loc6_.e = _loc5_[1];
         _loc6_.f = _loc5_[5];
         _loc6_.g = _loc5_[9];
         _loc6_.h = _loc5_[13];
         _loc6_.i = _loc5_[2];
         _loc6_.j = _loc5_[6];
         _loc6_.k = _loc5_[10];
         _loc6_.l = _loc5_[14];
         _loc3_.transform.copy(_loc6_);
         var _loc7_:Mesh = new Box(_loc2_.x * 2,_loc2_.y * 2,_loc2_.z * 2,1,1,1,false,false,debugMaterial);
         _loc7_.matrix = _loc4_;
         this.§_-NK§.addChild(_loc7_);
         return _loc3_;
      }
      
      public function load(param1:String, param2:String, param3:String, param4:String, param5:LoaderContext = null) : void
      {
         this.§_-EK§ = param1;
         this.§_-F§ = param2;
         this.§_-4j§ = param3;
         this.§_-99§ = param4;
         this.§_-OG§ = param5;
         this.§_-KN§ = null;
         var _loc6_:URLLoader = new URLLoader();
         _loc6_.dataFormat = URLLoaderDataFormat.BINARY;
         _loc6_.addEventListener(Event.COMPLETE,this.§_-FI§);
         _loc6_.load(new URLRequest(param1 + param3));
      }
      
      private function §_-OB§(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:ParserCollada = null;
         var _loc4_:Object3D = null;
         if(!(param1 is ErrorEvent))
         {
            _loc3_ = new ParserCollada();
            _loc3_.parse(XML(param1.target.data));
            for each(_loc4_ in _loc3_.objects)
            {
               this.§_-KN§.objects.push(_loc4_);
            }
         }
         this.§_-59§ = new Vector.<String>();
         for(_loc2_ in this.§_-3p§)
         {
            this.§_-59§.push(_loc2_);
         }
         this.counter = 0;
         this.§_-Gr§();
      }
      
      private function §_-Gr§(param1:Event = null) : void
      {
         var _loc2_:Texture = null;
         var _loc3_:BitmapData = null;
         var _loc4_:URLLoader = null;
         this.§_-CG§ = 0.1 + 0.9 * this.counter / this.§_-59§.length;
         if(param1 != null && !(param1 is ErrorEvent))
         {
            _loc2_ = ResourceUtils.§_-9t§(this.view,param1.target.data,true);
            this.§_-3p§[this.§_-59§[this.counter - 1]] = _loc2_;
            switch(this.§_-59§[this.counter - 1])
            {
               case this.§_-F§ + "car_body_diffuse.atf":
                  Car.§_-AK§ = _loc2_;
                  break;
               case this.§_-F§ + "car_body_alpha.atf":
                  Car.§_-5f§ = _loc2_;
                  break;
               case this.§_-F§ + "car_body_specular.atf":
                  Car.§_-6d§ = _loc2_;
                  break;
               case this.§_-F§ + "car_wheel_diffuse.atf":
                  Car.§_-CM§ = _loc2_;
                  break;
               case this.§_-F§ + "car_wheel_specular.atf":
                  Car.§_-Dp§ = _loc2_;
                  break;
               case this.§_-F§ + "car_dropshadow.atf":
                  CarShadowMaterial.§_-9A§ = _loc2_;
                  break;
               case this.§_-F§ + "car_shadowmap1.atf":
                  CarMaterial.shadowMap3D1 = _loc2_;
                  break;
               case this.§_-F§ + "car_shadowmap2.atf":
                  CarMaterial.shadowMap3D2 = _loc2_;
                  break;
               case this.§_-F§ + "car_shadowmap3.atf":
                  CarMaterial.shadowMap3D3 = _loc2_;
                  break;
               case this.§_-F§ + "car_shadowmap4.atf":
                  CarMaterial.shadowMap3D4 = _loc2_;
                  break;
               case this.§_-F§ + "skybox_left.atf":
                  SkyBox.§_-GZ§ = _loc2_;
                  break;
               case this.§_-F§ + "skybox_right.atf":
                  SkyBox.§_-B8§ = _loc2_;
                  break;
               case this.§_-F§ + "skybox_back.atf":
                  SkyBox.§_-6O§ = _loc2_;
                  break;
               case this.§_-F§ + "skybox_front.atf":
                  SkyBox.§_-NA§ = _loc2_;
                  break;
               case this.§_-F§ + "skybox_bottom.atf":
                  SkyBox.§_-9R§ = _loc2_;
                  break;
               case this.§_-F§ + "skybox_top.atf":
                  SkyBox.§_-4n§ = _loc2_;
            }
         }
         else if(param1 is ErrorEvent)
         {
            _loc3_ = null;
            switch(this.§_-59§[this.counter - 1])
            {
               case this.§_-F§ + "add_sc_texture0.atf":
                  _loc3_ = new BMP0().bitmapData;
                  break;
               case this.§_-F§ + "add_sc_texture0_alpha.atf":
                  _loc3_ = new BMP0_alpha().bitmapData;
                  break;
               case this.§_-F§ + "add_sc_texture3.atf":
                  _loc3_ = new BMP3().bitmapData;
                  break;
               case this.§_-F§ + "add_sc_texture3_alpha.atf":
                  _loc3_ = new BMP3_alpha().bitmapData;
                  break;
               case this.§_-F§ + "sign_maxracer01.atf":
                  _loc3_ = new §_-3J§().bitmapData;
            }
            if(_loc3_ != null)
            {
               if(this.§_-F§.indexOf("medium/") >= 0)
               {
                  _loc3_ = ResourceUtils.§_-KF§(_loc3_,true);
               }
               else if(this.§_-F§.indexOf("low/") >= 0)
               {
                  _loc3_ = ResourceUtils.§_-KF§(_loc3_,true);
               }
               this.§_-3p§[this.§_-59§[this.counter - 1]] = ResourceUtils.§_-M7§(this.view,_loc3_,true);
            }
            if(this.info != null)
            {
               this.info.§_-A2§("Missing: " + this.§_-59§[this.counter - 1]);
            }
         }
         if(this.counter < this.§_-59§.length)
         {
            _loc4_ = new URLLoader();
            _loc4_.dataFormat = URLLoaderDataFormat.BINARY;
            _loc4_.addEventListener(Event.COMPLETE,this.§_-Gr§);
            _loc4_.addEventListener(IOErrorEvent.DISK_ERROR,this.§_-Gr§);
            _loc4_.addEventListener(IOErrorEvent.IO_ERROR,this.§_-Gr§);
            _loc4_.addEventListener(IOErrorEvent.NETWORK_ERROR,this.§_-Gr§);
            _loc4_.addEventListener(IOErrorEvent.VERIFY_ERROR,this.§_-Gr§);
            _loc4_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.§_-Gr§);
            _loc4_.load(new URLRequest(this.§_-59§[this.counter++]));
         }
         else
         {
            this.§_-MK§();
         }
      }
      
      private function §_-MK§() : void
      {
         var _loc2_:Texture = null;
         var _loc3_:Texture = null;
         var _loc4_:CommonMaterial = null;
         var _loc5_:Object3D = null;
         var _loc6_:Texture = null;
         var _loc7_:Texture = null;
         var _loc8_:Texture = null;
         var _loc9_:Texture = null;
         var _loc10_:Mesh = null;
         var _loc11_:MapAlphaMaterial = null;
         var _loc12_:Mesh = null;
         var _loc1_:Dictionary = new Dictionary();
         for each(_loc4_ in this.§_-KN§.materials)
         {
            _loc6_ = this.§_-3p§[_loc4_.diffuseMapURL] as Texture;
            if(_loc6_ == null)
            {
               if(_loc2_ == null)
               {
                  _loc2_ = ResourceUtils.§_-M7§(this.view,new BitmapData(1,1,false,16711935),true);
               }
               _loc6_ = _loc2_;
            }
            _loc7_ = this.§_-3p§[_loc4_.emissionMapURL] as Texture;
            if(_loc7_ == null)
            {
               if(_loc3_ == null)
               {
                  _loc3_ = ResourceUtils.§_-M7§(this.view,new BitmapData(1,1,false,8355711),true);
               }
               _loc7_ = _loc3_;
            }
            _loc8_ = this.§_-3p§[_loc4_.specularMapURL] as Texture;
            _loc9_ = this.§_-3p§[_loc4_.opacityMapURL] as Texture;
            if(_loc9_ != null)
            {
               _loc1_[_loc4_] = new MapAlphaMaterial(this.view,_loc6_,_loc9_,_loc7_,false,0.9);
            }
            else
            {
               _loc1_[_loc4_] = new MapMaterial(this.view,_loc6_,_loc7_,_loc8_);
            }
         }
         this.§_-3p§ = null;
         this.§_-59§ = null;
         this.§_-06§ = new Object3DContainer();
         this.§_-NK§ = new Object3DContainer();
         this.collisionPrimitives = new Vector.<CollisionPrimitive>();
         for each(_loc5_ in this.§_-KN§.objects)
         {
            _loc10_ = _loc5_ as Mesh;
            if(_loc10_ != null)
            {
               if(_loc10_.name.toLowerCase().indexOf("box") >= 0)
               {
                  this.collisionPrimitives.push(this.§_-Gg§(_loc10_));
               }
               else if(_loc10_.name.toLowerCase().indexOf("plane") >= 0)
               {
                  this.§_-2i§(_loc10_,this.collisionPrimitives);
               }
               else
               {
                  _loc10_.material = _loc1_[_loc10_.material];
                  this.§_-06§.addChild(_loc10_);
                  if(_loc10_.material is MapAlphaMaterial)
                  {
                     _loc11_ = _loc10_.material as MapAlphaMaterial;
                     _loc12_ = _loc10_.clone() as Mesh;
                     _loc12_.material = new MapAlphaMaterial(this.view,_loc11_.§ in§,_loc11_.§_-D§,_loc11_.§_-6P§,!_loc11_.transparent,_loc11_.threshold);
                     this.§_-06§.addChild(_loc12_);
                  }
               }
            }
         }
         this.§_-KN§ = null;
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

