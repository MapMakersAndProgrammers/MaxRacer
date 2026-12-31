package alternativa.physics
{
   import alternativa.math.Matrix3;
   import alternativa.math.Vector3;
   
   public class PhysicsUtils
   {
      
      public function PhysicsUtils()
      {
         super();
      }
      
      public static function getBoxInvInertia(mass:Number, halfSize:Vector3, result:Matrix3) : void
      {
         if(mass <= 0)
         {
            throw new ArgumentError();
         }
         result.copy(Matrix3.ZERO);
         if(mass == Infinity)
         {
            return;
         }
         var _loc4_:Number = halfSize.x * halfSize.x;
         var _loc5_:Number = halfSize.y * halfSize.y;
         var _loc6_:Number = halfSize.z * halfSize.z;
         result.a = 3 / (mass * (_loc5_ + _loc6_));
         result.f = 3 / (mass * (_loc6_ + _loc4_));
         result.k = 3 / (mass * (_loc4_ + _loc5_));
      }
      
      public static function getCylinderInvInertia(mass:Number, r:Number, h:Number, result:Matrix3) : void
      {
         if(mass <= 0)
         {
            throw new ArgumentError();
         }
         result.copy(Matrix3.ZERO);
         if(mass == Infinity)
         {
            return;
         }
         result.a = result.f = 1 / (mass * (h * h / 12 + r * r / 4));
         result.k = 2 / (mass * r * r);
      }
   }
}

