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
   import flash.display3D.Context3DCompareMode;
   import flash.display3D.Context3DProgramType;
   import flash.display3D.Context3DTriangleFace;
   import flash.display3D.Context3DVertexBufferFormat;
   import flash.display3D.Program3D;
   import flash.display3D.textures.CubeTexture;
   import flash.display3D.textures.Texture;
   import flash.geom.Matrix3D;
   import flash.utils.ByteArray;
   
   use namespace alternativa3d;
   
   public class CarMaterial extends Material
   {
      
      private static var highlightMap:CubeTexture;
      
      private static var shadingMap:CubeTexture;
      
      private static var environmentMap:CubeTexture;
      
      public static var shadowMap3D2:Texture;
      
      public static var shadowMap3D4:Texture;
      
      public static var shadowMap3D1:Texture;
      
      public static var shadowMap3D3:Texture;
      
      [Embed(source="/_assets/10_classes.§_-1O§.jpg")]
      private static const ENVIRONMENT_LEFT:Class;
      
      [Embed(source="/_assets/36_classes.§_-BL§.jpg")]
      private static const ENVIRONMENT_RIGHT:Class;
      
      [Embed(source="/_assets/3_classes.§_-M2§.jpg")]
      private static const ENVIRONMENT_BACK:Class;
      
      [Embed(source="/_assets/31_classes.§_-7J§.jpg")]
      private static const ENVIRONMENT_FRONT:Class;
      
      [Embed(source="/_assets/20_classes.§_-84§.jpg")]
      private static const ENVIRONMENT_BOTTOM:Class;
      
      [Embed(source="/_assets/39_classes.§_-Cz§.jpg")]
      private static const ENVIRONMENT_TOP:Class;
      
      [Embed(source="/_assets/9_classes.§_-2t§.jpg")]
      private static const HIGHLIGHT_LEFT:Class;
      
      [Embed(source="/_assets/41_classes.§_-8S§.jpg")]
      private static const HIGHLIGHT_RIGHT:Class;
      
      [Embed(source="/_assets/26_classes.§_-LV§.jpg")]
      private static const HIGHLIGHT_BACK:Class;
      
      [Embed(source="/_assets/33_classes.§_-6r§.jpg")]
      private static const HIGHLIGHT_FRONT:Class;
      
      [Embed(source="/_assets/14_classes.§_-NG§.jpg")]
      private static const HIGHLIGHT_BOTTOM:Class;
      
      [Embed(source="/_assets/16_classes.§_-Dx§.jpg")]
      private static const HIGHLIGHT_TOP:Class;
      
      [Embed(source="/_assets/32_classes.§_-Ij§.jpg")]
      private static const SHADING_LEFT:Class;
      
      [Embed(source="/_assets/30_classes.§_-AG§.jpg")]
      private static const SHADING_RIGHT:Class;
      
      [Embed(source="/_assets/11_classes.§_-OX§.jpg")]
      private static const SHADING_BACK:Class;
      
      [Embed(source="/_assets/37_classes.§_-O3§.jpg")]
      private static const SHADING_FRONT:Class;
      
      [Embed(source="/_assets/13_classes.§_-2-§.jpg")]
      private static const SHADING_BOTTOM:Class;
      
      [Embed(source="/_assets/21_classes.§_-5e§.jpg")]
      private static const SHADING_TOP:Class;
      
      private static var globalMatrix:Matrix3D = new Matrix3D();
      
      private static var positionConstant:Vector.<Number> = new Vector.<Number>(4);
      
      private static var constant:Vector.<Number> = Vector.<Number>([1,0.7,0.6,1]);
      
      private static var colorConstant:Vector.<Number> = Vector.<Number>([0,0,0,1]);
      
      private static var shadowMapConstant:Vector.<Number> = Vector.<Number>([0,0,0,-1]);
      
      public var color:int;
      
      private var program:Program3D;
      
      private var specularTexture:Texture;
      
      private var diffuseTexture:Texture;
      
      private var opacityTexture:Texture;
      
      private var useColor:Boolean;
      
      private var transparent:Boolean;
      
      public function CarMaterial(param1:View, param2:Texture, param3:Texture, param4:Texture, param5:Boolean, param6:int = -1)
      {
         super();
         this.diffuseTexture = param2;
         this.opacityTexture = param3;
         this.specularTexture = param4;
         this.transparent = param5 && param6 < 0;
         this.color = param6;
         this.useColor = param5 && param6 >= 0;
         this.program = this.initProgram(param1.context3d);
         if(environmentMap == null)
         {
            environmentMap = ResourceUtils.createCubeTexture(param1,new ENVIRONMENT_LEFT().bitmapData,new ENVIRONMENT_RIGHT().bitmapData,new ENVIRONMENT_BACK().bitmapData,new ENVIRONMENT_FRONT().bitmapData,new ENVIRONMENT_BOTTOM().bitmapData,new ENVIRONMENT_TOP().bitmapData,true);
         }
         if(highlightMap == null)
         {
            highlightMap = ResourceUtils.createCubeTexture(param1,new HIGHLIGHT_LEFT().bitmapData,new HIGHLIGHT_RIGHT().bitmapData,new HIGHLIGHT_BACK().bitmapData,new HIGHLIGHT_FRONT().bitmapData,new HIGHLIGHT_BOTTOM().bitmapData,new HIGHLIGHT_TOP().bitmapData,true);
         }
         if(shadingMap == null)
         {
            shadingMap = ResourceUtils.createCubeTexture(param1,new SHADING_LEFT().bitmapData,new SHADING_RIGHT().bitmapData,new SHADING_BACK().bitmapData,new SHADING_FRONT().bitmapData,new SHADING_BOTTOM().bitmapData,new SHADING_TOP().bitmapData,true);
         }
      }
      
      override alternativa3d function get isTransparent() : Boolean
      {
         return this.transparent;
      }
      
      override alternativa3d function drawMesh(param1:Mesh, param2:Camera3D) : void
      {
         var _loc3_:Context3D = param2.view.context3d;
         if(this.transparent)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.SOURCE_ALPHA,Context3DBlendFactor.ONE_MINUS_SOURCE_ALPHA);
            _loc3_.setDepthTest(false,Context3DCompareMode.LESS);
         }
         else
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
         }
         _loc3_.setProgram(this.program);
         _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setVertexBufferAt(1,param1.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         _loc3_.setVertexBufferAt(2,param1.geometry.vertexBuffer,5,Context3DVertexBufferFormat.FLOAT_3);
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
         _loc3_.setTextureAt(1,this.opacityTexture);
         _loc3_.setTextureAt(2,this.specularTexture);
         _loc3_.setTextureAt(3,environmentMap);
         _loc3_.setTextureAt(4,highlightMap);
         _loc3_.setTextureAt(5,shadingMap);
         positionConstant[0] = 0;
         positionConstant[1] = 0;
         positionConstant[2] = 0;
         globalMatrix.transformVectors(positionConstant,positionConstant);
         var _loc4_:Number = positionConstant[0];
         var _loc5_:Number = -positionConstant[1];
         var _loc6_:Number = -410.644;
         if(_loc4_ < _loc6_)
         {
            if(_loc5_ < 356.66620000000006)
            {
               _loc3_.setTextureAt(6,shadowMap3D1);
               shadowMapConstant[0] = -1215.844;
               shadowMapConstant[1] = -448.5338;
               shadowMapConstant[2] = 819.2;
               _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,shadowMapConstant,1);
            }
            else
            {
               _loc3_.setTextureAt(6,shadowMap3D4);
               shadowMapConstant[0] = -1215.844;
               shadowMapConstant[1] = 342.66620000000006;
               shadowMapConstant[2] = 819.2;
               _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,shadowMapConstant,1);
            }
         }
         else if(_loc5_ < 356.66620000000006)
         {
            _loc3_.setTextureAt(6,shadowMap3D2);
            shadowMapConstant[0] = -424.644;
            shadowMapConstant[1] = -448.5338;
            shadowMapConstant[2] = 819.2;
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,shadowMapConstant,1);
         }
         else
         {
            _loc3_.setTextureAt(6,shadowMap3D3);
            shadowMapConstant[0] = -424.644;
            shadowMapConstant[1] = 342.66620000000006;
            shadowMapConstant[2] = 819.2;
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,shadowMapConstant,1);
         }
         if(this.useColor)
         {
            colorConstant[0] = (this.color >> 16 & 0xFF) / 255;
            colorConstant[1] = (this.color >> 8 & 0xFF) / 255;
            colorConstant[2] = (this.color & 0xFF) / 255;
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,2,colorConstant,1);
         }
         _loc3_.setCulling(Context3DTriangleFace.FRONT);
         _loc3_.drawTriangles(param1.geometry.indexBuffer,0,param1.geometry.numTriangles);
         _loc3_.setVertexBufferAt(1,null);
         _loc3_.setVertexBufferAt(2,null);
         _loc3_.setTextureAt(0,null);
         _loc3_.setTextureAt(1,null);
         _loc3_.setTextureAt(2,null);
         _loc3_.setTextureAt(3,null);
         _loc3_.setTextureAt(4,null);
         _loc3_.setTextureAt(5,null);
         _loc3_.setTextureAt(6,null);
         if(this.transparent)
         {
            _loc3_.setBlendFactors(Context3DBlendFactor.ONE,Context3DBlendFactor.ZERO);
            _loc3_.setDepthTest(true,Context3DCompareMode.LESS);
         }
      }
      
      private function initProgram(param1:Context3D) : Program3D
      {
         var _loc2_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \ndp4 vt0.x, va0, vc4 \ndp4 vt0.y, va0, vc5 \ndp4 vt0.z, va0, vc6 \ndp4 vt0.w, va0, vc7 \nmov v3, vt0 \ndp3 vt1.x, va2, vc4 \ndp3 vt1.y, va2, vc5 \ndp3 vt1.z, va2, vc6 \ndp3 vt1.w, va2, vc7 \nsub vt2, vt0, vc8 \ndp3 vt0, vt1, vt2 \nadd vt0.x, vt0.x, vt0.x \nmul vt3, vt1, vt0.x \nsub vt3, vt2, vt3 \ndp3 vt0.x, vt3, vt3 \nrsq vt0.x, vt0.x \nmul v1, vt3, vt0.x \ndp3 vt0.x, vt2, vt2 \nrsq vt0.x, vt0.x \nmul vt2, vt2, vt0.x \ndp3 v2, vt2, vt1 \nmov v0, va1",false);
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft0, v0, fs0 <2d,repeat,linear,miplinear> \ntex ft1, v0, fs1 <2d,repeat,linear,miplinear> \nmov ft0.w, ft1.x \n" + (this.useColor ? "mul ft0.xyz, ft0.xyz, ft0.w \nsub ft5.x, fc0.x, ft0.w \nmul ft5.xyz, fc2.xyz, ft5.x \nadd ft0.xyz, ft0.xyz, ft5.xyz \nmov ft0.w, fc0.x \n" : "") + "tex ft1, v0, fs2 <2d,repeat,linear,miplinear> \n" + "tex ft2, v1, fs3 <cube,clamp,linear,nomip> \n" + "tex ft3, v1, fs4 <cube,clamp,linear,nomip> \n" + "tex ft4, v1, fs5 <cube,clamp,linear,miplinear> \n" + "mov ft5, v3 \n" + "sub ft5.x, ft5.x, ft5.z \n" + "add ft5.y, ft5.y, ft5.z \n" + "mul ft5.y, ft5.y, fc1.w \n" + "sub ft5.x, ft5.x, fc1.x \n" + "sub ft5.y, ft5.y, fc1.y \n" + "div ft5.x, ft5.x, fc1.z \n" + "div ft5.y, ft5.y, fc1.z \n" + "tex ft6, ft5, fs6 <2d,clamp,linear,nomip> \n" + "mul ft0.xyz, ft0.xyz, ft6.x \n" + "add ft6.x, ft6.x, ft6.x \n" + "sub ft6.x, ft6.x, fc0.w \n" + "mul ft3.xyz, ft3.xyz, ft6.x \n" + "mul ft5.x, v2.x, fc0.y \n" + "add ft5.x, ft5.x, fc0.x \n" + "mul ft5.x, ft5.x, ft1.x \n" + "mul ft2.xyz, ft2.xyz, ft5.x \n" + "sub ft5.x, fc0.x, ft5.x \n" + "mul ft0.xyz, ft0.xyz, ft5.x \n" + "add ft0.xyz, ft0.xyz, ft2.xyz \n" + (this
         .transparent ? "sub ft5.x, fc0.x, ft0.w \nmul ft5.x, ft5.x, ft3.x \nmul ft5.x, ft5.x, fc0.z \nadd ft0.w, ft0.w, ft5.x \n" : "") + "add ft5.x, ft3.x, ft3.x \n" + "mul ft5.x, ft5.x, ft1.x \n" + "mul ft3.xyz, ft3.xyz, ft5.x \n" + "sub ft5.x, fc0.x, ft5.x \n" + "mul ft0.xyz, ft0.xyz, ft5.x \n" + "add ft0.xyz, ft0.xyz, ft3.xyz \n" + "mul ft0.xyz, ft0.xyz, ft4.x \n" + "mov oc, ft0",false);
         var _loc4_:Program3D = param1.createProgram();
         _loc4_.upload(_loc2_,_loc3_);
         return _loc4_;
      }
   }
}

