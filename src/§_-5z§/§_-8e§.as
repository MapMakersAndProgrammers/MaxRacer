package §_-5z§
{
   import §_-5k§.§_-9f§;
   import §_-KU§.§_-OW§;
   import §_-LB§.§_-1i§;
   import §_-LB§.§_-1v§;
   import §_-OH§.§_-7z§;
   import §_-OH§.§_-Cs§;
   import §_-OH§.§_-P§;
   import §_-U§.Object3D;
   import alternativa.engine3d.alternativa3d;
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   
   use namespace collada;
   use namespace alternativa3d;
   
   public class §_-8e§ extends §_-Jq§
   {
      
      private var §_-GE§:Vector.<§_-Ot§>;
      
      public var §_-MJ§:§_-8e§;
      
      public var scene:§_-BK§;
      
      public var §_-0l§:Vector.<§_-AV§>;
      
      private var §in §:Vector.<§_-Y§>;
      
      public var §_-7u§:Vector.<§_-AV§>;
      
      public var parent:§_-8e§;
      
      public var nodes:Vector.<§_-8e§>;
      
      public var skinOrTopmostJoint:Boolean = false;
      
      public function §_-8e§(param1:XML, param2:§_-5Y§, param3:§_-BK§ = null, param4:§_-8e§ = null)
      {
         super(param1,param2);
         this.scene = param3;
         this.parent = param4;
         this.§_-4f§();
      }
      
      private function §true§(param1:§_-OW§, param2:Vector.<§_-7z§>) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = int(param2.length);
         while(_loc3_ < _loc4_)
         {
            param1.§_-3s§(param2[_loc3_]);
            _loc3_++;
         }
      }
      
      public function §_-DA§(param1:Object3D, param2:Matrix3D = null, param3:Matrix3D = null) : Object3D
      {
         var _loc4_:Matrix3D = this.§_-AP§(param2);
         if(param3 != null)
         {
            _loc4_.append(param3);
         }
         param1.matrix = _loc4_;
         return param1;
      }
      
      override protected function parseImplementation() : Boolean
      {
         this.§_-0l§ = this.§_-Ld§();
         this.§_-7u§ = this.§_-IQ§();
         return true;
      }
      
      private function §_-F3§(param1:Vector.<§_-7z§>, param2:Vector.<§_-7z§>) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = int(param1.length);
         while(_loc3_ < _loc4_)
         {
            param2.push(param1[_loc3_]);
            _loc3_++;
         }
      }
      
      private function §_-Dn§(param1:String) : §_-Y§
      {
         var _loc4_:§_-Y§ = null;
         var _loc2_:int = 0;
         var _loc3_:int = int(this.§in §.length);
         while(_loc2_ < _loc3_)
         {
            _loc4_ = this.§in §[_loc2_];
            _loc4_.§_-JN§();
            if(_loc4_.§_-Nc§ == param1)
            {
               return _loc4_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function §_-Gz§(param1:Object3D = null) : §_-OW§
      {
         if(this.§in § == null || !this.§_-HI§())
         {
            return null;
         }
         var _loc2_:§_-Y§ = this.§_-Dn§(§_-Y§.§_-Fw§);
         if(_loc2_ != null)
         {
            return this.§_-Dd§(_loc2_.§_-Ao§);
         }
         var _loc3_:§_-OW§ = new §_-OW§();
         var _loc4_:Vector.<Vector3D> = param1 != null ? null : this.§_-AP§().decompose();
         _loc2_ = this.§_-Dn§(§_-Y§.§_-Os§);
         if(_loc2_ != null)
         {
            this.§true§(_loc3_,_loc2_.§_-Ao§);
         }
         else
         {
            _loc2_ = this.§_-Dn§(§_-Y§.§super§);
            if(_loc2_ != null)
            {
               this.§true§(_loc3_,_loc2_.§_-Ao§);
            }
            else
            {
               _loc3_.§_-3s§(this.§_-7§("x",param1 == null ? _loc4_[0].x : param1.x));
            }
            _loc2_ = this.§_-Dn§(§_-Y§.§_-1R§);
            if(_loc2_ != null)
            {
               this.§true§(_loc3_,_loc2_.§_-Ao§);
            }
            else
            {
               _loc3_.§_-3s§(this.§_-7§("y",param1 == null ? _loc4_[0].y : param1.y));
            }
            _loc2_ = this.§_-Dn§(§_-Y§.§_-3i§);
            if(_loc2_ != null)
            {
               this.§true§(_loc3_,_loc2_.§_-Ao§);
            }
            else
            {
               _loc3_.§_-3s§(this.§_-7§("z",param1 == null ? _loc4_[0].z : param1.z));
            }
         }
         _loc2_ = this.§_-Dn§(§_-Y§.§_-37§);
         if(_loc2_ != null)
         {
            this.§true§(_loc3_,_loc2_.§_-Ao§);
         }
         else
         {
            _loc3_.§_-3s§(this.§_-7§("rotationX",param1 == null ? _loc4_[1].x : param1.rotationX));
         }
         _loc2_ = this.§_-Dn§(§_-Y§.§_-9V§);
         if(_loc2_ != null)
         {
            this.§true§(_loc3_,_loc2_.§_-Ao§);
         }
         else
         {
            _loc3_.§_-3s§(this.§_-7§("rotationY",param1 == null ? _loc4_[1].y : param1.rotationY));
         }
         _loc2_ = this.§_-Dn§(§_-Y§.§_-Oj§);
         if(_loc2_ != null)
         {
            this.§true§(_loc3_,_loc2_.§_-Ao§);
         }
         else
         {
            _loc3_.§_-3s§(this.§_-7§("rotationZ",param1 == null ? _loc4_[1].z : param1.rotationZ));
         }
         _loc2_ = this.§_-Dn§(§_-Y§.§_-HS§);
         if(_loc2_ != null)
         {
            this.§true§(_loc3_,_loc2_.§_-Ao§);
         }
         else
         {
            _loc2_ = this.§_-Dn§(§_-Y§.§_-D9§);
            if(_loc2_ != null)
            {
               this.§true§(_loc3_,_loc2_.§_-Ao§);
            }
            else
            {
               _loc3_.§_-3s§(this.§_-7§("scaleX",param1 == null ? _loc4_[2].x : param1.scaleX));
            }
            _loc2_ = this.§_-Dn§(§_-Y§.§_-4-§);
            if(_loc2_ != null)
            {
               this.§true§(_loc3_,_loc2_.§_-Ao§);
            }
            else
            {
               _loc3_.§_-3s§(this.§_-7§("scaleY",param1 == null ? _loc4_[2].y : param1.scaleY));
            }
            _loc2_ = this.§_-Dn§(§_-Y§.§_-8n§);
            if(_loc2_ != null)
            {
               this.§true§(_loc3_,_loc2_.§_-Ao§);
            }
            else
            {
               _loc3_.§_-3s§(this.§_-7§("scaleZ",param1 == null ? _loc4_[2].z : param1.scaleZ));
            }
         }
         if(_loc3_.§_-No§ > 0)
         {
            return _loc3_;
         }
         return null;
      }
      
      public function §_-2e§(param1:§_-Ot§) : void
      {
         if(this.§_-GE§ == null)
         {
            this.§_-GE§ = new Vector.<§_-Ot§>();
         }
         this.§_-GE§.push(param1);
      }
      
      private function §_-HI§() : Boolean
      {
         var _loc3_:§_-Y§ = null;
         var _loc4_:Boolean = false;
         var _loc1_:int = 0;
         var _loc2_:int = int(this.§in §.length);
         while(_loc1_ < _loc2_)
         {
            _loc3_ = this.§in §[_loc1_];
            _loc3_.§_-JN§();
            _loc4_ = _loc3_.§_-Nc§ == §_-Y§.§_-Fw§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-Os§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§super§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-1R§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-3i§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-37§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-9V§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-Oj§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-HS§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-D9§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-4-§;
            _loc4_ = (_loc4_) || _loc3_.§_-Nc§ == §_-Y§.§_-8n§;
            if(_loc4_)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      private function §_-4f§() : void
      {
         var _loc4_:§_-8e§ = null;
         var _loc1_:XMLList = data.node;
         var _loc2_:int = _loc1_.length();
         this.nodes = new Vector.<§_-8e§>(_loc2_);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new §_-8e§(_loc1_[_loc3_],§_-6v§,this.scene,this);
            if(_loc4_.id != null)
            {
               §_-6v§.nodes[_loc4_.id] = _loc4_;
            }
            this.nodes[_loc3_] = _loc4_;
            _loc3_++;
         }
      }
      
      internal function registerInstanceControllers() : void
      {
         var _loc2_:int = 0;
         var _loc4_:XML = null;
         var _loc5_:§_-Ot§ = null;
         var _loc6_:Vector.<§_-8e§> = null;
         var _loc7_:int = 0;
         var _loc8_:§_-8e§ = null;
         var _loc9_:int = 0;
         var _loc1_:XMLList = data.instance_controller;
         var _loc3_:int = _loc1_.length();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.skinOrTopmostJoint = true;
            _loc4_ = _loc1_[_loc2_];
            _loc5_ = new §_-Ot§(_loc4_,§_-6v§,this);
            if(_loc5_.§_-JN§())
            {
               _loc6_ = _loc5_.§_-3B§;
               _loc7_ = int(_loc6_.length);
               if(_loc7_ > 0)
               {
                  _loc8_ = _loc6_[0];
                  _loc8_.§_-2e§(_loc5_);
                  if(this.§_-MJ§ == null)
                  {
                     this.§_-MJ§ = _loc8_;
                  }
                  _loc9_ = 0;
                  while(_loc9_ < _loc7_)
                  {
                     _loc6_[_loc9_].skinOrTopmostJoint = true;
                     _loc9_++;
                  }
               }
            }
            _loc2_++;
         }
         _loc3_ = int(this.nodes.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.nodes[_loc2_].registerInstanceControllers();
            _loc2_++;
         }
      }
      
      public function §_-IQ§() : Vector.<§_-AV§>
      {
         var _loc5_:XML = null;
         var _loc6_:§_-0Z§ = null;
         var _loc7_:§_-Dg§ = null;
         var _loc8_:§_-9f§ = null;
         var _loc9_:Matrix3D = null;
         var _loc10_:Vector.<§_-1v§> = null;
         var _loc11_:int = 0;
         var _loc12_:§_-1v§ = null;
         var _loc1_:Vector.<§_-AV§> = new Vector.<§_-AV§>();
         var _loc2_:XMLList = data.children();
         var _loc3_:int = 0;
         var _loc4_:int = _loc2_.length();
         while(_loc3_ < _loc4_)
         {
            _loc5_ = _loc2_[_loc3_];
            switch(_loc5_.localName())
            {
               case "instance_light":
                  _loc6_ = §_-6v§.findLight(_loc5_.@url[0]);
                  if(_loc6_ != null)
                  {
                     _loc8_ = _loc6_.§_-Lm§();
                     if(_loc8_ != null)
                     {
                        _loc8_.name = name;
                        if(_loc6_.§_-Hg§)
                        {
                           _loc9_ = new Matrix3D();
                           _loc9_.appendRotation(180,Vector3D.X_AXIS);
                           _loc1_.push(new §_-AV§(this.§_-DA§(_loc8_,_loc9_)));
                        }
                        else
                        {
                           _loc1_.push(this.§_-Gj§(this.§_-DA§(_loc8_)));
                        }
                     }
                  }
                  else
                  {
                     §_-6v§.logger.logNotFoundError(_loc5_.@url[0]);
                  }
                  break;
               case "instance_geometry":
                  _loc7_ = §_-6v§.findGeometry(_loc5_.@url[0]);
                  if(_loc7_ != null)
                  {
                     _loc7_.§_-JN§();
                     _loc10_ = _loc7_.§_-LJ§(this.§_-9x§(_loc5_));
                     _loc11_ = 0;
                     while(_loc11_ < _loc10_.length)
                     {
                        _loc12_ = _loc10_[_loc11_];
                        _loc12_.name = name;
                        _loc1_.push(this.§_-Gj§(this.§_-DA§(_loc12_)));
                        _loc11_++;
                     }
                  }
                  else
                  {
                     §_-6v§.logger.logNotFoundError(_loc5_.@url[0]);
                  }
                  break;
               case "instance_node":
                  §_-6v§.logger.logInstanceNodeError(_loc5_);
            }
            _loc3_++;
         }
         return _loc1_.length > 0 ? _loc1_ : null;
      }
      
      public function §_-0v§(param1:§_-Y§) : void
      {
         if(this.§in § == null)
         {
            this.§in § = new Vector.<§_-Y§>();
         }
         this.§in §.push(param1);
      }
      
      public function §_-Ld§() : Vector.<§_-AV§>
      {
         var _loc4_:§_-Ot§ = null;
         var _loc5_:§_-AV§ = null;
         var _loc6_:§_-1i§ = null;
         if(this.§_-GE§ == null)
         {
            return null;
         }
         var _loc1_:Vector.<§_-AV§> = new Vector.<§_-AV§>();
         var _loc2_:int = 0;
         var _loc3_:int = int(this.§_-GE§.length);
         while(_loc2_ < _loc3_)
         {
            _loc4_ = this.§_-GE§[_loc2_];
            _loc4_.§_-JN§();
            _loc5_ = _loc4_.§_-Eq§(this.§_-9x§(_loc4_.data));
            if(_loc5_ != null)
            {
               _loc6_ = §_-1i§(_loc5_.object);
               _loc6_.name = _loc4_.node.name;
               _loc1_.push(_loc5_);
            }
            _loc2_++;
         }
         return _loc1_.length > 0 ? _loc1_ : null;
      }
      
      public function getNodeBySid(param1:String) : §_-8e§
      {
         var _loc5_:int = 0;
         var _loc6_:Vector.<Vector.<§_-8e§>> = null;
         var _loc7_:Vector.<§_-8e§> = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:§_-8e§ = null;
         if(param1 == this.sid)
         {
            return this;
         }
         var _loc2_:Vector.<Vector.<§_-8e§>> = new Vector.<Vector.<§_-8e§>>();
         var _loc3_:Vector.<Vector.<§_-8e§>> = new Vector.<Vector.<§_-8e§>>();
         _loc2_.push(this.nodes);
         var _loc4_:int = int(_loc2_.length);
         loop0:
         while(_loc4_ > 0)
         {
            _loc5_ = 0;
            loop1:
            while(true)
            {
               if(_loc5_ >= _loc4_)
               {
                  _loc6_ = _loc2_;
                  _loc2_ = _loc3_;
                  _loc3_ = _loc6_;
                  _loc3_.length = 0;
                  _loc4_ = int(_loc2_.length);
                  continue loop0;
               }
               _loc7_ = _loc2_[_loc5_];
               _loc8_ = int(_loc7_.length);
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  _loc10_ = _loc7_[_loc9_];
                  if(_loc10_.sid == param1)
                  {
                     break loop1;
                  }
                  if(_loc10_.nodes.length > 0)
                  {
                     _loc3_.push(_loc10_.nodes);
                  }
                  _loc9_++;
               }
               _loc5_++;
            }
            return _loc10_;
         }
         return null;
      }
      
      private function §_-9x§(param1:XML) : Object
      {
         var _loc6_:§_-8J§ = null;
         var _loc2_:Object = new Object();
         var _loc3_:XMLList = param1.bind_material.technique_common.instance_material;
         var _loc4_:int = 0;
         var _loc5_:int = _loc3_.length();
         while(_loc4_ < _loc5_)
         {
            _loc6_ = new §_-8J§(_loc3_[_loc4_],§_-6v§);
            _loc2_[_loc6_.symbol] = _loc6_;
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function §_-7§(param1:String, param2:Number) : §_-7z§
      {
         var _loc3_:§_-Cs§ = new §_-Cs§(this.§_-D7§,param1);
         _loc3_.§else §(0,param2);
         return _loc3_;
      }
      
      public function §_-24§() : §_-P§
      {
         var _loc1_:§_-P§ = new §_-P§(this.§_-D7§);
         _loc1_.§else §(0,this.§_-AP§());
         return _loc1_;
      }
      
      public function §_-Gj§(param1:Object3D) : §_-AV§
      {
         var _loc2_:§_-OW§ = this.§_-Gz§(param1);
         if(_loc2_ == null)
         {
            return new §_-AV§(param1);
         }
         param1.name = this.§_-D7§;
         _loc2_.§_-3O§(param1);
         return new §_-AV§(param1,_loc2_);
      }
      
      private function §_-AP§(param1:Matrix3D = null) : Matrix3D
      {
         var _loc3_:Array = null;
         var _loc6_:XML = null;
         var _loc7_:XML = null;
         var _loc2_:Matrix3D = param1 == null ? new Matrix3D() : param1;
         var _loc4_:XMLList = data.children();
         var _loc5_:* = int(_loc4_.length() - 1);
         for(; _loc5_ >= 0; _loc5_--)
         {
            _loc6_ = _loc4_[_loc5_];
            _loc7_ = _loc6_.@sid[0];
            if(_loc7_ != null && _loc7_.toString() == "post-rotationY")
            {
               continue;
            }
            switch(_loc6_.localName())
            {
               case "scale":
                  _loc3_ = §_-D-§(_loc6_);
                  _loc2_.appendScale(_loc3_[0],_loc3_[1],_loc3_[2]);
                  break;
               case "rotate":
                  _loc3_ = §_-D-§(_loc6_);
                  _loc2_.appendRotation(_loc3_[3],new Vector3D(_loc3_[0],_loc3_[1],_loc3_[2]));
                  break;
               case "translate":
                  _loc3_ = §_-D-§(_loc6_);
                  _loc2_.appendTranslation(_loc3_[0],_loc3_[1],_loc3_[2]);
                  break;
               case "matrix":
                  _loc3_ = §_-D-§(_loc6_);
                  _loc2_.append(new Matrix3D(Vector.<Number>([_loc3_[0],_loc3_[4],_loc3_[8],_loc3_[12],_loc3_[1],_loc3_[5],_loc3_[9],_loc3_[13],_loc3_[2],_loc3_[6],_loc3_[10],_loc3_[14],_loc3_[3],_loc3_[7],_loc3_[11],_loc3_[15]])));
                  break;
               case "skew":
                  §_-6v§.logger.logSkewError(_loc6_);
                  break;
               case "lookat":
            }
         }
         return _loc2_;
      }
      
      private function §_-Dd§(param1:Vector.<§_-7z§>) : §_-OW§
      {
         var _loc2_:§_-OW§ = new §_-OW§();
         var _loc3_:int = 0;
         var _loc4_:int = int(param1.length);
         while(_loc3_ < _loc4_)
         {
            _loc2_.§_-3s§(param1[_loc3_]);
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function get §_-D7§() : String
      {
         var _loc1_:String = this.name;
         return _loc1_ == null ? this.id : _loc1_;
      }
      
      public function get layer() : String
      {
         var _loc1_:XML = data.@layer[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
   }
}

