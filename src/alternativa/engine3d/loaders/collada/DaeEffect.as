package alternativa.engine3d.loaders.collada
{
   import alternativa.engine3d.materials.TextureMaterial;
   import alternativa.engine3d.materials.CommonMaterial;
   import alternativa.engine3d.materials.Material;
   import alternativa.engine3d.materials.FillMaterial;
   
   use namespace collada;
   
   public class DaeEffect extends DaeElement
   {
      
      public static var commonAlways:Boolean = false;
      
      private var specular:DaeEffectParam;
      
      private var emission:DaeEffectParam;
      
      private var commonParams:Object;
      
      private var transparent:DaeEffectParam;
      
      private var transparency:DaeEffectParam;
      
      private var diffuse:DaeEffectParam;
      
      private var techniqueParams:Object;
      
      private var effectParams:Object;
      
      private var bump:DaeEffectParam;
      
      public function DaeEffect(data:XML, document:DaeDocument)
      {
         super(data,document);
         this.constructImages();
      }
      
      override protected function parseImplementation() : Boolean
      {
         var shader:XML;
         var element:XML = null;
         var param:DaeParam = null;
         var technique:XML = null;
         var bumpXML:XML = null;
         var diffuseXML:XML = null;
         var transparentXML:XML = null;
         var transparencyXML:XML = null;
         var emissionXML:XML = null;
         var specularXML:XML = null;
         this.effectParams = new Object();
         for each(element in data.newparam)
         {
            param = new DaeParam(element,document);
            this.effectParams[param.sid] = param;
         }
         this.commonParams = new Object();
         for each(element in data.profile_COMMON.newparam)
         {
            param = new DaeParam(element,document);
            this.commonParams[param.sid] = param;
         }
         this.techniqueParams = new Object();
         technique = data.profile_COMMON.technique[0];
         if(technique != null)
         {
            for each(element in technique.newparam)
            {
               param = new DaeParam(element,document);
               this.techniqueParams[param.sid] = param;
            }
         }
         shader = data.profile_COMMON.technique.*.(localName() == "constant" || localName() == "lambert" || localName() == "phong" || localName() == "blinn")[0];
         if(shader != null)
         {
            diffuseXML = null;
            if(shader.localName() == "constant")
            {
               diffuseXML = shader.emission[0];
            }
            else
            {
               diffuseXML = shader.diffuse[0];
               emissionXML = shader.emission[0];
               if(emissionXML != null)
               {
                  this.emission = new DaeEffectParam(emissionXML,this);
               }
            }
            if(diffuseXML != null)
            {
               this.diffuse = new DaeEffectParam(diffuseXML,this);
            }
            if(shader.localName() == "phong" || shader.localName() == "blinn")
            {
               specularXML = shader.specular[0];
               if(specularXML != null)
               {
                  this.specular = new DaeEffectParam(specularXML,this);
               }
            }
            transparentXML = shader.transparent[0];
            if(transparentXML != null)
            {
               this.transparent = new DaeEffectParam(transparentXML,this);
            }
            transparencyXML = shader.transparency[0];
            if(transparencyXML != null)
            {
               this.transparency = new DaeEffectParam(transparencyXML,this);
            }
         }
         bumpXML = data.profile_COMMON.technique.extra.technique.(hasOwnProperty("@profile") && @profile == "OpenCOLLADA3dsMax").bump[0];
         if(bumpXML != null)
         {
            this.bump = new DaeEffectParam(bumpXML,this);
         }
         return true;
      }
      
      internal function getParam(name:String, setparams:Object) : DaeParam
      {
         var _loc3_:DaeParam = setparams[name];
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         _loc3_ = this.techniqueParams[name];
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         _loc3_ = this.commonParams[name];
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         return this.effectParams[name];
      }
      
      public function getMaterial(setparams:Object) : Material
      {
         var _loc3_:DaeImage = null;
         var _loc4_:DaeImage = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:CommonMaterial = null;
         var _loc8_:DaeImage = null;
         var _loc9_:DaeImage = null;
         var _loc10_:DaeImage = null;
         var _loc11_:Array = null;
         var _loc12_:FillMaterial = null;
         var _loc13_:Number = NaN;
         var _loc14_:DaeImage = null;
         var _loc15_:DaeParam = null;
         var _loc16_:TextureMaterial = null;
         var _loc2_:String = null;
         if(this.bump != null || commonAlways)
         {
            _loc4_ = this.bump != null ? this.bump.getImage(setparams) : null;
            if(_loc4_ != null)
            {
               _loc2_ = _loc4_.init_from;
            }
            _loc5_ = null;
            if(this.emission != null)
            {
               _loc9_ = this.emission.getImage(setparams);
               if(_loc9_ != null)
               {
                  _loc5_ = _loc9_.init_from;
               }
            }
            _loc6_ = null;
            if(this.specular != null)
            {
               _loc10_ = this.specular.getImage(setparams);
               if(_loc10_ != null)
               {
                  _loc6_ = _loc10_.init_from;
               }
            }
            _loc7_ = new CommonMaterial();
            _loc8_ = this.diffuse == null ? null : this.diffuse.getImage(setparams);
            if(_loc8_ != null)
            {
               _loc7_.diffuseMapURL = _loc8_.init_from;
            }
            _loc3_ = this.transparent == null ? null : this.transparent.getImage(setparams);
            if(_loc3_ != null)
            {
               _loc7_.opacityMapURL = _loc3_.init_from;
            }
            _loc7_.normalMapURL = _loc2_;
            _loc7_.emissionMapURL = _loc5_;
            _loc7_.specularMapURL = _loc6_;
            return _loc7_;
         }
         if(this.diffuse != null)
         {
            _loc11_ = this.diffuse.getColor(setparams);
            if(_loc11_ != null)
            {
               _loc12_ = new FillMaterial(this.float4ToUint(_loc11_,false),_loc11_[3]);
               if(this.transparency != null)
               {
                  _loc13_ = this.transparency.getFloat(setparams);
                  if(!isNaN(_loc13_))
                  {
                     _loc12_.alpha = _loc13_;
                  }
               }
               return _loc12_;
            }
            _loc14_ = this.diffuse.getImage(setparams);
            if(_loc14_ != null)
            {
               _loc15_ = this.diffuse.getSampler(setparams);
               _loc16_ = new TextureMaterial();
               _loc16_.repeat = _loc15_ == null ? true : _loc15_.wrap_s == null || _loc15_.wrap_s == "WRAP";
               _loc16_.diffuseMapURL = _loc14_.init_from;
               _loc3_ = this.transparent == null ? null : this.transparent.getImage(setparams);
               if(_loc3_ != null)
               {
                  _loc16_.opacityMapURL = _loc3_.init_from;
               }
               return _loc16_;
            }
         }
         return null;
      }
      
      private function float4ToUint(value:Array, alpha:Boolean = true) : uint
      {
         var _loc6_:uint = 0;
         var _loc3_:uint = value[0] * 255;
         var _loc4_:uint = value[1] * 255;
         var _loc5_:uint = value[2] * 255;
         if(alpha)
         {
            _loc6_ = value[3] * 255;
            return _loc6_ << 24 | _loc3_ << 16 | _loc4_ << 8 | _loc5_;
         }
         return _loc3_ << 16 | _loc4_ << 8 | _loc5_;
      }
      
      private function constructImages() : void
      {
         var _loc2_:XML = null;
         var _loc3_:DaeImage = null;
         var _loc1_:XMLList = data..image;
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new DaeImage(_loc2_,document);
            if(_loc3_.id != null)
            {
               document.images[_loc3_.id] = _loc3_;
            }
         }
      }
      
      public function get mainTexCoords() : String
      {
         var _loc1_:String = null;
         _loc1_ = _loc1_ == null && this.diffuse != null ? this.diffuse.texCoord : _loc1_;
         _loc1_ = _loc1_ == null && this.transparent != null ? this.transparent.texCoord : _loc1_;
         _loc1_ = _loc1_ == null && this.bump != null ? this.bump.texCoord : _loc1_;
         _loc1_ = _loc1_ == null && this.emission != null ? this.emission.texCoord : _loc1_;
         return _loc1_ == null && this.specular != null ? this.specular.texCoord : _loc1_;
      }
   }
}

