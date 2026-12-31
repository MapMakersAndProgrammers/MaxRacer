package alternativa.engine3d.animation.keys
{
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Matrix3D;
   import flash.geom.Orientation3D;
   import flash.geom.Vector3D;
   
   use namespace alternativa3d;
   
   public class TransformKey extends Keyframe
   {
      
      alternativa3d var rotation:Vector3D = new Vector3D(0,0,0,1);
      
      alternativa3d var scaleX:Number = 1;
      
      alternativa3d var scaleY:Number = 1;
      
      alternativa3d var next:TransformKey;
      
      alternativa3d var scaleZ:Number = 1;
      
      alternativa3d var x:Number = 0;
      
      alternativa3d var y:Number = 0;
      
      alternativa3d var z:Number = 0;
      
      public function TransformKey()
      {
         super();
      }
      
      public function interpolate(a:TransformKey, b:TransformKey, c:Number) : void
      {
         var _loc4_:Number = 1 - c;
         this.x = _loc4_ * a.x + c * b.x;
         this.y = _loc4_ * a.y + c * b.y;
         this.z = _loc4_ * a.z + c * b.z;
         this.slerp(a.rotation,b.rotation,c,this.rotation);
         this.scaleX = _loc4_ * a.scaleX + c * b.scaleX;
         this.scaleY = _loc4_ * a.scaleY + c * b.scaleY;
         this.scaleZ = _loc4_ * a.scaleZ + c * b.scaleZ;
      }
      
      override alternativa3d function set nextKeyFrame(value:Keyframe) : void
      {
         this.next = TransformKey(value);
      }
      
      override alternativa3d function get nextKeyFrame() : Keyframe
      {
         return this.next;
      }
      
      override public function set value(v:Object) : void
      {
         var _loc2_:Matrix3D = Matrix3D(v);
         var _loc3_:Vector.<Vector3D> = _loc2_.decompose(Orientation3D.QUATERNION);
         this.x = _loc3_[0].x;
         this.y = _loc3_[0].y;
         this.z = _loc3_[0].z;
         this.rotation = _loc3_[1];
         this.scaleX = _loc3_[2].x;
         this.scaleY = _loc3_[2].y;
         this.scaleZ = _loc3_[2].z;
      }
      
      private function slerp(a:Vector3D, b:Vector3D, t:Number, result:Vector3D) : void
      {
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc5_:Number = 1;
         var _loc6_:Number = a.w * b.w + a.x * b.x + a.y * b.y + a.z * b.z;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
            _loc5_ = -1;
         }
         if(1 - _loc6_ < 0.001)
         {
            _loc7_ = 1 - t;
            _loc8_ = t * _loc5_;
            result.w = a.w * _loc7_ + b.w * _loc8_;
            result.x = a.x * _loc7_ + b.x * _loc8_;
            result.y = a.y * _loc7_ + b.y * _loc8_;
            result.z = a.z * _loc7_ + b.z * _loc8_;
            _loc9_ = result.w * result.w + result.x * result.x + result.y * result.y + result.z * result.z;
            if(_loc9_ == 0)
            {
               result.w = 1;
            }
            else
            {
               result.scaleBy(1 / Math.sqrt(_loc9_));
            }
         }
         else
         {
            _loc10_ = Math.acos(_loc6_);
            _loc11_ = Math.sin(_loc10_);
            _loc12_ = Math.sin((1 - t) * _loc10_) / _loc11_;
            _loc13_ = Math.sin(t * _loc10_) / _loc11_ * _loc5_;
            result.w = a.w * _loc12_ + b.w * _loc13_;
            result.x = a.x * _loc12_ + b.x * _loc13_;
            result.y = a.y * _loc12_ + b.y * _loc13_;
            result.z = a.z * _loc12_ + b.z * _loc13_;
         }
      }
      
      override public function get value() : Object
      {
         var _loc1_:Matrix3D = new Matrix3D();
         _loc1_.recompose(Vector.<Vector3D>([new Vector3D(this.x,this.y,this.z),this.rotation,new Vector3D(this.scaleX,this.scaleY,this.scaleZ)]),Orientation3D.QUATERNION);
         return _loc1_;
      }
   }
}

