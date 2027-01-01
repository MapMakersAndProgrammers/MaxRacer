package alternativa.engine3d.core
{
   import alternativa.engine3d.materials.AGALMiniAssembler;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DProgramType;
   import flash.display3D.Context3DVertexBufferFormat;
   import flash.display3D.Program3D;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class Fog
   {
      
      public var color:Vector.<Number> = Vector.<Number>([0,0,0,1]);
      
      public var near:Number;
      
      public var far:Number;
      
      public function Fog(param1:Number, param2:Number, param3:Number = 0, param4:Number = 0, param5:Number = 0)
      {
         super();
         this.near = param1;
         this.far = param2;
         this.color[0] = param3;
         this.color[1] = param4;
         this.color[2] = param5;
      }
      
      alternativa3d function getMeshProgram(param1:Camera3D, param2:Context3D) : Program3D
      {
         var _loc4_:Program3D = param1.context3dCachedPrograms["meshFog"];
         if(_loc4_ == null)
         {
            _loc4_ = this.initMeshProgram(param1,param2);
            param1.context3dCachedPrograms["meshFog"] = _loc4_;
         }
         return _loc4_;
      }
      
      alternativa3d function evaluateVertexShader(param1:String, param2:String, param3:uint, param4:uint, param5:String = "va0") : String
      {
         return "dp4 " + param2 + ".x, " + param5 + ", vc" + param3.toString() + "\n" + "mul " + param1 + ".x, " + param2 + ".x, vc" + param4.toString() + ".y \n" + "mov " + param1 + ".yzw, vc" + param4.toString() + ".yzw \n";
      }
      
      alternativa3d function initMeshProgram(param1:Camera3D, param2:Context3D) : Program3D
      {
         var _loc3_:String = "dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \ndp4 vt0.x, va0, vc4 \nmul vt0.x, vt0.x, vc5.y \nsub v0.x, vc5.w, vt0.x \nmov v0.yzw, vc5.yzw \n";
         var _loc4_:String = "mov ft0, fc0 \nsat ft0.w, v0.x \nmov oc, ft0";
         var _loc5_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,_loc3_,false);
         var _loc6_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,_loc4_,false);
         var _loc7_:Program3D = param2.createProgram();
         _loc7_.upload(_loc5_,_loc6_);
         return _loc7_;
      }
      
      alternativa3d function meshProgramSetup(param1:Context3D, param2:Mesh) : void
      {
         param1.setVertexBufferAt(0,param2.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         this.evaluateProgramSetup(param1,param2,4,5,0);
      }
      
      alternativa3d function evaluateFragmentShader(param1:String, param2:String, param3:String, param4:String, param5:uint) : String
      {
         return "sat " + param3 + ".x, " + param1 + ".x \n" + "sub " + param3 + ".y, fc" + param5.toString() + ".w, " + param3 + ".x \n" + "mul " + param4 + ", " + param2 + ", " + param3 + ".x \n" + "mul " + param3 + ", fc" + param5.toString() + ", " + param3 + ".y \n" + "add " + param2 + ".xyz, " + param3 + ".xyz, " + param4 + ".xyz \n";
      }
      
      alternativa3d function evaluateProgramSetup(param1:Context3D, param2:Object3D, param3:uint, param4:uint, param5:uint) : void
      {
         var _loc6_:Number = this.near;
         var _loc7_:Number = this.far;
         var _loc8_:Vector.<Number> = param2.cameraMatrix.rawData;
         _loc8_[0] = _loc8_[2];
         _loc8_[1] = _loc8_[6];
         _loc8_[2] = _loc8_[10];
         _loc8_[3] = _loc8_[14] - _loc7_;
         param1.setProgramConstantsFromVector(Context3DProgramType.VERTEX,param3,_loc8_,1);
         param1.setProgramConstantsFromVector(Context3DProgramType.VERTEX,param4,Vector.<Number>([_loc6_ - _loc7_,1 / (_loc6_ - _loc7_),0,1]),1);
         param1.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,param5,this.color,1);
      }
   }
}

