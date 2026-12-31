package alternativa.engine3d.objects
{
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Matrix3D;
   
   use namespace alternativa3d;
   
   public class Joint extends Object3D
   {
      
      private var §_-7R§:Matrix3D;
      
      private var §_-N3§:Vector.<Joint>;
      
      alternativa3d var §_-DQ§:Matrix3D = new Matrix3D();
      
      private var §_-8L§:int = 0;
      
      alternativa3d var index:int;
      
      public function Joint()
      {
         super();
      }
      
      override protected function cloneBaseProperties(param1:Object3D) : void
      {
         var _loc3_:int = 0;
         super.cloneBaseProperties(param1);
         var _loc2_:Joint = Joint(param1);
         this.§_-8L§ = _loc2_.§_-8L§;
         if(this.§_-8L§ > 0)
         {
            this.§_-N3§ = new Vector.<Joint>(this.§_-8L§);
            _loc3_ = 0;
            while(_loc3_ < this.§_-8L§)
            {
               this.§_-N3§[_loc3_] = Joint(_loc2_.§_-N3§[_loc3_].clone());
               _loc3_++;
            }
         }
         if(_loc2_.§_-7R§ != null)
         {
            this.§_-7R§ = _loc2_.§_-7R§.clone();
         }
      }
      
      public function §_-LD§() : void
      {
         var _loc2_:Joint = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.§_-8L§)
         {
            _loc2_ = this.§_-N3§[_loc1_];
            _loc2_.composeMatrix();
            _loc2_.projectionMatrix.identity();
            _loc2_.projectionMatrix.append(_loc2_.cameraMatrix);
            _loc2_.projectionMatrix.append(projectionMatrix);
            _loc2_.§_-DQ§.identity();
            _loc2_.§_-DQ§.append(_loc2_.cameraMatrix);
            _loc2_.§_-DQ§.append(this.§_-DQ§);
            _loc2_.§_-LD§();
            if(_loc2_.§_-7R§ != null)
            {
               _loc2_.projectionMatrix.prepend(_loc2_.§_-7R§);
               _loc2_.§_-DQ§.prepend(_loc2_.§_-7R§);
            }
            _loc1_++;
         }
      }
      
      public function §_-A3§(param1:Joint) : Joint
      {
         if(param1 == null)
         {
            throw new Error("Joint cannot be null");
         }
         if(this.§_-N3§ == null)
         {
            this.§_-N3§ = new Vector.<Joint>();
         }
         this.§_-N3§[this.§_-8L§++] = param1;
         return param1;
      }
      
      public function §_-FW§(param1:Matrix3D) : void
      {
         this.§_-7R§ = param1;
      }
      
      public function §return§(param1:Joint) : Joint
      {
         var _loc2_:int = this.§_-N3§.indexOf(param1);
         if(_loc2_ < 0)
         {
            throw new ArgumentError("Joint not found");
         }
         --this.§_-8L§;
         var _loc3_:int = _loc2_ + 1;
         while(_loc2_ < this.§_-8L§)
         {
            this.§_-N3§[_loc2_] = this.§_-N3§[_loc3_];
            _loc2_++;
            _loc3_++;
         }
         if(this.§_-8L§ <= 0)
         {
            this.§_-N3§ = null;
         }
         else
         {
            this.§_-N3§.length = this.§_-8L§;
         }
         return param1;
      }
      
      public function §_-6x§(param1:int) : Joint
      {
         return this.§_-N3§[param1];
      }
      
      public function get §_-Mv§() : int
      {
         return this.§_-8L§;
      }
      
      override public function clone() : Object3D
      {
         var _loc1_:Joint = new Joint();
         _loc1_.cloneBaseProperties(this);
         return _loc1_;
      }
   }
}

