package classes
{
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Vertex;
   import alternativa.engine3d.core.Face;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.core.View;
   import alternativa.engine3d.alternativa3d;
   import flash.display.BitmapData;
   import flash.display3D.Context3DTextureFormat;
   import flash.display3D.textures.CubeTexture;
   import flash.display3D.textures.Texture;
   import flash.filters.ConvolutionFilter;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.geom.Vector3D;
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   
   use namespace alternativa3d;
   
   public class ResourceUtils
   {
      
      public static var tempBitmapData:BitmapData;
      
      private static const filter:ConvolutionFilter = new ConvolutionFilter(2,2,[1,1,1,1],4,0,false,true);
      
      private static const matrix:Matrix = new Matrix(0.5,0,0,0.5);
      
      private static const rect:Rectangle = new Rectangle();
      
      private static const point:Point = new Point();
      
      public function ResourceUtils()
      {
         super();
      }
      
      public static function createCubeTexture(param1:View, param2:BitmapData, param3:BitmapData, param4:BitmapData, param5:BitmapData, param6:BitmapData, param7:BitmapData, param8:Boolean = false) : CubeTexture
      {
         var _loc9_:CubeTexture = param1._context3d.createCubeTexture(param2.width,Context3DTextureFormat.BGRA,false);
         filter.preserveAlpha = !param2.transparent;
         var _loc10_:BitmapData = tempBitmapData != null ? tempBitmapData : new BitmapData(param2.width,param2.height,param2.transparent);
         var _loc11_:* = 0;
         _loc9_.uploadFromBitmapData(param2,1,_loc11_++);
         var _loc12_:BitmapData = param2;
         rect.width = param2.width;
         rect.height = param2.height;
         while(rect.width % 2 == 0 || rect.height % 2 == 0)
         {
            _loc10_.applyFilter(_loc12_,rect,point,filter);
            rect.width >>= 1;
            rect.height >>= 1;
            if(rect.width == 0)
            {
               rect.width = 1;
            }
            if(rect.height == 0)
            {
               rect.height = 1;
            }
            if(_loc12_ != param2)
            {
               _loc12_.dispose();
            }
            _loc12_ = new BitmapData(rect.width,rect.height,param2.transparent,0);
            _loc12_.draw(_loc10_,matrix,null,null,null,false);
            _loc9_.uploadFromBitmapData(_loc12_,1,_loc11_++);
         }
         _loc11_ = 0;
         _loc9_.uploadFromBitmapData(param3,0,_loc11_++);
         _loc12_ = param3;
         rect.width = param3.width;
         rect.height = param3.height;
         while(rect.width % 2 == 0 || rect.height % 2 == 0)
         {
            _loc10_.applyFilter(_loc12_,rect,point,filter);
            rect.width >>= 1;
            rect.height >>= 1;
            if(rect.width == 0)
            {
               rect.width = 1;
            }
            if(rect.height == 0)
            {
               rect.height = 1;
            }
            if(_loc12_ != param3)
            {
               _loc12_.dispose();
            }
            _loc12_ = new BitmapData(rect.width,rect.height,param3.transparent,0);
            _loc12_.draw(_loc10_,matrix,null,null,null,false);
            _loc9_.uploadFromBitmapData(_loc12_,0,_loc11_++);
         }
         _loc11_ = 0;
         _loc9_.uploadFromBitmapData(param4,3,_loc11_++);
         _loc12_ = param4;
         rect.width = param4.width;
         rect.height = param4.height;
         while(rect.width % 2 == 0 || rect.height % 2 == 0)
         {
            _loc10_.applyFilter(_loc12_,rect,point,filter);
            rect.width >>= 1;
            rect.height >>= 1;
            if(rect.width == 0)
            {
               rect.width = 1;
            }
            if(rect.height == 0)
            {
               rect.height = 1;
            }
            if(_loc12_ != param4)
            {
               _loc12_.dispose();
            }
            _loc12_ = new BitmapData(rect.width,rect.height,param4.transparent,0);
            _loc12_.draw(_loc10_,matrix,null,null,null,false);
            _loc9_.uploadFromBitmapData(_loc12_,3,_loc11_++);
         }
         _loc11_ = 0;
         _loc9_.uploadFromBitmapData(param5,2,_loc11_++);
         _loc12_ = param5;
         rect.width = param5.width;
         rect.height = param5.height;
         while(rect.width % 2 == 0 || rect.height % 2 == 0)
         {
            _loc10_.applyFilter(_loc12_,rect,point,filter);
            rect.width >>= 1;
            rect.height >>= 1;
            if(rect.width == 0)
            {
               rect.width = 1;
            }
            if(rect.height == 0)
            {
               rect.height = 1;
            }
            if(_loc12_ != param5)
            {
               _loc12_.dispose();
            }
            _loc12_ = new BitmapData(rect.width,rect.height,param5.transparent,0);
            _loc12_.draw(_loc10_,matrix,null,null,null,false);
            _loc9_.uploadFromBitmapData(_loc12_,2,_loc11_++);
         }
         _loc11_ = 0;
         _loc9_.uploadFromBitmapData(param6,5,_loc11_++);
         _loc12_ = param6;
         rect.width = param6.width;
         rect.height = param6.height;
         while(rect.width % 2 == 0 || rect.height % 2 == 0)
         {
            _loc10_.applyFilter(_loc12_,rect,point,filter);
            rect.width >>= 1;
            rect.height >>= 1;
            if(rect.width == 0)
            {
               rect.width = 1;
            }
            if(rect.height == 0)
            {
               rect.height = 1;
            }
            if(_loc12_ != param6)
            {
               _loc12_.dispose();
            }
            _loc12_ = new BitmapData(rect.width,rect.height,param6.transparent,0);
            _loc12_.draw(_loc10_,matrix,null,null,null,false);
            _loc9_.uploadFromBitmapData(_loc12_,5,_loc11_++);
         }
         _loc11_ = 0;
         _loc9_.uploadFromBitmapData(param7,4,_loc11_++);
         _loc12_ = param7;
         rect.width = param7.width;
         rect.height = param7.height;
         while(rect.width % 2 == 0 || rect.height % 2 == 0)
         {
            _loc10_.applyFilter(_loc12_,rect,point,filter);
            rect.width >>= 1;
            rect.height >>= 1;
            if(rect.width == 0)
            {
               rect.width = 1;
            }
            if(rect.height == 0)
            {
               rect.height = 1;
            }
            if(_loc12_ != param7)
            {
               _loc12_.dispose();
            }
            _loc12_ = new BitmapData(rect.width,rect.height,param7.transparent,0);
            _loc12_.draw(_loc10_,matrix,null,null,null,false);
            _loc9_.uploadFromBitmapData(_loc12_,4,_loc11_++);
         }
         if(tempBitmapData == null)
         {
            _loc10_.dispose();
         }
         if(param8)
         {
            param2.dispose();
            param3.dispose();
            param4.dispose();
            param5.dispose();
            param6.dispose();
            param7.dispose();
         }
         return _loc9_;
      }
      
      public static function centerMesh(param1:Mesh) : void
      {
         var _loc5_:Vertex = null;
         var _loc2_:Number = (param1.boundMaxX + param1.boundMinX) / 2;
         var _loc3_:Number = (param1.boundMaxY + param1.boundMinY) / 2;
         var _loc4_:Number = (param1.boundMaxZ + param1.boundMinZ) / 2;
         param1.x += _loc2_;
         param1.y += _loc3_;
         param1.z += _loc4_;
         param1.boundMinX -= _loc2_;
         param1.boundMinY -= _loc3_;
         param1.boundMinZ -= _loc4_;
         param1.boundMaxX -= _loc2_;
         param1.boundMaxY -= _loc3_;
         param1.boundMaxZ -= _loc4_;
         for each(_loc5_ in param1.geometry._vertices)
         {
            _loc5_._x -= _loc2_;
            _loc5_._y -= _loc3_;
            _loc5_._z -= _loc4_;
         }
      }
      
      public static function calculateNormals(param1:Geometry, param2:Boolean = false) : void
      {
         var _loc3_:Vertex = null;
         var _loc4_:Face = null;
         var _loc5_:Vector3D = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Vector.<Vertex> = null;
         var _loc11_:int = 0;
         if(param2)
         {
            _loc10_ = new Vector.<Vertex>();
            _loc11_ = 0;
            for each(_loc3_ in param1._vertices)
            {
               _loc10_[_loc11_] = _loc3_;
               _loc11_++;
            }
            param1.group(_loc10_,0,_loc11_,0,0.001,100,new Vector.<int>());
            for each(_loc4_ in param1.faces)
            {
               _loc5_ = _loc4_.normal;
               for each(_loc3_ in _loc4_.vertices)
               {
                  if(_loc3_.value != null)
                  {
                     _loc3_ = _loc3_.value;
                  }
                  if(_loc3_.attributes == null)
                  {
                     _loc3_.attributes = Vector.<Number>([_loc5_.x,_loc5_.y,_loc5_.z]);
                  }
                  else
                  {
                     _loc3_.attributes[0] += _loc5_.x;
                     _loc3_.attributes[1] += _loc5_.y;
                     _loc3_.attributes[2] += _loc5_.z;
                  }
               }
            }
            for each(_loc3_ in param1.vertices)
            {
               if(_loc3_.value == null && _loc3_.attributes != null)
               {
                  _loc6_ = _loc3_.attributes[0];
                  _loc7_ = _loc3_.attributes[1];
                  _loc8_ = _loc3_.attributes[2];
                  _loc9_ = 1 / Math.sqrt(_loc6_ * _loc6_ + _loc7_ * _loc7_ + _loc8_ * _loc8_);
                  _loc3_.attributes[0] = _loc6_ * _loc9_;
                  _loc3_.attributes[1] = _loc7_ * _loc9_;
                  _loc3_.attributes[2] = _loc8_ * _loc9_;
                  _loc3_._jointsWeights = null;
                  _loc3_._jointsIndices = null;
               }
            }
            for each(_loc3_ in param1.vertices)
            {
               if(_loc3_.value != null)
               {
                  _loc3_.attributes = _loc3_.value.attributes;
                  _loc3_.value = null;
               }
            }
         }
         else
         {
            for each(_loc4_ in param1.faces)
            {
               _loc5_ = _loc4_.normal;
               for each(_loc3_ in _loc4_.vertices)
               {
                  if(_loc3_.attributes == null)
                  {
                     _loc3_.attributes = Vector.<Number>([_loc5_.x,_loc5_.y,_loc5_.z]);
                  }
                  else
                  {
                     _loc3_.attributes[0] += _loc5_.x;
                     _loc3_.attributes[1] += _loc5_.y;
                     _loc3_.attributes[2] += _loc5_.z;
                  }
               }
            }
            for each(_loc3_ in param1.vertices)
            {
               if(_loc3_.attributes != null)
               {
                  _loc6_ = _loc3_.attributes[0];
                  _loc7_ = _loc3_.attributes[1];
                  _loc8_ = _loc3_.attributes[2];
                  _loc9_ = 1 / Math.sqrt(_loc6_ * _loc6_ + _loc7_ * _loc7_ + _loc8_ * _loc8_);
                  _loc3_.attributes[0] = _loc6_ * _loc9_;
                  _loc3_.attributes[1] = _loc7_ * _loc9_;
                  _loc3_.attributes[2] = _loc8_ * _loc9_;
                  _loc3_._jointsWeights = null;
                  _loc3_._jointsIndices = null;
               }
            }
         }
      }
      
      public static function uploadGeometry(param1:View, param2:Geometry, param3:Boolean = false) : void
      {
         param2.update(param1.context3d);
         if(param3)
         {
            param2._vertices = null;
            param2._faces = null;
            param2.uvChannels = null;
         }
      }
      
      public static function downsample(param1:BitmapData, param2:Boolean = false) : BitmapData
      {
         if(param1.width <= 1 && param1.height <= 1)
         {
            return param1;
         }
         filter.preserveAlpha = !param1.transparent;
         var _loc3_:BitmapData = tempBitmapData != null ? tempBitmapData : new BitmapData(param1.width,param1.height,param1.transparent);
         rect.width = param1.width;
         rect.height = param1.height;
         _loc3_.applyFilter(param1,rect,point,filter);
         rect.width >>= 1;
         rect.height >>= 1;
         if(rect.width == 0)
         {
            rect.width = 1;
         }
         if(rect.height == 0)
         {
            rect.height = 1;
         }
         var _loc4_:BitmapData = new BitmapData(rect.width,rect.height,param1.transparent,0);
         _loc4_.draw(_loc3_,matrix,null,null,null,false);
         if(tempBitmapData == null)
         {
            _loc3_.dispose();
         }
         if(param2)
         {
            param1.dispose();
         }
         return _loc4_;
      }
      
      public static function createCompressedTexture(param1:View, param2:ByteArray, param3:Boolean = false) : Texture
      {
         var _loc4_:Texture = null;
         param2.endian = Endian.LITTLE_ENDIAN;
         param2.position = 7;
         var _loc5_:int = 1 << param2.readByte();
         var _loc6_:int = 1 << param2.readByte();
         param2.position = 0;
         _loc4_ = param1._context3d.createTexture(_loc5_,_loc6_,"compressed",false);
         _loc4_.uploadCompressedTextureFromByteArray(param2,0);
         if(param3)
         {
            param2.clear();
         }
         return _loc4_;
      }
      
      public static function createTexture(param1:View, param2:BitmapData, param3:Boolean = false, param4:Boolean = true) : Texture
      {
         var _loc7_:BitmapData = null;
         var _loc8_:BitmapData = null;
         var _loc5_:Texture = param1._context3d.createTexture(param2.width,param2.height,Context3DTextureFormat.BGRA,false);
         filter.preserveAlpha = !param2.transparent;
         var _loc6_:* = 0;
         _loc5_.uploadFromBitmapData(param2,_loc6_++);
         if(param4)
         {
            _loc7_ = tempBitmapData != null ? tempBitmapData : new BitmapData(param2.width,param2.height,param2.transparent);
            _loc8_ = param2;
            rect.width = param2.width;
            rect.height = param2.height;
            while(rect.width % 2 == 0 || rect.height % 2 == 0)
            {
               _loc7_.applyFilter(_loc8_,rect,point,filter);
               rect.width >>= 1;
               rect.height >>= 1;
               if(rect.width == 0)
               {
                  rect.width = 1;
               }
               if(rect.height == 0)
               {
                  rect.height = 1;
               }
               if(_loc8_ != param2)
               {
                  _loc8_.dispose();
               }
               _loc8_ = new BitmapData(rect.width,rect.height,param2.transparent,0);
               _loc8_.draw(_loc7_,matrix,null,null,null,false);
               _loc5_.uploadFromBitmapData(_loc8_,_loc6_++);
            }
            if(tempBitmapData == null)
            {
               _loc7_.dispose();
            }
         }
         if(param3)
         {
            param2.dispose();
         }
         return _loc5_;
      }
   }
}

