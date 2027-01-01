package classes
{
   public class SuspensionParams
   {
      
      public static var defaultParams:SuspensionParams = new SuspensionParams();
      
      public var forceOffset:Number = 0;
      
      public var damping:Number = 2000;
      
      public var friction:Number = 2;
      
      public var rayLength:Number = 1.5;
      
      public var frictionVelocityThreshold:Number = 5;
      
      public var rollingFriction:Number = 0.1;
      
      public var restLength:Number = 1;
      
      public function SuspensionParams()
      {
         super();
      }
   }
}

