package alternativa.engine3d.animation.keys
{
   import alternativa.engine3d.alternativa3d;
   
   use namespace alternativa3d;
   
   public class NumberKey extends Keyframe
   {
      
      alternativa3d var _value:Number = 0;
      
      alternativa3d var next:NumberKey;
      
      public function NumberKey()
      {
         super();
      }
      
      override alternativa3d function get nextKeyFrame() : Keyframe
      {
         return this.next;
      }
      
      public function interpolate(a:NumberKey, b:NumberKey, c:Number) : void
      {
         this._value = (1 - c) * a._value + c * b._value;
      }
      
      override public function get value() : Object
      {
         return this._value;
      }
      
      override public function set value(v:Object) : void
      {
         this._value = Number(v);
      }
      
      override alternativa3d function set nextKeyFrame(value:Keyframe) : void
      {
         this.next = NumberKey(value);
      }
   }
}

