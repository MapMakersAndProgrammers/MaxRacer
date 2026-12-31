package alternativa.engine3d.loaders.collada
{
   use namespace collada;
   
   public class DaeEffectParam extends DaeElement
   {
      
      private var effect:DaeEffect;
      
      public function DaeEffectParam(data:XML, effect:DaeEffect)
      {
         super(data,effect.document);
         this.effect = effect;
      }
      
      public function getImage(setparams:Object) : DaeImage
      {
         var _loc3_:String = null;
         var _loc4_:DaeParam = null;
         var _loc2_:DaeParam = this.getSampler(setparams);
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.surfaceSID;
            if(_loc3_ != null)
            {
               _loc4_ = this.effect.getParam(_loc3_,setparams);
               if(_loc4_ != null)
               {
                  return _loc4_.image;
               }
               return null;
            }
            return _loc2_.image;
         }
         return document.findImageByID(this.texture);
      }
      
      public function getFloat(setparams:Object) : Number
      {
         var _loc4_:DaeParam = null;
         var _loc2_:XML = data.float[0];
         if(_loc2_ != null)
         {
            return parseNumber(_loc2_);
         }
         var _loc3_:XML = data.param.@ref[0];
         if(_loc3_ != null)
         {
            _loc4_ = this.effect.getParam(_loc3_.toString(),setparams);
            if(_loc4_ != null)
            {
               return _loc4_.getFloat();
            }
         }
         return NaN;
      }
      
      public function getSampler(setparams:Object) : DaeParam
      {
         var _loc2_:String = this.texture;
         if(_loc2_ != null)
         {
            return this.effect.getParam(_loc2_,setparams);
         }
         return null;
      }
      
      private function get texture() : String
      {
         var _loc1_:XML = data.texture.@texture[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
      
      public function getColor(setparams:Object) : Array
      {
         var _loc4_:DaeParam = null;
         var _loc2_:XML = data.color[0];
         if(_loc2_ != null)
         {
            return parseNumbersArray(_loc2_);
         }
         var _loc3_:XML = data.param.@ref[0];
         if(_loc3_ != null)
         {
            _loc4_ = this.effect.getParam(_loc3_.toString(),setparams);
            if(_loc4_ != null)
            {
               return _loc4_.getFloat4();
            }
         }
         return null;
      }
      
      public function get texCoord() : String
      {
         var _loc1_:XML = data.texture.@texcoord[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
   }
}

