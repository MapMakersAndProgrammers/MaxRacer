package alternativa.engine3d.animation
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class AnimationNode
   {
      
      alternativa3d var _parent:AnimationNode;
      
      public var speed:Number = 1;
      
      alternativa3d var _isActive:Boolean = false;
      
      alternativa3d var controller:AnimationController;
      
      public function AnimationNode()
      {
         super();
      }
      
      alternativa3d function addNode(param1:AnimationNode) : void
      {
         if(param1._parent != null)
         {
            param1._parent.removeNode(param1);
         }
         param1._parent = this;
         param1.setController(this.controller);
      }
      
      alternativa3d function removeNode(param1:AnimationNode) : void
      {
         param1.setController(null);
         param1._isActive = false;
         param1._parent = null;
      }
      
      alternativa3d function update(param1:Number, param2:Number) : void
      {
      }
      
      public function get parent() : AnimationNode
      {
         return this._parent;
      }
      
      public function get isActive() : Boolean
      {
         return this._isActive && this.controller != null;
      }
      
      alternativa3d function setController(param1:AnimationController) : void
      {
         this.controller = param1;
      }
   }
}

