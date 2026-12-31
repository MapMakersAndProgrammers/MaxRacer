package alternativa.physics.collision
{
   import alternativa.physics.Body;
   import alternativa.math.Matrix4;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.types.BoundBox;
   
   public class CollisionPrimitive
   {
      
      public static const BOX:int = 1;
      
      public static const PLANE:int = 2;
      
      public static const SPHERE:int = 3;
      
      public static const RECT:int = 4;
      
      public static const TRIANGLE:int = 5;
      
      public var type:int;
      
      public var collisionGroup:int;
      
      public var postCollisionPredicate:ICollisionPredicate;
      
      public var body:Body;
      
      public var localTransform:Matrix4;
      
      public var transform:Matrix4 = new Matrix4();
      
      public var aabb:BoundBox = new BoundBox();
      
      public function CollisionPrimitive(param1:int, param2:int)
      {
         super();
         this.type = param1;
         this.collisionGroup = param2;
      }
      
      public function setBody(param1:Body, param2:Matrix4 = null) : void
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
               if(this.localTransform == null)
               {
                  this.localTransform = new Matrix4();
               }
               this.localTransform.copy(param2);
            }
            else
            {
               this.localTransform = null;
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
         this.collisionGroup = param1.collisionGroup;
         this.setBody(param1.body,param1.localTransform);
         this.aabb.copyFrom(param1.aabb);
         return this;
      }
      
      public function toString() : String
      {
         return "[CollisionPrimitive type=" + this.type + "]";
      }
      
      protected function createPrimitive() : CollisionPrimitive
      {
         return new CollisionPrimitive(this.type,this.collisionGroup);
      }
   }
}

