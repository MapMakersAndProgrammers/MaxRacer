package alternativa.engine3d.core
{
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DClearMask;
   
   use namespace alternativa3d;
   
   public class View
   {
      
      alternativa3d var §_-OJ§:Context3D;
      
      private var §_-CA§:int = 0;
      
      alternativa3d var §_-Jx§:int;
      
      alternativa3d var §_-0V§:int;
      
      alternativa3d var §_-Ba§:int;
      
      public var §_-LK§:Number = 1;
      
      public var §_-Mx§:int = 0;
      
      public var §_-DO§:uint = Context3DClearMask.ALL;
      
      alternativa3d var §_-7w§:Object = new Object();
      
      public function View(param1:Context3D, param2:int, param3:int, param4:int = 0, param5:Boolean = true)
      {
         super();
         this.§_-OJ§ = param1;
         this.configureBackBuffer(param2,param3,param4,param5);
      }
      
      public function get §_-2m§() : Context3D
      {
         return this.§_-OJ§;
      }
      
      public function configureBackBuffer(param1:int, param2:int, param3:int, param4:Boolean = true) : void
      {
         this.§_-0V§ = param1;
         this.§_-Jx§ = param2;
         if(param1 < 50)
         {
            param1 = 50;
         }
         if(param2 < 50)
         {
            param2 = 50;
         }
         this.§_-OJ§.configureBackBuffer(param1,param2,param3,param4);
         this.§_-Ba§ = param3;
      }
      
      public function get §_-N§() : int
      {
         return this.§_-Ba§;
      }
      
      public function get width() : int
      {
         return this.§_-0V§;
      }
      
      public function get height() : int
      {
         return this.§_-Jx§;
      }
      
      public function §_-2d§(param1:int) : void
      {
         var _loc2_:int = param1;
         while(_loc2_ < this.§_-CA§)
         {
            this.§_-OJ§.setTextureAt(_loc2_,null);
            _loc2_++;
         }
         this.§_-CA§ = param1;
      }
   }
}

