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
      
      private static var §_-Kw§:CubeTexture;
      
      private static var §_-C0§:CubeTexture;
      
      private static var §_-EY§:CubeTexture;
      
      public static var shadowMap3D2:Texture;
      
      public static var shadowMap3D4:Texture;
      
      public static var shadowMap3D1:Texture;
      
      public static var shadowMap3D3:Texture;
      
      [Embed(source="/_assets/10_classes.§_-1O§.jpg")]
      private static const §_-Eu§:Class;
      
      [Embed(source="/_assets/36_classes.§_-BL§.jpg")]
      private static const §_-DY§:Class;
      
      [Embed(source="/_assets/3_classes.§_-M2§.jpg")]
      private static const §_-Mg§:Class;
      
      [Embed(source="/_assets/31_classes.§_-7J§.jpg")]
      private static const §_-8F§:Class;
      
      [Embed(source="/_assets/20_classes.§_-84§.jpg")]
      private static const §_-44§:Class;
      
      [Embed(source="/_assets/39_classes.§_-Cz§.jpg")]
      private static const §_-ML§:Class;
      
      [Embed(source="/_assets/9_classes.§_-2t§.jpg")]
      private static const §_-Q§:Class;
      
      [Embed(source="/_assets/41_classes.§_-8S§.jpg")]
      private static const §_-2X§:Class;
      
      [Embed(source="/_assets/26_classes.§_-LV§.jpg")]
      private static const §_-50§:Class;
      
      [Embed(source="/_assets/33_classes.§_-6r§.jpg")]
      private static const §_-4A§:Class;
      
      [Embed(source="/_assets/14_classes.§_-NG§.jpg")]
      private static const §_-3V§:Class;
      
      [Embed(source="/_assets/16_classes.§_-Dx§.jpg")]
      private static const §_-1N§:Class;
      
      [Embed(source="/_assets/32_classes.§_-Ij§.jpg")]
      private static const §_-Ek§:Class;
      
      [Embed(source="/_assets/30_classes.§_-AG§.jpg")]
      private static const §_-GY§:Class;
      
      [Embed(source="/_assets/11_classes.§_-OX§.jpg")]
      private static const §_-9L§:Class;
      
      [Embed(source="/_assets/37_classes.§_-O3§.jpg")]
      private static const §_-Ly§:Class;
      
      [Embed(source="/_assets/13_classes.§_-2-§.jpg")]
      private static const §_-Dh§:Class;
      
      [Embed(source="/_assets/21_classes.§_-5e§.jpg")]
      private static const §_-5v§:Class;
      
      private static var globalMatrix:Matrix3D = new Matrix3D();
      
      private static var §_-9n§:Vector.<Number> = new Vector.<Number>(4);
      
      private static var constant:Vector.<Number> = Vector.<Number>([1,0.7,0.6,1]);
      
      private static var §_-5y§:Vector.<Number> = Vector.<Number>([0,0,0,1]);
      
      private static var §_-Ib§:Vector.<Number> = Vector.<Number>([0,0,0,-1]);
      
      public var color:int;
      
      private var §_-FM§:Program3D;
      
      private var §_-5x§:Texture;
      
      private var § in§:Texture;
      
      private var §_-0O§:Texture;
      
      private var §_-9J§:Boolean;
      
      private var transparent:Boolean;
      
      public function CarMaterial(param1:View, param2:Texture, param3:Texture, param4:Texture, param5:Boolean, param6:int = -1)
      {
         super();
         this.§ in§ = param2;
         this.§_-0O§ = param3;
         this.§_-5x§ = param4;
         this.transparent = param5 && param6 < 0;
         this.color = param6;
         this.§_-9J§ = param5 && param6 >= 0;
         this.§_-FM§ = this.§_-CT§(param1.context3d);
         if(§_-EY§ == null)
         {
            §_-EY§ = ResourceUtils.§_-38§(param1,new §_-Eu§().bitmapData,new §_-DY§().bitmapData,new §_-Mg§().bitmapData,new §_-8F§().bitmapData,new §_-44§().bitmapData,new §_-ML§().bitmapData,true);
         }
         if(§_-Kw§ == null)
         {
            §_-Kw§ = ResourceUtils.§_-38§(param1,new §_-Q§().bitmapData,new §_-2X§().bitmapData,new §_-50§().bitmapData,new §_-4A§().bitmapData,new §_-3V§().bitmapData,new §_-1N§().bitmapData,true);
         }
         if(§_-C0§ == null)
         {
            §_-C0§ = ResourceUtils.§_-38§(param1,new §_-Ek§().bitmapData,new §_-GY§().bitmapData,new §_-9L§().bitmapData,new §_-Ly§().bitmapData,new §_-Dh§().bitmapData,new §_-5v§().bitmapData,true);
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
         _loc3_.setProgram(this.§_-FM§);
         _loc3_.setVertexBufferAt(0,param1.geometry.vertexBuffer,0,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setVertexBufferAt(1,param1.geometry.vertexBuffer,3,Context3DVertexBufferFormat.FLOAT_2);
         _loc3_.setVertexBufferAt(2,param1.geometry.vertexBuffer,5,Context3DVertexBufferFormat.FLOAT_3);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,0,param1.projectionMatrix,true);
         globalMatrix.identity();
         globalMatrix.append(param1.cameraMatrix);
         globalMatrix.append(param2.globalMatrix);
         _loc3_.setProgramConstantsFromMatrix(Context3DProgramType.VERTEX,4,globalMatrix,true);
         §_-9n§[0] = 0;
         §_-9n§[1] = 0;
         §_-9n§[2] = 0;
         param2.globalMatrix.transformVectors(§_-9n§,§_-9n§);
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.VERTEX,8,§_-9n§,1);
         _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,0,constant,1);
         _loc3_.setTextureAt(0,this.§ in§);
         _loc3_.setTextureAt(1,this.§_-0O§);
         _loc3_.setTextureAt(2,this.§_-5x§);
         _loc3_.setTextureAt(3,§_-EY§);
         _loc3_.setTextureAt(4,§_-Kw§);
         _loc3_.setTextureAt(5,§_-C0§);
         §_-9n§[0] = 0;
         §_-9n§[1] = 0;
         §_-9n§[2] = 0;
         globalMatrix.transformVectors(§_-9n§,§_-9n§);
         var _loc4_:Number = §_-9n§[0];
         var _loc5_:Number = -§_-9n§[1];
         var _loc6_:Number = -410.644;
         if(_loc4_ < _loc6_)
         {
            if(_loc5_ < 356.66620000000006)
            {
               _loc3_.setTextureAt(6,shadowMap3D1);
               §_-Ib§[0] = -1215.844;
               §_-Ib§[1] = -448.5338;
               §_-Ib§[2] = 819.2;
               _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,§_-Ib§,1);
            }
            else
            {
               _loc3_.setTextureAt(6,shadowMap3D4);
               §_-Ib§[0] = -1215.844;
               §_-Ib§[1] = 342.66620000000006;
               §_-Ib§[2] = 819.2;
               _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,§_-Ib§,1);
            }
         }
         else if(_loc5_ < 356.66620000000006)
         {
            _loc3_.setTextureAt(6,shadowMap3D2);
            §_-Ib§[0] = -424.644;
            §_-Ib§[1] = -448.5338;
            §_-Ib§[2] = 819.2;
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,§_-Ib§,1);
         }
         else
         {
            _loc3_.setTextureAt(6,shadowMap3D3);
            §_-Ib§[0] = -424.644;
            §_-Ib§[1] = 342.66620000000006;
            §_-Ib§[2] = 819.2;
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,1,§_-Ib§,1);
         }
         if(this.§_-9J§)
         {
            §_-5y§[0] = (this.color >> 16 & 0xFF) / 255;
            §_-5y§[1] = (this.color >> 8 & 0xFF) / 255;
            §_-5y§[2] = (this.color & 0xFF) / 255;
            _loc3_.setProgramConstantsFromVector(Context3DProgramType.FRAGMENT,2,§_-5y§,1);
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
      
      private function §_-CT§(param1:Context3D) : Program3D
      {
         var _loc2_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.VERTEX,"dp4 op.x, va0, vc0 \ndp4 op.y, va0, vc1 \ndp4 op.z, va0, vc2 \ndp4 op.w, va0, vc3 \ndp4 vt0.x, va0, vc4 \ndp4 vt0.y, va0, vc5 \ndp4 vt0.z, va0, vc6 \ndp4 vt0.w, va0, vc7 \nmov v3, vt0 \ndp3 vt1.x, va2, vc4 \ndp3 vt1.y, va2, vc5 \ndp3 vt1.z, va2, vc6 \ndp3 vt1.w, va2, vc7 \nsub vt2, vt0, vc8 \ndp3 vt0, vt1, vt2 \nadd vt0.x, vt0.x, vt0.x \nmul vt3, vt1, vt0.x \nsub vt3, vt2, vt3 \ndp3 vt0.x, vt3, vt3 \nrsq vt0.x, vt0.x \nmul v1, vt3, vt0.x \ndp3 vt0.x, vt2, vt2 \nrsq vt0.x, vt0.x \nmul vt2, vt2, vt0.x \ndp3 v2, vt2, vt1 \nmov v0, va1",false);
         var _loc3_:ByteArray = new AGALMiniAssembler().assemble(Context3DProgramType.FRAGMENT,"tex ft0, v0, fs0 <2d,repeat,linear,miplinear> \ntex ft1, v0, fs1 <2d,repeat,linear,miplinear> \nmov ft0.w, ft1.x \n" + (this.§_-9J§ ? "mul ft0.xyz, ft0.xyz, ft0.w \nsub ft5.x, fc0.x, ft0.w \nmul ft5.xyz, fc2.xyz, ft5.x \nadd ft0.xyz, ft0.xyz, ft5.xyz \nmov ft0.w, fc0.x \n" : "") + "tex ft1, v0, fs2 <2d,repeat,linear,miplinear> \n" + "tex ft2, v1, fs3 <cube,clamp,linear,nomip> \n" + "tex ft3, v1, fs4 <cube,clamp,linear,nomip> \n" + "tex ft4, v1, fs5 <cube,clamp,linear,miplinear> \n" + "mov ft5, v3 \n" + "sub ft5.x, ft5.x, ft5.z \n" + "add ft5.y, ft5.y, ft5.z \n" + "mul ft5.y, ft5.y, fc1.w \n" + "sub ft5.x, ft5.x, fc1.x \n" + "sub ft5.y, ft5.y, fc1.y \n" + "div ft5.x, ft5.x, fc1.z \n" + "div ft5.y, ft5.y, fc1.z \n" + "tex ft6, ft5, fs6 <2d,clamp,linear,nomip> \n" + "mul ft0.xyz, ft0.xyz, ft6.x \n" + "add ft6.x, ft6.x, ft6.x \n" + "sub ft6.x, ft6.x, fc0.w \n" + "mul ft3.xyz, ft3.xyz, ft6.x \n" + "mul ft5.x, v2.x, fc0.y \n" + "add ft5.x, ft5.x, fc0.x \n" + "mul ft5.x, ft5.x, ft1.x \n" + "mul ft2.xyz, ft2.xyz, ft5.x \n" + "sub ft5.x, fc0.x, ft5.x \n" + "mul ft0.xyz, ft0.xyz, ft5.x \n" + "add ft0.xyz, ft0.xyz, ft2.xyz \n" + (this
         .transparent ? "sub ft5.x, fc0.x, ft0.w \nmul ft5.x, ft5.x, ft3.x \nmul ft5.x, ft5.x, fc0.z \nadd ft0.w, ft0.w, ft5.x \n" : "") + "add ft5.x, ft3.x, ft3.x \n" + "mul ft5.x, ft5.x, ft1.x \n" + "mul ft3.xyz, ft3.xyz, ft5.x \n" + "sub ft5.x, fc0.x, ft5.x \n" + "mul ft0.xyz, ft0.xyz, ft5.x \n" + "add ft0.xyz, ft0.xyz, ft3.xyz \n" + "mul ft0.xyz, ft0.xyz, ft4.x \n" + "mov oc, ft0",false);
         var _loc4_:Program3D = param1.createProgram();
         _loc4_.upload(_loc2_,_loc3_);
         return _loc4_;
      }
   }
}

