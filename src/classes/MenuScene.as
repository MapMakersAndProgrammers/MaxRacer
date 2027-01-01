package classes
{
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.core.View;
   
   public class MenuScene extends Object3DContainer
   {
      
      [Embed(source="/_assets/35_classes.§_-9k§.png")]
      private static const §_-5S§:Class;
      
      private var §_-JK§:Car;
      
      private var §_-58§:Mesh;
      
      private var §_-5w§:Number;
      
      private var §_-6e§:Car;
      
      private var ang1:Number = 0;
      
      private var ang2:Number = 0;
      
      public function MenuScene(param1:View, param2:int = 11535872)
      {
         super();
         this.§_-JK§ = new Car(param1,param2,false);
         this.§_-JK§.skin.rotationY = Math.PI;
         this.§_-JK§.skin.z = -8.6;
         addChild(this.§_-JK§.skin);
         this.§_-58§ = new Mesh();
         this.§_-58§.geometry = new Geometry();
         var _loc5_:Number = 500;
         var _loc6_:Number = 40;
         this.§_-5w§ = _loc5_ * 2 / _loc6_;
         this.§_-58§.geometry.addVerticesAndFaces(Vector.<Number>([-100,_loc5_,0,-100,-_loc5_,0,100,-_loc5_,0,100,_loc5_,0]),Vector.<Number>([0,0,0,_loc6_,1,_loc6_,1,0]),Vector.<uint>([0,1,2,0,2,3]));
         this.§_-58§.material = new RoadMaterial(param1,ResourceUtils.§_-M7§(param1,new §_-5S§().bitmapData,true),true);
         this.§_-58§.z = -4.3;
         addChild(this.§_-58§);
         this.§_-6e§ = new Car(param1,param2,false);
         this.§_-6e§.§_-2E§.z = -4.25;
         addChild(this.§_-6e§.§_-2E§);
         addChild(this.§_-6e§.skin);
         (this.§_-6e§.§_-2E§.material as CarShadowMaterial).alpha = 0.8;
      }
      
      public function get color() : int
      {
         return this.§_-6e§.§_-S§.color;
      }
      
      public function set color(param1:int) : void
      {
         this.§_-6e§.§_-S§.color = param1;
         this.§_-JK§.§_-S§.color = param1;
      }
      
      public function §do§(param1:Number = 0.5) : void
      {
         this.ang1 += 0.01;
         this.ang2 += 0.02;
         var _loc2_:Number = Math.sin(this.ang1) / 2;
         z = _loc2_;
         rotationX = _loc2_ / 40;
         _loc2_ = Math.sin(this.ang2) * 3;
         this.§_-58§.x = _loc2_;
         this.§_-6e§.§_-G-§.rotationX -= param1;
         this.§_-6e§.§_-3U§.rotationX -= param1;
         this.§_-6e§.§_-IH§.rotationX -= param1;
         this.§_-6e§.§_-Mc§.rotationX -= param1;
         this.§_-JK§.§_-G-§.rotationX -= param1;
         this.§_-JK§.§_-3U§.rotationX -= param1;
         this.§_-JK§.§_-IH§.rotationX -= param1;
         this.§_-JK§.§_-Mc§.rotationX -= param1;
         var _loc3_:Number = param1 * 3.5;
         this.§_-58§.y -= _loc3_;
         if(this.§_-58§.y < -this.§_-5w§)
         {
            this.§_-58§.y += this.§_-5w§;
         }
      }
   }
}

