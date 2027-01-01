package alternativa.engine3d.loaders
{
   import alternativa.engine3d.materials.CommonMaterial;
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.animation.AnimationClip;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.animation.keys.TransformKey;
   import alternativa.engine3d.animation.keys.Track;
   import alternativa.engine3d.animation.keys.NumberKey;
   import alternativa.engine3d.animation.keys.NumberTrack;
   import alternativa.engine3d.animation.keys.Keyframe;
   import alternativa.engine3d.animation.keys.TransformTrack;
   import alternativa.engine3d.core.Object3D;
   import alternativa.engine3d.core.Object3DContainer;
   import alternativa.engine3d.core.Geometry;
   import alternativa.engine3d.core.GeometryData;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class ParserA3D
   {
      
      public var context3d:Context3D;
      
      public var rootObjects:Vector.<Object3D>;
      
      public var objects:Vector.<Object3D>;
      
      public var materials:Vector.<Material>;
      
      public var animations:Vector.<AnimationClip>;
      
      public function ParserA3D(param1:Context3D)
      {
         super();
         this.context3d = param1;
      }
      
      private function writeNode(param1:Node, param2:ByteArray) : void
      {
         param2.writeInt(param1.geometryIndex);
         param2.writeInt(param1.parentIndex);
         param2.writeInt(param1.materialIndex);
         param2.writeFloat(param1.object.x);
         param2.writeFloat(param1.object.y);
         param2.writeFloat(param1.object.z);
         param2.writeFloat(param1.object.rotationX);
         param2.writeFloat(param1.object.rotationY);
         param2.writeFloat(param1.object.rotationZ);
         param2.writeFloat(param1.object.scaleX);
         param2.writeFloat(param1.object.scaleY);
         param2.writeFloat(param1.object.scaleZ);
         param2.writeFloat(param1.object.boundMinX);
         param2.writeFloat(param1.object.boundMaxX);
         param2.writeFloat(param1.object.boundMinY);
         param2.writeFloat(param1.object.boundMaxY);
         param2.writeFloat(param1.object.boundMinZ);
         param2.writeFloat(param1.object.boundMaxZ);
         this.writeString(param1.object.name,param2);
      }
      
      private function writeTransformTrack(param1:Track, param2:ByteArray) : void
      {
         var _loc4_:TransformKey = null;
         this.writeString(param1.object,param2);
         var _loc3_:Vector.<Keyframe> = param1.keys;
         if(_loc3_ == null)
         {
            param2.writeShort(0);
         }
         else
         {
            param2.writeShort(_loc3_.length);
            for each(_loc4_ in _loc3_)
            {
               param2.writeFloat(_loc4_.time);
               param2.writeFloat(_loc4_.x);
               param2.writeFloat(_loc4_.y);
               param2.writeFloat(_loc4_.z);
               param2.writeFloat(_loc4_.rotation.x);
               param2.writeFloat(_loc4_.rotation.y);
               param2.writeFloat(_loc4_.rotation.z);
               param2.writeFloat(_loc4_.rotation.w);
               param2.writeFloat(_loc4_.scaleX);
               param2.writeFloat(_loc4_.scaleY);
               param2.writeFloat(_loc4_.scaleZ);
            }
         }
      }
      
      private function readGeometry(param1:ByteArray, param2:Geometry) : void
      {
         var _loc9_:ByteArray = null;
         var _loc3_:int = param1.readInt();
         if(_loc3_ <= 0)
         {
            return;
         }
         var _loc4_:int = param1.readByte();
         var _loc5_:ByteArray = new ByteArray();
         param1.readBytes(_loc5_,0,4 * _loc3_ * _loc4_);
         var _loc6_:int = param1.readInt();
         var _loc7_:ByteArray = new ByteArray();
         param1.readBytes(_loc7_,0,6 * _loc6_);
         var _loc8_:int = param1.readByte();
         if(_loc8_ > 0)
         {
            _loc9_ = new ByteArray();
            param1.readBytes(_loc9_,0,8 * _loc8_ * _loc3_);
         }
         param2.uploadFromByteArrays(this.context3d,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_,_loc8_,_loc9_);
      }
      
      private function readNumberTrack(param1:ByteArray) : Track
      {
         var _loc7_:NumberKey = null;
         var _loc9_:NumberKey = null;
         var _loc2_:String = param1.readUTF();
         var _loc3_:String = param1.readUTF();
         var _loc4_:NumberTrack = new NumberTrack(_loc2_,_loc3_);
         var _loc5_:uint = param1.readUnsignedShort();
         if(_loc5_ == 0)
         {
            return _loc4_;
         }
         var _loc6_:Number = 0;
         var _loc8_:int = 0;
         while(_loc8_ < _loc5_)
         {
            _loc9_ = new NumberKey();
            _loc9_._time = param1.readFloat();
            _loc9_._value = param1.readFloat();
            if(_loc7_ == null)
            {
               _loc4_.keyFramesList = _loc9_;
            }
            else
            {
               _loc7_.next = _loc9_;
            }
            _loc7_ = _loc9_;
            _loc6_ = _loc9_._time > _loc6_ ? _loc9_._time : _loc6_;
            _loc8_++;
         }
         _loc4_._length = _loc6_;
         return _loc4_;
      }
      
      private function collectNodes(param1:Object3D, param2:int, param3:Vector.<CommonMaterial>, param4:Vector.<Node>, param5:Vector.<Geometry>) : void
      {
         var _loc8_:Object3D = null;
         var _loc9_:CommonMaterial = null;
         var _loc6_:Node = new Node(param2,param1);
         var _loc7_:int = int(param4.length);
         param4.push(_loc6_);
         if(param1 is Object3DContainer)
         {
            _loc8_ = Object3DContainer(param1).childrenList;
            while(_loc8_ != null)
            {
               this.collectNodes(_loc8_,_loc7_,param3,param4,param5);
               _loc8_ = _loc8_.next;
            }
         }
         else if(param1 is Mesh)
         {
            _loc6_.geometryIndex = param5.length;
            param5.push(Mesh(param1).geometry);
            _loc9_ = Mesh(param1).material as CommonMaterial;
            if(_loc9_ != null)
            {
               _loc6_.materialIndex = param3.indexOf(_loc9_);
               if(_loc6_.materialIndex == -1)
               {
                  _loc6_.materialIndex = param3.length;
                  param3.push(_loc9_);
               }
            }
         }
         else
         {
            _loc6_.geometryIndex = -2;
         }
      }
      
      private function emptyToNull(param1:String) : String
      {
         return param1 == "" ? null : param1;
      }
      
      private function writeAnimation(param1:AnimationClip, param2:Vector.<int>, param3:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Track = null;
         this.writeString(param1.name,param3);
         param3.writeFloat(param1.length);
         param3.writeShort(param1.numTracks);
         var _loc4_:int = 0;
         while(_loc4_ < param1.numTracks)
         {
            _loc6_ = param1.getTrackAt(_loc4_);
            if(_loc6_ is NumberTrack)
            {
               param3.writeByte(1);
               this.writeNumberTrack(NumberTrack(_loc6_),param3);
            }
            if(_loc6_ is TransformTrack)
            {
               param3.writeByte(2);
               this.writeTransformTrack(TransformTrack(_loc6_),param3);
            }
            _loc4_++;
         }
         param3.writeShort(param2.length);
         for each(_loc5_ in param2)
         {
            param3.writeInt(_loc5_);
         }
      }
      
      private function getNodeIndices(param1:Array, param2:Vector.<Node>) : Vector.<int>
      {
         var _loc5_:Object3D = null;
         var _loc3_:Vector.<int> = new Vector.<int>();
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = param1[_loc4_] as Object3D;
            if(_loc5_ != null)
            {
               _loc3_[_loc4_] = this.getNodeIndex(_loc5_,param2);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getObjectByName(param1:String) : Object3D
      {
         var _loc2_:Object3D = null;
         for each(_loc2_ in this.objects)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function readMaterial(param1:ByteArray, param2:CommonMaterial) : void
      {
         param2.flipY = true;
         param2.diffuseMapURL = this.emptyToNull(param1.readUTF());
         param2.opacityMapURL = this.emptyToNull(param1.readUTF());
         param2.normalMapURL = this.emptyToNull(param1.readUTF());
         param2.specularMapURL = this.emptyToNull(param1.readUTF());
         param2.emissionMapURL = this.emptyToNull(param1.readUTF());
         param2.repeat = param1.readBoolean();
         param2.glossiness = param1.readFloat();
      }
      
      public function createByteArray(param1:Vector.<Object3D>, param2:Vector.<AnimationClip>) : ByteArray
      {
         var _loc7_:int = 0;
         var _loc8_:AnimationClip = null;
         var _loc9_:Vector.<int> = null;
         var _loc3_:Vector.<CommonMaterial> = new Vector.<CommonMaterial>();
         var _loc4_:Vector.<Geometry> = new Vector.<Geometry>();
         var _loc5_:Vector.<Node> = new Vector.<Node>();
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            this.collectNodes(param1[_loc7_],-1,_loc3_,_loc5_,_loc4_);
            _loc7_++;
         }
         var _loc6_:ByteArray = new ByteArray();
         _loc6_.writeShort(_loc3_.length);
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            this.writeMaterial(_loc3_[_loc7_],_loc6_);
            _loc7_++;
         }
         _loc6_.writeShort(_loc4_.length);
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            this.writeGeometry(_loc4_[_loc7_],_loc6_);
            _loc7_++;
         }
         _loc6_.writeShort(_loc5_.length);
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            this.writeNode(_loc5_[_loc7_],_loc6_);
            _loc7_++;
         }
         if(param2 == null || param2.length == 0)
         {
            _loc6_.writeShort(0);
         }
         else
         {
            _loc6_.writeShort(param2.length);
            for each(_loc8_ in param2)
            {
               _loc9_ = this.getNodeIndices(_loc8_._objects,_loc5_);
               this.writeAnimation(_loc8_,_loc9_,_loc6_);
            }
         }
         return _loc6_;
      }
      
      private function writeNumberTrack(param1:NumberTrack, param2:ByteArray) : void
      {
         var _loc4_:NumberKey = null;
         this.writeString(param1.object,param2);
         this.writeString(param1.property,param2);
         var _loc3_:Vector.<Keyframe> = param1.keys;
         if(_loc3_ == null)
         {
            param2.writeShort(0);
         }
         else
         {
            param2.writeShort(_loc3_.length);
            for each(_loc4_ in _loc3_)
            {
               param2.writeFloat(_loc4_.time);
               param2.writeFloat(_loc4_._value);
            }
         }
      }
      
      private function readAnimations(param1:ByteArray, param2:Vector.<Object3D>) : void
      {
         var _loc5_:AnimationClip = null;
         var _loc6_:uint = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:uint = param1.readUnsignedShort();
         if(_loc3_ == 0)
         {
            return;
         }
         this.animations = new Vector.<AnimationClip>(_loc3_);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new AnimationClip(param1.readUTF());
            _loc5_.length = param1.readFloat();
            _loc6_ = param1.readUnsignedShort();
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc11_ = param1.readByte();
               if(_loc11_ == 1)
               {
                  _loc5_.addTrack(this.readNumberTrack(param1));
               }
               if(_loc11_ == 2)
               {
                  _loc5_.addTrack(this.readTransformTrack(param1));
               }
               _loc7_++;
            }
            _loc8_ = int(param1.readUnsignedShort());
            _loc9_ = [];
            _loc10_ = 0;
            while(_loc10_ < _loc8_)
            {
               _loc12_ = param1.readInt();
               if(_loc12_ > 0)
               {
                  _loc9_[_loc10_] = param2[_loc12_];
               }
               _loc10_++;
            }
            _loc5_.objects = _loc9_;
            this.animations[_loc4_] = _loc5_;
            _loc4_++;
         }
      }
      
      private function writeMaterial(param1:CommonMaterial, param2:ByteArray) : void
      {
         this.writeString(param1.diffuseMapURL,param2);
         this.writeString(param1.opacityMapURL,param2);
         this.writeString(param1.normalMapURL,param2);
         this.writeString(param1.specularMapURL,param2);
         this.writeString(param1.emissionMapURL,param2);
         param2.writeBoolean(param1.repeat);
         param2.writeFloat(param1.glossiness);
      }
      
      private function writeGeometry(param1:Geometry, param2:ByteArray) : void
      {
         var _loc5_:Vector.<Number> = null;
         var _loc6_:int = 0;
         var _loc7_:Number = NaN;
         var _loc8_:uint = 0;
         var _loc9_:Number = NaN;
         var _loc3_:GeometryData = param1.getGeometryData(true,true);
         var _loc4_:int = _loc3_.numVertices;
         param2.writeInt(_loc4_);
         if(_loc4_ > 0)
         {
            _loc5_ = _loc3_.vertices;
            _loc6_ = _loc3_.dwordsPerVertex;
            param2.writeByte(_loc6_);
            for each(_loc7_ in _loc5_)
            {
               param2.writeFloat(_loc7_);
            }
            param2.writeInt(_loc3_.faces.length / 3);
            for each(_loc8_ in _loc3_.faces)
            {
               param2.writeShort(_loc8_);
            }
            param2.writeByte(_loc3_.numAdditionalUVChannels);
            if(_loc3_.numAdditionalUVChannels > 0)
            {
               for each(_loc9_ in _loc3_.additionalUVs)
               {
                  param2.writeFloat(_loc9_);
               }
            }
         }
      }
      
      private function readTransformTrack(param1:ByteArray) : Track
      {
         var _loc5_:TransformKey = null;
         var _loc7_:TransformKey = null;
         var _loc2_:TransformTrack = new TransformTrack(param1.readUTF());
         var _loc3_:uint = param1.readUnsignedShort();
         if(_loc3_ == 0)
         {
            return _loc2_;
         }
         var _loc4_:Number = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc7_ = new TransformKey();
            _loc7_._time = param1.readFloat();
            _loc7_.x = param1.readFloat();
            _loc7_.y = param1.readFloat();
            _loc7_.z = param1.readFloat();
            _loc7_.rotation.x = param1.readFloat();
            _loc7_.rotation.y = param1.readFloat();
            _loc7_.rotation.z = param1.readFloat();
            _loc7_.rotation.w = param1.readFloat();
            _loc7_.scaleX = param1.readFloat();
            _loc7_.scaleY = param1.readFloat();
            _loc7_.scaleZ = param1.readFloat();
            if(_loc5_ == null)
            {
               _loc2_.keyFramesList = _loc7_;
            }
            else
            {
               _loc5_.next = _loc7_;
            }
            _loc5_ = _loc7_;
            _loc4_ = _loc7_._time > _loc4_ ? _loc7_._time : _loc4_;
            _loc6_++;
         }
         _loc2_._length = _loc4_;
         return _loc2_;
      }
      
      private function getNodeIndex(param1:Object3D, param2:Vector.<Node>) : int
      {
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            if(param2[_loc3_].object == param1)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return -1;
      }
      
      private function writeString(param1:String, param2:ByteArray) : void
      {
         param2.writeUTF(param1 == null ? "" : param1);
      }
      
      public function parseByteArray(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc7_:CommonMaterial = null;
         var _loc8_:Geometry = null;
         var _loc9_:Object3D = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:Mesh = null;
         var _loc3_:uint = param1.readUnsignedShort();
         this.materials = new Vector.<Material>(_loc3_);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc7_ = new CommonMaterial();
            this.readMaterial(param1,_loc7_);
            this.materials[_loc2_] = _loc7_;
            _loc2_++;
         }
         var _loc4_:uint = param1.readUnsignedShort();
         var _loc5_:Vector.<Geometry> = new Vector.<Geometry>(_loc4_);
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            _loc8_ = new Geometry();
            this.readGeometry(param1,_loc8_);
            _loc5_[_loc2_] = _loc8_;
            _loc2_++;
         }
         var _loc6_:uint = param1.readUnsignedShort();
         this.objects = new Vector.<Object3D>(_loc6_);
         this.rootObjects = new Vector.<Object3D>();
         _loc2_ = 0;
         while(_loc2_ < _loc6_)
         {
            _loc10_ = param1.readInt();
            _loc11_ = param1.readInt();
            _loc12_ = param1.readInt();
            if(_loc10_ >= 0)
            {
               _loc13_ = new Mesh();
               _loc13_.geometry = _loc5_[_loc10_];
               if(_loc12_ > -1)
               {
                  _loc13_.material = this.materials[_loc12_];
               }
               _loc9_ = _loc13_;
            }
            else if(_loc10_ == -1)
            {
               _loc9_ = new Object3DContainer();
            }
            else if(_loc10_ == -2)
            {
               _loc9_ = new Object3D();
            }
            if(_loc11_ == -1)
            {
               this.rootObjects.push(_loc9_);
            }
            else
            {
               Object3DContainer(this.objects[_loc11_]).addChild(_loc9_);
            }
            _loc9_.x = param1.readFloat();
            _loc9_.y = param1.readFloat();
            _loc9_.z = param1.readFloat();
            _loc9_.rotationX = param1.readFloat();
            _loc9_.rotationY = param1.readFloat();
            _loc9_.rotationZ = param1.readFloat();
            _loc9_.scaleX = param1.readFloat();
            _loc9_.scaleY = param1.readFloat();
            _loc9_.scaleZ = param1.readFloat();
            _loc9_.boundMinX = param1.readFloat();
            _loc9_.boundMaxX = param1.readFloat();
            _loc9_.boundMinY = param1.readFloat();
            _loc9_.boundMaxY = param1.readFloat();
            _loc9_.boundMinZ = param1.readFloat();
            _loc9_.boundMaxZ = param1.readFloat();
            _loc9_.name = this.emptyToNull(param1.readUTF());
            this.objects[_loc2_] = _loc9_;
            _loc2_++;
         }
         this.readAnimations(param1,this.objects);
      }
   }
}

import alternativa.engine3d.core.Object3D;

class Node
{
   
   public var geometryIndex:int = -1;
   
   public var parentIndex:int;
   
   public var materialIndex:int = -1;
   
   public var object:Object3D;
   
   public function Node(param1:int, param2:Object3D)
   {
      super();
      this.parentIndex = param1;
      this.object = param2;
   }
}
