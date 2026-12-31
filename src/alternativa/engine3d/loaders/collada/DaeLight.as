package alternativa.engine3d.loaders.collada
{
   import alternativa.engine3d.lights.Light3D;
   import alternativa.engine3d.lights.OmniLight;
   
   use namespace collada;
   
   public class DaeLight extends DaeElement
   {
      
      public function DaeLight(param1:XML, param2:DaeDocument)
      {
         super(param1,param2);
      }
      
      public function parseLight() : Light3D
      {
         var info:XML = null;
         var extra:XML = null;
         var light:Light3D = null;
         var color:uint = 0;
         var constantAttenuationXML:XML = null;
         var linearAttenuationXML:XML = null;
         var linearAttenuation:Number = NaN;
         var attenuationStart:Number = NaN;
         var attenuationEnd:Number = NaN;
         var oLight:OmniLight = null;
         info = data.technique_common.children()[0];
         extra = data.extra.technique.(@profile[0] == "OpenCOLLADA3dsMax").light[0];
         light = null;
         if(info != null)
         {
            color = this.float4ToUint(parseNumbersArray(info.color[0]));
            linearAttenuation = 0;
            attenuationStart = 0;
            attenuationEnd = 1;
            switch(info.localName())
            {
               case "point":
                  if(extra != null)
                  {
                     attenuationStart = parseNumber(extra.attenuation_far_start[0]);
                     attenuationEnd = parseNumber(extra.attenuation_far_end[0]);
                  }
                  else
                  {
                     constantAttenuationXML = info.constant_attenuation[0];
                     linearAttenuationXML = info.linear_attenuation[0];
                     if(constantAttenuationXML != null)
                     {
                        attenuationStart = -parseNumber(constantAttenuationXML);
                     }
                     if(linearAttenuationXML != null)
                     {
                        linearAttenuation = parseNumber(linearAttenuationXML);
                     }
                     if(linearAttenuation > 0)
                     {
                        attenuationEnd = 1 / linearAttenuation + attenuationStart;
                     }
                     else
                     {
                        attenuationEnd = attenuationStart + 1;
                     }
                  }
                  oLight = new OmniLight(color,attenuationEnd);
                  if(extra != null)
                  {
                     oLight.strength = parseNumber(extra.multiplier[0]);
                  }
                  light = oLight;
            }
         }
         return light;
      }
      
      public function get revertDirection() : Boolean
      {
         var _loc1_:XML = data.technique_common.children()[0];
         return _loc1_ == null ? false : _loc1_.localName() == "directional" || _loc1_.localName() == "spot";
      }
      
      private function float4ToUint(param1:Array) : uint
      {
         var _loc2_:uint = param1[0] * 255;
         var _loc3_:uint = param1[1] * 255;
         var _loc4_:uint = param1[2] * 255;
         return _loc2_ << 16 | _loc3_ << 8 | _loc4_ | 0xFF000000;
      }
   }
}

