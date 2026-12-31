package alternativa.engine3d.objects
{
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Matrix3D;
   
   use namespace alternativa3d;
   
   public class Joint extends Object3D
   {
      
      private var bindingMatrix:Matrix3D;
      
      private var _joints:Vector.<Joint>;
      
      alternativa3d var localMatrix:Matrix3D = new Matrix3D();
      
      private var _numJoints:int = 0;
      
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
         this._numJoints = _loc2_._numJoints;
         if(this._numJoints > 0)
         {
            this._joints = new Vector.<Joint>(this._numJoints);
            _loc3_ = 0;
            while(_loc3_ < this._numJoints)
            {
               this._joints[_loc3_] = Joint(_loc2_._joints[_loc3_].clone());
               _loc3_++;
            }
         }
         if(_loc2_.bindingMatrix != null)
         {
            this.bindingMatrix = _loc2_.bindingMatrix.clone();
         }
      }
      
      public function calculateMatrix() : void
      {
         var _loc2_:Joint = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._numJoints)
         {
            _loc2_ = this._joints[_loc1_];
            _loc2_.composeMatrix();
            _loc2_.projectionMatrix.identity();
            _loc2_.projectionMatrix.append(_loc2_.cameraMatrix);
            _loc2_.projectionMatrix.append(projectionMatrix);
            _loc2_.localMatrix.identity();
            _loc2_.localMatrix.append(_loc2_.cameraMatrix);
            _loc2_.localMatrix.append(this.localMatrix);
            _loc2_.calculateMatrix();
            if(_loc2_.bindingMatrix != null)
            {
               _loc2_.projectionMatrix.prepend(_loc2_.bindingMatrix);
               _loc2_.localMatrix.prepend(_loc2_.bindingMatrix);
            }
            _loc1_++;
         }
      }
      
      public function addJoint(param1:Joint) : Joint
      {
         if(param1 == null)
         {
            throw new Error("Joint cannot be null");
         }
         if(this._joints == null)
         {
            this._joints = new Vector.<Joint>();
         }
         this._joints[this._numJoints++] = param1;
         return param1;
      }
      
      public function setBindingMatrix(param1:Matrix3D) : void
      {
         this.bindingMatrix = param1;
      }
      
      public function removeJoint(param1:Joint) : Joint
      {
         var _loc2_:int = this._joints.indexOf(param1);
         if(_loc2_ < 0)
         {
            throw new ArgumentError("Joint not found");
         }
         --this._numJoints;
         var _loc3_:int = _loc2_ + 1;
         while(_loc2_ < this._numJoints)
         {
            this._joints[_loc2_] = this._joints[_loc3_];
            _loc2_++;
            _loc3_++;
         }
         if(this._numJoints <= 0)
         {
            this._joints = null;
         }
         else
         {
            this._joints.length = this._numJoints;
         }
         return param1;
      }
      
      public function getJointAt(param1:int) : Joint
      {
         return this._joints[param1];
      }
      
      public function get numJoints() : int
      {
         return this._numJoints;
      }
      
      override public function clone() : Object3D
      {
         var _loc1_:Joint = new Joint();
         _loc1_.cloneBaseProperties(this);
         return _loc1_;
      }
   }
}

