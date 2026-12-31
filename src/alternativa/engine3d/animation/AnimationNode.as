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
      
      alternativa3d function addNode(node:AnimationNode) : void
      {
         if(node._parent != null)
         {
            node._parent.removeNode(node);
         }
         node._parent = this;
         node.setController(this.controller);
      }
      
      alternativa3d function removeNode(node:AnimationNode) : void
      {
         node.setController(null);
         node._isActive = false;
         node._parent = null;
      }
      
      alternativa3d function update(elapsed:Number, weight:Number) : void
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
      
      alternativa3d function setController(value:AnimationController) : void
      {
         this.controller = value;
      }
   }
}

