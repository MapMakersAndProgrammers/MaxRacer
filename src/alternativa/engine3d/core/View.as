package alternativa.engine3d.core
{
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DClearMask;
   
   use namespace alternativa3d;
   
   public class View
   {
      
      alternativa3d var _context3d:Context3D;
      
      private var numUsedTextures:int = 0;
      
      alternativa3d var _height:int;
      
      alternativa3d var _width:int;
      
      alternativa3d var _antiAlias:int;
      
      public var backgroundAlpha:Number = 1;
      
      public var backgroundColor:int = 0;
      
      public var clearMask:uint = Context3DClearMask.ALL;
      
      alternativa3d var cachedPrograms:Object = new Object();
      
      public function View(param1:Context3D, param2:int, param3:int, param4:int = 0, param5:Boolean = true)
      {
         super();
         this._context3d = param1;
         this.configureBackBuffer(param2,param3,param4,param5);
      }
      
      public function get context3d() : Context3D
      {
         return this._context3d;
      }
      
      public function configureBackBuffer(param1:int, param2:int, param3:int, param4:Boolean = true) : void
      {
         this._width = param1;
         this._height = param2;
         if(param1 < 50)
         {
            param1 = 50;
         }
         if(param2 < 50)
         {
            param2 = 50;
         }
         this._context3d.configureBackBuffer(param1,param2,param3,param4);
         this._antiAlias = param3;
      }
      
      public function get antiAlias() : int
      {
         return this._antiAlias;
      }
      
      public function get width() : int
      {
         return this._width;
      }
      
      public function get height() : int
      {
         return this._height;
      }
      
      public function clearUnusedTextures(param1:int) : void
      {
         var _loc2_:int = param1;
         while(_loc2_ < this.numUsedTextures)
         {
            this._context3d.setTextureAt(_loc2_,null);
            _loc2_++;
         }
         this.numUsedTextures = param1;
      }
   }
}

