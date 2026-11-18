package §_-KU§
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class §_-Kx§
   {
      
      alternativa3d var _parent:§_-Kx§;
      
      public var §_-9I§:Number = 1;
      
      alternativa3d var §_-29§:Boolean = false;
      
      alternativa3d var controller:§_-P1§;
      
      public function §_-Kx§()
      {
         super();
      }
      
      alternativa3d function §_-EX§(param1:§_-Kx§) : void
      {
         if(param1._parent != null)
         {
            param1._parent.§_-8h§(param1);
         }
         param1._parent = this;
         param1.setController(this.controller);
      }
      
      alternativa3d function §_-8h§(param1:§_-Kx§) : void
      {
         param1.setController(null);
         param1.§_-29§ = false;
         param1._parent = null;
      }
      
      alternativa3d function update(param1:Number, param2:Number) : void
      {
      }
      
      public function get parent() : §_-Kx§
      {
         return this._parent;
      }
      
      public function get §_-Ce§() : Boolean
      {
         return this.§_-29§ && this.controller != null;
      }
      
      alternativa3d function setController(param1:§_-P1§) : void
      {
         this.controller = param1;
      }
   }
}

