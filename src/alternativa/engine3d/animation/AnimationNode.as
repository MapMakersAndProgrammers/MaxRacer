package alternativa.engine3d.animation
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class AnimationNode
   {
      
      alternativa3d var _parent:AnimationNode;
      
      public var §_-9I§:Number = 1;
      
      alternativa3d var §_-29§:Boolean = false;
      
      alternativa3d var controller:AnimationController;
      
      public function AnimationNode()
      {
         super();
      }
      
      alternativa3d function §_-EX§(param1:AnimationNode) : void
      {
         if(param1._parent != null)
         {
            param1._parent.§_-8h§(param1);
         }
         param1._parent = this;
         param1.setController(this.controller);
      }
      
      alternativa3d function §_-8h§(param1:AnimationNode) : void
      {
         param1.setController(null);
         param1.§_-29§ = false;
         param1._parent = null;
      }
      
      alternativa3d function update(param1:Number, param2:Number) : void
      {
      }
      
      public function get parent() : AnimationNode
      {
         return this._parent;
      }
      
      public function get §_-Ce§() : Boolean
      {
         return this.§_-29§ && this.controller != null;
      }
      
      alternativa3d function setController(param1:AnimationController) : void
      {
         this.controller = param1;
      }
   }
}

