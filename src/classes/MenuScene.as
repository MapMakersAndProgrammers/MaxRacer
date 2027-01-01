package classes
{
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.core.View;
   
   public class MenuScene extends Object3DContainer
   {
      
      [Embed(source="/_assets/35_classes.§_-9k§.png")]
      private static const ROAD:Class;
      
      private var reflectionCar:Car;
      
      private var road:Mesh;
      
      private var roadTileLength:Number;
      
      private var car:Car;
      
      private var ang1:Number = 0;
      
      private var ang2:Number = 0;
      
      public function MenuScene(param1:View, param2:int = 11535872)
      {
         super();
         this.reflectionCar = new Car(param1,param2,false);
         this.reflectionCar.skin.rotationY = Math.PI;
         this.reflectionCar.skin.z = -8.6;
         addChild(this.reflectionCar.skin);
         this.road = new Mesh();
         this.road.geometry = new Geometry();
         var _loc5_:Number = 500;
         var _loc6_:Number = 40;
         this.roadTileLength = _loc5_ * 2 / _loc6_;
         this.road.geometry.addVerticesAndFaces(Vector.<Number>([-100,_loc5_,0,-100,-_loc5_,0,100,-_loc5_,0,100,_loc5_,0]),Vector.<Number>([0,0,0,_loc6_,1,_loc6_,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         this.road.material = new RoadMaterial(param1,ResourceUtils.createTexture(param1,new ROAD().bitmapData,true),true);
         this.road.z = -4.3;
         addChild(this.road);
         this.car = new Car(param1,param2,false);
         this.car.shadow.z = -4.25;
         addChild(this.car.shadow);
         addChild(this.car.skin);
         (this.car.shadow.material as CarShadowMaterial).alpha = 0.8;
      }
      
      public function get color() : int
      {
         return this.car.bodyMaterial.color;
      }
      
      public function set color(param1:int) : void
      {
         this.car.bodyMaterial.color = param1;
         this.reflectionCar.bodyMaterial.color = param1;
      }
      
      public function update(param1:Number = 0.5) : void
      {
         this.ang1 += 0.01;
         this.ang2 += 0.02;
         var _loc2_:Number = Math.sin(this.ang1) / 2;
         z = _loc2_;
         rotationX = _loc2_ / 40;
         _loc2_ = Math.sin(this.ang2) * 3;
         this.road.x = _loc2_;
         this.car.frontLeftWheelMesh.rotationX -= param1;
         this.car.frontRightWheelMesh.rotationX -= param1;
         this.car.rearRightWheelMesh.rotationX -= param1;
         this.car.rearLeftWheelMesh.rotationX -= param1;
         this.reflectionCar.frontLeftWheelMesh.rotationX -= param1;
         this.reflectionCar.frontRightWheelMesh.rotationX -= param1;
         this.reflectionCar.rearRightWheelMesh.rotationX -= param1;
         this.reflectionCar.rearLeftWheelMesh.rotationX -= param1;
         var _loc3_:Number = param1 * 3.5;
         this.road.y -= _loc3_;
         if(this.road.y < -this.roadTileLength)
         {
            this.road.y += this.roadTileLength;
         }
      }
   }
}

