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
      
      public function getContact(param1:CollisionPrimitive, param2:CollisionPrimitive, param3:Contact) : Boolean
      {
         return false;
      }
      
      public function haveCollision(param1:CollisionPrimitive, param2:CollisionPrimitive) : Boolean
      {
         return false;
      }
      
      protected function getFaceVertsByAxis(param1:Vector3, param2:int, param3:Boolean, param4:Vector.<Vector3>) : void
      {
         var _loc5_:Vector3 = null;
         switch(param2)
         {
            case 0:
               if(param3)
               {
                  _loc5_ = param4[0];
                  _loc5_.x = -param1.x;
                  _loc5_.y = param1.y;
                  _loc5_.z = -param1.z;
                  _loc5_ = param4[1];
                  _loc5_.x = -param1.x;
                  _loc5_.y = -param1.y;
                  _loc5_.z = -param1.z;
                  _loc5_ = param4[2];
                  _loc5_.x = -param1.x;
                  _loc5_.y = -param1.y;
                  _loc5_.z = param1.z;
                  _loc5_ = param4[3];
                  _loc5_.x = -param1.x;
                  _loc5_.y = param1.y;
                  _loc5_.z = param1.z;
                  break;
               }
               _loc5_ = param4[0];
               _loc5_.x = param1.x;
               _loc5_.y = -param1.y;
               _loc5_.z = -param1.z;
               _loc5_ = param4[1];
               _loc5_.x = param1.x;
               _loc5_.y = param1.y;
               _loc5_.z = -param1.z;
               _loc5_ = param4[2];
               _loc5_.x = param1.x;
               _loc5_.y = param1.y;
               _loc5_.z = param1.z;
               _loc5_ = param4[3];
               _loc5_.x = param1.x;
               _loc5_.y = -param1.y;
               _loc5_.z = param1.z;
               break;
            case 1:
               if(param3)
               {
                  _loc5_ = param4[0];
                  _loc5_.x = -param1.x;
                  _loc5_.y = -param1.y;
                  _loc5_.z = -param1.z;
                  _loc5_ = param4[1];
                  _loc5_.x = param1.x;
                  _loc5_.y = -param1.y;
                  _loc5_.z = -param1.z;
                  _loc5_ = param4[2];
                  _loc5_.x = param1.x;
                  _loc5_.y = -param1.y;
                  _loc5_.z = param1.z;
                  _loc5_ = param4[3];
                  _loc5_.x = -param1.x;
                  _loc5_.y = -param1.y;
                  _loc5_.z = param1.z;
                  break;
               }
               _loc5_ = param4[0];
               _loc5_.x = param1.x;
               _loc5_.y = param1.y;
               _loc5_.z = -param1.z;
               _loc5_ = param4[1];
               _loc5_.x = -param1.x;
               _loc5_.y = param1.y;
               _loc5_.z = -param1.z;
               _loc5_ = param4[2];
               _loc5_.x = -param1.x;
               _loc5_.y = param1.y;
               _loc5_.z = param1.z;
               _loc5_ = param4[3];
               _loc5_.x = param1.x;
               _loc5_.y = param1.y;
               _loc5_.z = param1.z;
               break;
            case 2:
               if(param3)
               {
                  _loc5_ = param4[0];
                  _loc5_.x = -param1.x;
                  _loc5_.y = param1.y;
                  _loc5_.z = -param1.z;
                  _loc5_ = param4[1];
                  _loc5_.x = param1.x;
                  _loc5_.y = param1.y;
                  _loc5_.z = -param1.z;
                  _loc5_ = param4[2];
                  _loc5_.x = param1.x;
                  _loc5_.y = -param1.y;
                  _loc5_.z = -param1.z;
                  _loc5_ = param4[3];
                  _loc5_.x = -param1.x;
                  _loc5_.y = -param1.y;
                  _loc5_.z = -param1.z;
                  break;
               }
               _loc5_ = param4[0];
               _loc5_.x = -param1.x;
               _loc5_.y = -param1.y;
               _loc5_.z = param1.z;
               _loc5_ = param4[1];
               _loc5_.x = param1.x;
               _loc5_.y = -param1.y;
               _loc5_.z = param1.z;
               _loc5_ = param4[2];
               _loc5_.x = param1.x;
               _loc5_.y = param1.y;
               _loc5_.z = param1.z;
               _loc5_ = param4[3];
               _loc5_.x = -param1.x;
               _loc5_.y = param1.y;
               _loc5_.z = param1.z;
         }
      }
      
      protected function clipLowX(param1:Number, param2:int, param3:Vector.<Vector3>, param4:Vector.<Vector3>, param5:Number) : int
      {
         var _loc6_:Number = NaN;
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         _loc6_ = param1 - param5;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = param3[int(param2 - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < param2)
         {
            _loc9_ = param3[_loc15_];
            if(_loc8_.x > _loc6_)
            {
               _loc14_ = param4[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.x < _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (param1 - _loc8_.x) / _loc10_;
                  _loc14_ = param4[_loc7_];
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
               _loc13_ = (param1 - _loc8_.x) / _loc10_;
               _loc14_ = param4[_loc7_];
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
      
      protected function clipHighX(param1:Number, param2:int, param3:Vector.<Vector3>, param4:Vector.<Vector3>, param5:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = param1 + param5;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = param3[int(param2 - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < param2)
         {
            _loc9_ = param3[_loc15_];
            if(_loc8_.x < _loc6_)
            {
               _loc14_ = param4[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.x > _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (param1 - _loc8_.x) / _loc10_;
                  _loc14_ = param4[_loc7_];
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
               _loc13_ = (param1 - _loc8_.x) / _loc10_;
               _loc14_ = param4[_loc7_];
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
      
      protected function clipLowY(param1:Number, param2:int, param3:Vector.<Vector3>, param4:Vector.<Vector3>, param5:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = param1 - param5;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = param3[int(param2 - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < param2)
         {
            _loc9_ = param3[_loc15_];
            if(_loc8_.y > _loc6_)
            {
               _loc14_ = param4[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.y < _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (param1 - _loc8_.y) / _loc11_;
                  _loc14_ = param4[_loc7_];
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
               _loc13_ = (param1 - _loc8_.y) / _loc11_;
               _loc14_ = param4[_loc7_];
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
      
      protected function clipHighY(param1:Number, param2:int, param3:Vector.<Vector3>, param4:Vector.<Vector3>, param5:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = param1 + param5;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = param3[int(param2 - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < param2)
         {
            _loc9_ = param3[_loc15_];
            if(_loc8_.y < _loc6_)
            {
               _loc14_ = param4[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.y > _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (param1 - _loc8_.y) / _loc11_;
                  _loc14_ = param4[_loc7_];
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
               _loc13_ = (param1 - _loc8_.y) / _loc11_;
               _loc14_ = param4[_loc7_];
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
      
      protected function clipLowZ(param1:Number, param2:int, param3:Vector.<Vector3>, param4:Vector.<Vector3>, param5:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = param1 - param5;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = param3[int(param2 - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < param2)
         {
            _loc9_ = param3[_loc15_];
            if(_loc8_.z > _loc6_)
            {
               _loc14_ = param4[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.z < _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (param1 - _loc8_.z) / _loc12_;
                  _loc14_ = param4[_loc7_];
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
               _loc13_ = (param1 - _loc8_.z) / _loc12_;
               _loc14_ = param4[_loc7_];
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
      
      protected function clipHighZ(param1:Number, param2:int, param3:Vector.<Vector3>, param4:Vector.<Vector3>, param5:Number) : int
      {
         var _loc9_:Vector3 = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Vector3 = null;
         var _loc6_:Number = param1 + param5;
         var _loc7_:int = 0;
         var _loc8_:Vector3 = param3[int(param2 - 1)];
         var _loc15_:int = 0;
         while(_loc15_ < param2)
         {
            _loc9_ = param3[_loc15_];
            if(_loc8_.z < _loc6_)
            {
               _loc14_ = param4[_loc7_];
               _loc7_++;
               _loc14_.x = _loc8_.x;
               _loc14_.y = _loc8_.y;
               _loc14_.z = _loc8_.z;
               if(_loc9_.z > _loc6_)
               {
                  _loc10_ = _loc9_.x - _loc8_.x;
                  _loc11_ = _loc9_.y - _loc8_.y;
                  _loc12_ = _loc9_.z - _loc8_.z;
                  _loc13_ = (param1 - _loc8_.z) / _loc12_;
                  _loc14_ = param4[_loc7_];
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
               _loc13_ = (param1 - _loc8_.z) / _loc12_;
               _loc14_ = param4[_loc7_];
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

