package classes
{
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.materials.AGALMiniAssembler;
   import alternativa.engine3d.objects.Mesh;
   import alternativa.engine3d.core.Camera3D;
   import alternativa.engine3d.core.View;
   import alternativa.engine3d.alternativa3d;
   import flash.display3D.Context3D;
   import flash.display3D.Context3DBlendFactor;
   import flash.display3D.Context3DProgramType;
   import flash.display3D.Context3DTriangleFace;
   import flash.display3D.Context3DVertexBufferFormat;
   import flash.display3D.Program3D;
   import flash.display3D.textures.CubeTexture;
   import flash.display3D.textures.Texture;
   import flash.geom.Matrix3D;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class MapMaterial extends Material
   {
      
      private static var reflectionProgram:Program3D;
      
      private static var lightMapProgram:Program3D;
      
      private static var environmentMap:CubeTexture;
      
      [Embed(source="/_assets/6_classes.§_-BV§.jpg")]
      private static const ENVIRONMENT_LEFT:Class;
      
      [Embed(source="/_assets/22_classes.§_-78§.jpg")]
      private static const ENVIRONMENT_RIGHT:Class;
      
      [Embed(source="/_assets/2_classes.§_-2C§.jpg")]
      private static const ENVIRONMENT_BACK:Class;
      
      [Embed(source="/_assets/46_classes.§true §.jpg")]
      private static const ENVIRONMENT_FRONT:Class;
      
      [Embed(source="/_assets/29_classes.§_-Fr§.jpg")]
      private static const ENVIRONMENT_BOTTOM:Class;
      
      [Embed(source="/_assets/38_classes.§_-13§.jpg")]
      private static const ENVIRONMENT_TOP:Class;
      
      private static var globalMatrix:Matrix3D = new Matrix3D();
      
      private static var positionConstant:Vector.<Number> = new Vector.<Number>(4);
      
      private static var constant:Vector.<Number> = Vector.<Number>([1,0,0,0.4]);
      
      public var lightMapTexture:Texture;
      
      public var specularTexture:Texture;
      
      public var diffuseTexture:Texture;
      
      public function MapMaterial(param1:View, param2:Texture, param3:Texture, param4:Texture = null)
      {
         super();
         if(lightMapProgram == null)
         {
            lightMapProgram = initLightMapProgram(param1.context3d);
         }
         if(reflectionProgram == null)
         {
            reflectionProgram = initReflectionProgram(param1.context3d);
         }
         this.diffuseTexture = param2;
         this.lightMapTexture = param3;
         this.specularTexture = param4;
         if(param4 != null && environmentMap == null)
         {
            environmentMap = ResourceUtils.createCubeTexture(param1,new ENVIRONMENT_LEFT().bitmapData,new ENVIRONMENT_RIGHT().bitmapData,new ENVIRONMENT_BACK().bitmapData,new ENVIRONMENT_FRONT().bitmapData,new ENVIRONMENT_BOTTOM().bitmapData,new ENVIRONMENT_TOP().bitmapData,true);
         }
      }
      
      private static function initLightMapProgram(param1:Context3D) : Program3D
      {
         var _loc2_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \nmov v1, va2 \nmov v0, va1",false);
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft0, v0, fs0 <2d,repeat,linear,miplinear> \ntex ft1, v1, fs1 <2d,clamp,linear,miplinear> \nadd ft1, ft1, ft1 \nmul ft0.xyz, ft0.xyz, ft1.xyz \nmov oc, ft0",false);
         var _loc4_:Program3D = param1.createProgram();
         _loc4_.upload(_loc2_,_loc3_);
         return _loc4_;
      }
      
      private static function initReflectionProgram(param1:Context3D) : Program3D
      {
         var _loc2_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \ndp4 vt0.x, va0, vc4 \ndp4 vt0.y, va0, vc5 \ndp4 vt0.z, va0, vc6 \ndp4 vt0.w, va0, vc7 \ndp3 vt1.x, va3, vc4 \ndp3 vt1.y, va3, vc5 \ndp3 vt1.z, va3, vc6 \ndp3 vt1.w, va3, vc7 \nsub vt2, vt0, vc8 \ndp3 vt0, vt1, vt2 \nadd vt0.x, vt0.x, vt0.x \nmul vt3, vt1, vt0.x \nsub vt3, vt2, vt3 \ndp3 vt0, vt3, vt3 \nrsq vt0.x, vt0.x \nmul v2, vt3, vt0.x \nmov v1, va2 \nmov v0, va1",false);
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft0, v0, fs0 <2d,repeat,linear,miplinear> \ntex ft1, v1, fs1 <2d,clamp,linear,miplinear> \ntex ft2, v0, fs2 <2d,repeat,linear,miplinear> \ntex ft3, v2, fs3 <cube,clamp,linear,nomip> \nadd ft1, ft1, ft1 \nmul ft0.xyz, ft0.xyz, ft1.xyz \nmul ft3.xyz, ft3.xyz, ft2.x \nsub ft2.x, fc0.x, ft2.x \nmul ft0.xyz, ft0.xyz, ft2.x \nadd ft0.xyz, ft0.xyz, ft3.xyz \nmov oc, ft0",false);
         var _loc4_:Program3D = param1.createProgram();
         _loc4_.upload(_loc2_,_loc3_);
         return _loc4_;
      }
      
      override alternativa3d function drawMesh(param1:Mesh, param2:Camera3D) : void
      {
         var _loc3_:Context3D = param2.view.context3d;
         _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         if(this.specularTexture == null)
         {
            _loc3_.setProgram(lightMapProgram);
            _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
            _loc3_.setVertexBufferAt(1,param1.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
            _loc3_.setVertexBufferAt(2,param1.geometry.additionalUVChannels,0,Context3DVertexBufferFormat.FLOAT_2);
            _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,constant,1);
            _loc3_.setTextureAt(0,this.diffuseTexture);
            _loc3_.setTextureAt(1,this.lightMapTexture);
            _loc3_.setCulling(Context3DTriangleFace.FRONT);
            _loc3_.drawTriangles(param1.geometry.indexBuffer,0,param1.geometry.numTriangles);
            _loc3_.setVertexBufferAt(1,null);
            _loc3_.setVertexBufferAt(2,null);
            _loc3_.setTextureAt(0,null);
            _loc3_.setTextureAt(1,null);
         }
         else
         {
            _loc3_.setProgram(reflectionProgram);
            _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
            _loc3_.setVertexBufferAt(1,param1.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
            _loc3_.setVertexBufferAt(2,param1.geometry.additionalUVChannels,0,Context3DVertexBufferFormat.FLOAT_2);
            _loc3_.setVertexBufferAt(3,param1.geometry.vertexBuffer,5,Context3DVertexBufferFormat.FLOAT_3);
            _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
            globalMatrix.identity();
            globalMatrix.append(param1.cameraMatrix);
            globalMatrix.append(param2.globalMatrix);
            _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,4,globalMatrix,true);
            positionConstant[0] = 0;
            positionConstant[1] = 0;
            positionConstant[2] = 0;
            param2.globalMatrix.transformVectors(positionConstant,positionConstant);
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,8,positionConstant,1);
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,constant,1);
            _loc3_.setTextureAt(0,this.diffuseTexture);
            _loc3_.setTextureAt(1,this.lightMapTexture);
            _loc3_.setTextureAt(2,this.specularTexture);
            _loc3_.setTextureAt(3,environmentMap);
            _loc3_.setCulling(Context3DTriangleFace.FRONT);
            _loc3_.drawTriangles(param1.geometry.indexBuffer,0,param1.geometry.numTriangles);
            _loc3_.setVertexBufferAt(1,null);
            _loc3_.setVertexBufferAt(2,null);
            _loc3_.setVertexBufferAt(3,null);
            _loc3_.setTextureAt(0,null);
            _loc3_.setTextureAt(1,null);
            _loc3_.setTextureAt(2,null);
            _loc3_.setTextureAt(3,null);
         }
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return false;
      }
   }
}

