package alternativa.physics
{
   import alternativa.math.Vector3;
   
   public class Contact
   {
      
      public var body1:Body;
      
      public var body2:Body;
      
      public var §_-8w§:Number;
      
      public var friction:Number;
      
      public var §_-4c§:Vector3 = new Vector3();
      
      public var §_-BR§:Vector.<ContactPoint>;
      
      public var §_-0Q§:int;
      
      public var §_-Ar§:Number = 0;
      
      public var §_-Jl§:Boolean;
      
      public var next:Contact;
      
      public var index:int;
      
      private const §_-5X§:int = 8;
      
      public function Contact(param1:int)
      {
         this.§_-BR§ = new Vector.<ContactPoint>(this.§_-5X§,true);
         super();
         this.index = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this.§_-5X§)
         {
            this.§_-BR§[_loc2_] = new ContactPoint();
            _loc2_++;
         }
      }
   }
}

