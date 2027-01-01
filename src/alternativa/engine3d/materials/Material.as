package alternativa.engine3d.materials
{
   import alternativa.engine3d.lights.DirectionalLight;
   import alternativa.engine3d.objects.Skin;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.objects.Joint;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DBlendFactor;
   import flash.display3D.Context3DProgramType;
   import flash.display3D.Context3DTriangleFace;
   import flash.display3D.Context3DVertexBufferFormat;
   import flash.display3D.IndexBuffer3D;
   import flash.display3D.Program3D;
   import flash.display3D.VertexBuffer3D;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class Material
   {
      
      private static var omniShadowMapProgram:Program3D;
      
      alternativa3d var castShadow:Boolean = false;
      
      public var name:String;
      
      public function Material()
      {
         super();
      }
      
      private static function initMeshInOmniShadowMapProgram(param1:Context3D) : Program3D
      {
         var _loc2_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"m44 op, va0, vc0 \nm44 vt0, va0, vc4 \nmul vt0, vt0, vc8.x \nmov v0, vt0 \n",false);
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"mov ft0.zw, fc0.z \ndp3 ft1.w, v0.xyz, v0.xyz \nfrc ft0.y, ft1.w \nsub ft0.x, ft1.w, ft0.y \nmul ft0.x, ft0.x, fc0.x \nmov oc, ft0 \n",false);
         var _loc4_:Program3D = param1.createProgram();
         _loc4_.upload(_loc2_,_loc3_);
         return _loc4_;
      }
      
      alternativa3d function get isTransparent() : Boolean
      {
         return false;
      }
      
      alternativa3d function drawSkin(skin:Skin, camera:Camera3D, joints:Vector.<Joint>, numJoints:int, maxJoints:int, vertexBuffer:VertexBuffer3D, indexBuffer:IndexBuffer3D, numTriangles:int) : void
      {
      }
      
      alternativa3d function drawMeshInShadowMap(mesh:Mesh, camera:Camera3D, light:DirectionalLight) : void
      {
         var _loc4_:Context3D = camera.view._context3d;
         var _loc5_:String = "Smesh" + (DirectionalLight.name_K9 ? "M" : "m");
         var _loc6_:Program3D = camera.context3dCachedPrograms[_loc5_];
         if(_loc6_ == null)
         {
            _loc6_ = this.initMeshInShadowMapProgram(_loc4_,light);
            camera.context3dCachedPrograms[_loc5_] = _loc6_;
         }
         _loc4_.setProgram(_loc6_);
         this.meshProjectionShaderSetup(_loc4_,mesh);
         _loc4_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,light.options,1);
         camera.view.clearUnusedTextures(0);
         _loc4_.setCulling(Context3DTriangleFace.BACK);
         _loc4_.drawTriangles(mesh.geometry.indexBuffer,0,mesh.geometry.numTriangles);
         ++camera.numDraws;
         camera.numTriangles += mesh.geometry.numTriangles;
      }
      
      alternativa3d function meshProjectionShader(result4:String) : String
      {
         return "dp4 " + result4 + ".x, va0, vc0 \n" + "dp4 " + result4 + ".y, va0, vc1 \n" + "dp4 " + result4 + ".z, va0, vc2 \n" + "dp4 " + result4 + ".w, va0, vc3 \n";
      }
      
      alternativa3d function update(context3d:Context3D) : void
      {
      }
      
      private function initMeshInShadowMapProgram(param1:Context3D, param2:DirectionalLight) : Program3D
      {
         var _loc4_:String = null;
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,this.meshProjectionShader("vt0") + "mov v0, vt0 \n" + "mov op, vt0 \n",false);
         if(DirectionalLight.name_K9)
         {
            _loc4_ = "mov ft0, v0.z \n";
         }
         else
         {
            _loc4_ = "mov ft0.x, v0.z \nmul ft0.x, ft0.x, fc0.x \nexp ft0, ft0.x \n";
         }
         _loc4_ += "mov oc, ft0";
         var _loc5_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,_loc4_,false);
         var _loc6_:Program3D = param1.createProgram();
         _loc6_.upload(_loc3_,_loc5_);
         return _loc6_;
      }
      
      alternativa3d function skinProjectionShaderSetup(context3d:Context3D, joints:Vector.<Joint>, numJoints:uint, vertexBuffer:VertexBuffer3D) : void
      {
         var _loc5_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Joint = null;
         context3d.setVertexBufferAt(0,vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         var _loc6_:int = int(numJoints / 4);
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            context3d.setVertexBufferAt(2 + _loc5_,vertexBuffer,5 + 4 * _loc5_,Context3DVertexBufferFormat.FLOAT_4);
            _loc5_++;
         }
         if(4 * _loc6_ < numJoints)
         {
            switch(numJoints - 4 * _loc6_)
            {
               case 1:
                  _loc7_ = Context3DVertexBufferFormat.FLOAT_1;
                  break;
               case 2:
                  _loc7_ = Context3DVertexBufferFormat.FLOAT_2;
                  break;
               case 3:
                  _loc7_ = Context3DVertexBufferFormat.FLOAT_3;
            }
            context3d.setVertexBufferAt(2 + _loc6_,vertexBuffer,5 + 4 * _loc6_,_loc7_);
         }
         _loc5_ = 0;
         while(_loc5_ < numJoints)
         {
            _loc8_ = joints[_loc5_];
            context3d.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,4 * _loc5_,_loc8_.cameraMatrix,true);
            _loc5_++;
         }
      }
      
      alternativa3d function reset() : void
      {
      }
      
      alternativa3d function skinProjectionShader(numJoints:uint, result4:String, vt4_1:String, vt4_2:String) : String
      {
         var _loc9_:int = 0;
         var _loc5_:String = "dp4 " + vt4_1 + ".x, va0, vc0 \n" + "dp4 " + vt4_1 + ".y, va0, vc1 \n" + "dp4 " + vt4_1 + ".z, va0, vc2 \n" + "dp4 " + vt4_1 + ".w, va0, vc3 \n" + "mul " + vt4_2 + ", vt0, va2.x \n";
         var _loc6_:Array = ["x","y","z","w"];
         var _loc8_:int = 1;
         while(_loc8_ < numJoints)
         {
            _loc9_ = 4 * _loc8_;
            _loc5_ += "dp4 " + vt4_1 + ".x, va0, vc" + _loc9_ + " \n";
            _loc5_ = _loc5_ + ("dp4 " + vt4_1 + ".y, va0, vc" + int(_loc9_ + 1) + " \n");
            _loc5_ = _loc5_ + ("dp4 " + vt4_1 + ".z, va0, vc" + int(_loc9_ + 2) + " \n");
            _loc5_ = _loc5_ + ("dp4 " + vt4_1 + ".w, va0, vc" + int(_loc9_ + 3) + " \n");
            _loc5_ = _loc5_ + ("mul " + vt4_1 + ", vt0, va" + int(int(_loc8_ / 4) + 2) + "." + _loc6_[int(_loc8_ % 4)] + " \n");
            _loc5_ = _loc5_ + ("add " + vt4_2 + ", vt1, vt0 \n");
            _loc8_++;
         }
         return _loc5_ + ("mov " + result4 + ", " + vt4_2 + " \n");
      }
      
      alternativa3d function drawMeshInOmniShadowMap(param1:Mesh, param2:Camera3D) : void
      {
         var _loc3_:Context3D = param2.view._context3d;
         if(omniShadowMapProgram == null)
         {
            omniShadowMapProgram = initMeshInOmniShadowMapProgram(_loc3_);
         }
         _loc3_.setProgram(omniShadowMapProgram);
         _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         _loc3_.setCulling(Context3DTriangleFace.BACK);
         _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,4,param1.cameraMatrix,true);
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,8,Vector.<Number>([Math.sqrt(255) / param2.farClipping,0,0,1]));
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,Vector.<Number>([0.00392156862745098,0,0,1]));
         _loc3_.drawTriangles(param1.geometry.indexBuffer,0,param1.geometry.numTriangles);
      }
      
      alternativa3d function drawMesh(mesh:Mesh, camera:Camera3D) : void
      {
      }
      
      alternativa3d function meshProjectionShaderSetup(context3d:Context3D, mesh:Mesh) : void
      {
         context3d.setVertexBufferAt(0,mesh.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         context3d.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,mesh.projectionMatrix,true);
      }
      
      alternativa3d function skinProjectionShaderClean(context3d:Context3D, numJoints:uint) : void
      {
         var _loc3_:int = int(numJoints / 4);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            context3d.setVertexBufferAt(2 + _loc4_,null);
            _loc4_++;
         }
         if(4 * _loc3_ < numJoints)
         {
            context3d.setVertexBufferAt(2 + _loc3_,null);
         }
      }
   }
}

Joint;

