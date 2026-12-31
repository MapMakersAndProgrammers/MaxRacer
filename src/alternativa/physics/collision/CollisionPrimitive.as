package alternativa.physics.collision
{
   import alternativa.physics.Body;
   import alternativa.math.Matrix4;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionPrimitive
   {
      
      public static const §_-9U§:int = 1;
      
      public static const §_-98§:int = 2;
      
      public static const §_-J4§:int = 3;
      
      public static const §_-4v§:int = 4;
      
      public static const §_-Cj§:int = 5;
      
      public var type:int;
      
      public var §_-5J§:int;
      
      public var postCollisionPredicate:ICollisionPredicate;
      
      public var body:Body;
      
      public var §_-9q§:Matrix4;
      
      public var transform:Matrix4 = new Matrix4();
      
      public var aabb:BoundBox = new BoundBox();
      
      public function CollisionPrimitive(param1:int, param2:int)
      {
         super();
         this.type = param1;
         this.§_-5J§ = param2;
      }
      
      public function §_-Ca§(param1:Body, param2:Matrix4 = null) : void
      {
         if(this.body == param1)
         {
            return;
         }
         this.body = param1;
         if(param1 != null)
         {
            if(param2 != null)
            {
               if(this.§_-9q§ == null)
               {
                  this.§_-9q§ = new Matrix4();
               }
               this.§_-9q§.copy(param2);
            }
            else
            {
               this.§_-9q§ = null;
            }
         }
      }
      
      public function calculateAABB() : BoundBox
      {
         return this.aabb;
      }
      
      public function raycast(param1:Vector3, param2:Vector3, param3:Number, param4:Vector3) : Number
      {
         return -1;
      }
      
      public function clone() : CollisionPrimitive
      {
         var _loc1_:CollisionPrimitive = this.createPrimitive();
         return _loc1_.copyFrom(this);
      }
      
      public function copyFrom(param1:CollisionPrimitive) : CollisionPrimitive
      {
         if(param1 == null)
         {
            throw new ArgumentError("Parameter source cannot be null");
         }
         this.type = param1.type;
         this.transform.copy(param1.transform);
         this.§_-5J§ = param1.§_-5J§;
         this.§_-Ca§(param1.body,param1.§_-9q§);
         this.aabb.copyFrom(param1.aabb);
         return this;
      }
      
      public function toString() : String
      {
         return "[CollisionPrimitive type=" + this.type + "]";
      }
      
      protected function createPrimitive() : CollisionPrimitive
      {
         return new CollisionPrimitive(this.type,this.§_-5J§);
      }
   }
}

