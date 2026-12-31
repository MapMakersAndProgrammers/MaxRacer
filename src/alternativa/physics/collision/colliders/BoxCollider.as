package alternativa.physics.collision.colliders
{
   import alternativa.physics.Contact;
   import alternativa.math.Vector3;
   import alternativa.physics.collision.CollisionPrimitive;
   import alternativa.physics.collision.ICollider;
   
   public class BoxCollider implements ICollider
   {
      
      public function BoxCollider()
      {
         super();
      }
      
      public function getContact(prim1:CollisionPrimitive, prim2:CollisionPrimitive, contact:Contact) : Boolean
      {
         return false;
      }
      
      public function haveCollision(prim1:CollisionPrimitive, prim2:CollisionPrimitive) : Boolean
      {
         return false;
      }
      
      protected function getFaceVertsByAxis(hs:Vector3, axisIdx:int, negativeFace:Boolean, result:Vector.<Vector3>) : void
      {
         var _loc5_:Vector3 = null;
         switch(axisIdx)
         {
            case 0:
               if(negativeFace)
               {
                  _loc5_ = result[0];
                  _loc5_.x = -hs.x;
                  _loc5_.y = hs.y;
                  _loc5_.z = -hs.z;
                  _loc5_ = result[1];
                  _loc5_.x = -hs.x;
                  _loc5_.y = -hs.y;
                  _loc5_.z = -hs.z;
                  _loc5_ = result[2];
                  _loc5_.x = -hs.x;
                  _loc5_.y = -hs.y;
                  _loc5_.z = hs.z;
                  _loc5_ = result[3];
                  _loc5_.x = -hs.x;
                  _loc5_.y = hs.y;
                  _loc5_.z = hs.z;
                  break;
               }
               _loc5_ = result[0];
               _loc5_.x = hs.x;
               _loc5_.y = -hs.y;
               _loc5_.z = -hs.z;
               _loc5_ = result[1];
               _loc5_.x = hs.x;
               _loc5_.y = hs.y;
               _loc5_.z = -hs.z;
               _loc5_ = result[2];
               _loc5_.x = hs.x;
               _loc5_.y = hs.y;
               _loc5_.z = hs.z;
               _loc5_ = result[3];
               _loc5_.x = hs.x;
               _loc5_.y = -hs.y;
               _loc5_.z = hs.z;
               break;
            case 1:
               if(negativeFace)
               {
                  _loc5_ = result[0];
                  _loc5_.x = -hs.x;
                  _loc5_.y = -hs.y;
                  _loc5_.z = -hs.z;
                  _loc5_ = result[1];
                  _loc5_.x = hs.x;
                  _loc5_.y = -hs.y;
                  _loc5_.z = -hs.z;
                  _loc5_ = result[2];
                  _loc5_.x = hs.x;
                  _loc5_.y = -hs.y;
                  _loc5_.z = hs.z;
                  _loc5_ = result[3];
                  _loc5_.x = -hs.x;
                  _loc5_.y = -hs.y;
                  _loc5_.z = hs.z;
                  break;
               }
               _loc5_ = result[0];
               _loc5_.x = hs.x;
               _loc5_.y = hs.y;
               _loc5_.z = -hs.z;
               _loc5_ = result[1];
               _loc5_.x = -hs.x;
               _loc5_.y = hs.y;
               _loc5_.z = -hs.z;
               _loc5_ = result[2];
               _loc5_.x = -hs.x;
               _loc5_.y = hs.y;
               _loc5_.z = hs.z;
               _loc5_ = result[3];
               _loc5_.x = hs.x;
               _loc5_.y = hs.y;
               _loc5_.z = hs.z;
               break;
            case 2:
               if(negativeFace)
               {
                  _loc5_ = result[0];
                  _loc5_.x = -hs.x;
                  _loc5_.y = hs.y;
                  _loc5_.z = -hs.z;
                  _loc5_ = result[1];
                  _loc5_.x = hs.x;
                  _loc5_.y = hs.y;
                  _loc5_.z = -hs.z;
                  _loc5_ = result[2];
                  _loc5_.x = hs.x;
                  _loc5_.y = -hs.y;
                  _loc5_.z = -hs.z;
                  _loc5_ = result[3];
                  _loc5_.x = -hs.x;
                  _loc5_.y = -hs.y;
                  _loc5_.z = -hs.z;
                  break;
               }
               _loc5_ = result[0];
               _loc5_.x = -hs.x;
               _loc5_.y = -hs.y;
               _loc5_.z = hs.z;
               _loc5_ = result[1];
               _loc5_.x = hs.x;
               _loc5_.y = -hs.y;
               _loc5_.z = hs.z;
               _loc5_ = result[2];
               _loc5_.x = hs.x;
               _loc5_.y = hs.y;
               _loc5_.z = hs.z;
               _loc5_ = result[3];
               _loc5_.x = -hs.x;
               _loc5_.y = hs.y;
               _loc5_.z = hs.z;
         }
      }
      
      protected function clipLowX(x:Number, pnum:int, points:Vector.<Vector3>, result:Vector.<Vector3>, epsilon:Number) : int
      {
         var _loc6_:Number = NaN;
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         _loc6_ = x - epsilon;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = points[int(pnum - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < pnum)
         {
            _loc9_ = points[_loc15_];
            if(_loc8_.x > _loc6_)
            {
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.x < _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (x - _loc8_.x) / _loc10_;
                  _loc14_ = result[_loc7_];
                  _loc7_++;
                  _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
                  _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
                  _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
               }
            }
            else if(_loc9_.x > _loc6_)
            {
               _loc10_ = _loc9_.x - _loc8_.x;
               _loc11_ = _loc9_.y - _loc8_.y;
               _loc12_ = _loc9_.z - _loc8_.z;
               _loc13_ = (x - _loc8_.x) / _loc10_;
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
               _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
               _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
            }
            _loc8_ = _loc9_;
            _loc15_++;
         }
         return _loc7_;
      }
      
      protected function clipHighX(x:Number, pnum:int, points:Vector.<Vector3>, result:Vector.<Vector3>, epsilon:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = x + epsilon;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = points[int(pnum - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < pnum)
         {
            _loc9_ = points[_loc15_];
            if(_loc8_.x < _loc6_)
            {
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.x > _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (x - _loc8_.x) / _loc10_;
                  _loc14_ = result[_loc7_];
                  _loc7_++;
                  _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
                  _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
                  _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
               }
            }
            else if(_loc9_.x < _loc6_)
            {
               _loc10_ = _loc9_.x - _loc8_.x;
               _loc11_ = _loc9_.y - _loc8_.y;
               _loc12_ = _loc9_.z - _loc8_.z;
               _loc13_ = (x - _loc8_.x) / _loc10_;
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
               _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
               _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
            }
            _loc8_ = _loc9_;
            _loc15_++;
         }
         return _loc7_;
      }
      
      protected function clipLowY(y:Number, pnum:int, points:Vector.<Vector3>, result:Vector.<Vector3>, epsilon:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = y - epsilon;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = points[int(pnum - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < pnum)
         {
            _loc9_ = points[_loc15_];
            if(_loc8_.y > _loc6_)
            {
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.y < _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (y - _loc8_.y) / _loc11_;
                  _loc14_ = result[_loc7_];
                  _loc7_++;
                  _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
                  _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
                  _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
               }
            }
            else if(_loc9_.y > _loc6_)
            {
               _loc10_ = _loc9_.x - _loc8_.x;
               _loc11_ = _loc9_.y - _loc8_.y;
               _loc12_ = _loc9_.z - _loc8_.z;
               _loc13_ = (y - _loc8_.y) / _loc11_;
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
               _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
               _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
            }
            _loc8_ = _loc9_;
            _loc15_++;
         }
         return _loc7_;
      }
      
      protected function clipHighY(y:Number, pnum:int, points:Vector.<Vector3>, result:Vector.<Vector3>, epsilon:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = y + epsilon;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = points[int(pnum - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < pnum)
         {
            _loc9_ = points[_loc15_];
            if(_loc8_.y < _loc6_)
            {
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.y > _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (y - _loc8_.y) / _loc11_;
                  _loc14_ = result[_loc7_];
                  _loc7_++;
                  _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
                  _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
                  _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
               }
            }
            else if(_loc9_.y < _loc6_)
            {
               _loc10_ = _loc9_.x - _loc8_.x;
               _loc11_ = _loc9_.y - _loc8_.y;
               _loc12_ = _loc9_.z - _loc8_.z;
               _loc13_ = (y - _loc8_.y) / _loc11_;
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
               _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
               _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
            }
            _loc8_ = _loc9_;
            _loc15_++;
         }
         return _loc7_;
      }
      
      protected function clipLowZ(z:Number, pnum:int, points:Vector.<Vector3>, result:Vector.<Vector3>, epsilon:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = z - epsilon;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = points[int(pnum - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < pnum)
         {
            _loc9_ = points[_loc15_];
            if(_loc8_.z > _loc6_)
            {
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.z < _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (z - _loc8_.z) / _loc12_;
                  _loc14_ = result[_loc7_];
                  _loc7_++;
                  _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
                  _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
                  _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
               }
            }
            else if(_loc9_.z > _loc6_)
            {
               _loc10_ = _loc9_.x - _loc8_.x;
               _loc11_ = _loc9_.y - _loc8_.y;
               _loc12_ = _loc9_.z - _loc8_.z;
               _loc13_ = (z - _loc8_.z) / _loc12_;
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
               _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
               _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
            }
            _loc8_ = _loc9_;
            _loc15_++;
         }
         return _loc7_;
      }
      
      protected function clipHighZ(z:Number, pnum:int, points:Vector.<Vector3>, result:Vector.<Vector3>, epsilon:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = z + epsilon;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = points[int(pnum - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < pnum)
         {
            _loc9_ = points[_loc15_];
            if(_loc8_.z < _loc6_)
            {
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.z > _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (z - _loc8_.z) / _loc12_;
                  _loc14_ = result[_loc7_];
                  _loc7_++;
                  _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
                  _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
                  _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
               }
            }
            else if(_loc9_.z < _loc6_)
            {
               _loc10_ = _loc9_.x - _loc8_.x;
               _loc11_ = _loc9_.y - _loc8_.y;
               _loc12_ = _loc9_.z - _loc8_.z;
               _loc13_ = (z - _loc8_.z) / _loc12_;
               _loc14_ = result[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x + _loc13_ * _loc10_;
               _loc14_.y = _loc8_.y + _loc13_ * _loc11_;
               _loc14_.z = _loc8_.z + _loc13_ * _loc12_;
            }
            _loc8_ = _loc9_;
            _loc15_++;
         }
         return _loc7_;
      }
   }
}

