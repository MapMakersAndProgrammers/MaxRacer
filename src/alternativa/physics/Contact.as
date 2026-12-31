package alternativa.physics
{
   import alternativa.math.Vector3;
   
   public class Contact
   {
      
      public var body1:Body;
      
      public var body2:Body;
      
      public var restitution:Number;
      
      public var friction:Number;
      
      public var normal:Vector3 = new Vector3();
      
      public var points:Vector.<ContactPoint>;
      
      public var pcount:int;
      
      public var maxPenetration:Number = 0;
      
      public var satisfied:Boolean;
      
      public var next:Contact;
      
      public var index:int;
      
      private const MAX_POINTS:int = 8;
      
      public function Contact(param1:int)
      {
         this.points = new Vector.<ContactPoint>(this.MAX_POINTS,true);
         super();
         this.index = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this.MAX_POINTS)
         {
            this.points[_loc2_] = new ContactPoint();
            _loc2_++;
         }
      }
   }
}

