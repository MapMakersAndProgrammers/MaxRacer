package alternativa.physics
{
   import alternativa.math.Vector3;
   
   public class ContactPoint
   {
      
      public var pos:Vector3 = new Vector3();
      
      public var penetration:Number;
      
      public var feature1:int;
      
      public var feature2:int;
      
      public var normalVel:Number;
      
      public var minSepVel:Number;
      
      public var velByUnitImpulseN:Number;
      
      public var angularInertia1:Number;
      
      public var angularInertia2:Number;
      
      public var r1:Vector3 = new Vector3();
      
      public var r2:Vector3 = new Vector3();
      
      public var accumImpulseN:Number;
      
      public var satisfied:Boolean;
      
      public function ContactPoint()
      {
         super();
      }
      
      public function copyFrom(param1:ContactPoint) : void
      {
         this.pos.copy(param1.pos);
         this.penetration = param1.penetration;
         this.feature1 = param1.feature1;
         this.feature2 = param1.feature2;
         this.r1.copy(param1.r1);
         this.r2.copy(param1.r2);
      }
   }
}

