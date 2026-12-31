package alternativa.engine3d.lights
{
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.core.View;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DTextureFormat;
   import flash.display3D.textures.CubeTexture;
   
   use namespace alternativa3d;
   
   public class OmniLight extends Light3D
   {
      
      public var strength:Number;
      
      public var color:int;
      
      alternativa3d var §_-LT§:Vector.<Number> = new Vector.<Number>(3);
      
      alternativa3d var cameraCoords:Vector.<Number> = new Vector.<Number>(3);
      
      alternativa3d var shadowMap:CubeTexture;
      
      alternativa3d var §_-Md§:Vector.<Camera3D> = new Vector.<Camera3D>();
      
      public var radius:Number;
      
      alternativa3d var §_-Gb§:int;
      
      public function OmniLight(color:int, radius:Number, strength:Number = 1)
      {
         super();
         this.color = color;
         this.radius = radius;
         this.strength = strength;
      }
      
      public function §_-Mq§(param1:Context3D, param2:int) : void
      {
         var _loc4_:Camera3D = null;
         this.§_-Gb§ = param2;
         this.shadowMap = param1.createCubeTexture(param2,Context3DTextureFormat.BGRA,true);
         var _loc3_:int = 0;
         while(_loc3_ < 6)
         {
            _loc4_ = new Camera3D(1,this.radius);
            _loc4_.fov = 1.910633237;
            _loc4_.view = new View(param1,param2,param2);
            this.§_-Md§[_loc3_] = _loc4_;
            addChild(_loc4_);
            _loc3_++;
         }
         this.§_-Md§[1].rotationY = -Math.PI / 2;
         this.§_-Md§[1].scaleY = -1;
         this.§_-Md§[0].rotationY = Math.PI / 2;
         this.§_-Md§[0].scaleY = -1;
         this.§_-Md§[3].rotationX = -Math.PI / 2;
         this.§_-Md§[3].rotationZ = Math.PI;
         this.§_-Md§[3].scaleX = -1;
         this.§_-Md§[2].rotationX = -Math.PI / 2;
         this.§_-Md§[2].scaleY = -1;
         this.§_-Md§[5].rotationX = Math.PI;
         this.§_-Md§[5].scaleX = -1;
         this.§_-Md§[4].rotationX = 0;
         this.§_-Md§[4].scaleY = -1;
      }
      
      override public function toString() : String
      {
         return "[OmniLight radius:" + this.radius + "]";
      }
      
      public function render(param1:Context3D) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < 6)
         {
            param1.setRenderToTexture(this.shadowMap,true,0,_loc2_);
            this.§_-Md§[_loc2_].renderToOmniShadowMap();
            _loc2_++;
         }
         param1.setRenderToBackBuffer();
      }
   }
}

