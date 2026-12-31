package alternativa.engine3d.materials
{
   import flash.display3D.*;
   import flash.utils.*;
   
   public class AGALMiniAssembler
   {
      
      private static var §_-DN§:Boolean = false;
      
      private static const §_-5T§:Dictionary = new Dictionary();
      
      private static const §_-5P§:Dictionary = new Dictionary();
      
      private static const §_-1w§:Dictionary = new Dictionary();
      
      private static const §_-Ne§:int = 4;
      
      private static const §_-4I§:int = 256;
      
      private static const FRAGMENT:String = Context3DProgramType.FRAGMENT;
      
      private static const VERTEX:String = Context3DProgramType.VERTEX;
      
      private static const §_-3T§:uint = 12;
      
      private static const §_-4Z§:uint = 16;
      
      private static const §_-4d§:uint = 20;
      
      private static const §_-Lh§:uint = 24;
      
      private static const §_-Il§:uint = 28;
      
      private static const §_-O2§:uint = 1;
      
      private static const §_-9D§:uint = 2;
      
      private static const §_-7q§:uint = 32;
      
      private static const §_-K§:uint = 64;
      
      private static const §_-36§:uint = 1;
      
      private static const §_-JW§:uint = 2;
      
      private static const §_-Jk§:uint = 4;
      
      private static const §_-2M§:uint = 8;
      
      private static const §_-Jz§:uint = 16;
      
      private static const §_-CU§:uint = 32;
      
      private static const §_-I5§:uint = 64;
      
      private static const §_-KX§:uint = 128;
      
      private static const §_-8g§:String = "mov";
      
      private static const ADD:String = "add";
      
      private static const §_-LP§:String = "sub";
      
      private static const §_-2O§:String = "mul";
      
      private static const §_-2R§:String = "div";
      
      private static const §_-Dt§:String = "rcp";
      
      private static const §_-Id§:String = "min";
      
      private static const §_-DR§:String = "max";
      
      private static const §_-0r§:String = "frc";
      
      private static const §_-IO§:String = "sqt";
      
      private static const §_-GW§:String = "rsq";
      
      private static const §_-6E§:String = "pow";
      
      private static const §_-9h§:String = "log";
      
      private static const §_-Gq§:String = "exp";
      
      private static const §_-8Q§:String = "nrm";
      
      private static const §_-BS§:String = "sin";
      
      private static const § get§:String = "cos";
      
      private static const §_-Kz§:String = "crs";
      
      private static const DP3:String = "dp3";
      
      private static const DP4:String = "dp4";
      
      private static const §_-LY§:String = "abs";
      
      private static const §_-0A§:String = "neg";
      
      private static const §_-d§:String = "sat";
      
      private static const M33:String = "m33";
      
      private static const M44:String = "m44";
      
      private static const M34:String = "m34";
      
      private static const § var§:String = "ifz";
      
      private static const §_-M-§:String = "inz";
      
      private static const § else§:String = "ife";
      
      private static const §_-Lu§:String = "ine";
      
      private static const §_-6g§:String = "ifg";
      
      private static const §_-AJ§:String = "ifl";
      
      private static const §_-Lb§:String = "ieg";
      
      private static const §_-Dc§:String = "iel";
      
      private static const §null §:String = "els";
      
      private static const §_-OR§:String = "eif";
      
      private static const §_-CF§:String = "rep";
      
      private static const §_-6s§:String = "erp";
      
      private static const §_-L9§:String = "brk";
      
      private static const §_-Ni§:String = "kil";
      
      private static const §_-AS§:String = "tex";
      
      private static const §_-KM§:String = "sge";
      
      private static const §_-CR§:String = "slt";
      
      private static const §_-Ct§:String = "sgn";
      
      private static const §_-9y§:String = "va";
      
      private static const §_-KD§:String = "vc";
      
      private static const override:String = "vt";
      
      private static const §_-J5§:String = "op";
      
      private static const §_-80§:String = "v";
      
      private static const §_-BH§:String = "fc";
      
      private static const §_-Nn§:String = "ft";
      
      private static const §_-J9§:String = "fs";
      
      private static const §_-MQ§:String = "oc";
      
      private static const D2:String = "2d";
      
      private static const D3:String = "3d";
      
      private static const §_-Hm§:String = "cube";
      
      private static const §_-HQ§:String = "mipnearest";
      
      private static const §_-2c§:String = "miplinear";
      
      private static const §_-6n§:String = "mipnone";
      
      private static const §const§:String = "nomip";
      
      private static const §_-K2§:String = "nearest";
      
      private static const §_-Oy§:String = "linear";
      
      private static const §_-EF§:String = "centroid";
      
      private static const §_-7M§:String = "single";
      
      private static const DEPTH:String = "depth";
      
      private static const §_-2U§:String = "repeat";
      
      private static const WRAP:String = "wrap";
      
      private static const §_-JV§:String = "clamp";
      
      private var §_-2H§:String = "";
      
      private var §_-FE§:ByteArray = new ByteArray();
      
      private var §_-C§:Boolean = false;
      
      public function AGALMiniAssembler(param1:Boolean = false)
      {
         super();
         this.§_-C§ = param1;
         if(!§_-DN§)
         {
            §_-3Y§();
         }
      }
      
      private static function §_-3Y§() : void
      {
         §_-DN§ = true;
         §_-5T§[§_-8g§] = new OpCode(§_-8g§,2,0,0);
         §_-5T§[ADD] = new OpCode(ADD,3,1,0);
         §_-5T§[§_-LP§] = new OpCode(§_-LP§,3,2,0);
         §_-5T§[§_-2O§] = new OpCode(§_-2O§,3,3,0);
         §_-5T§[§_-2R§] = new OpCode(§_-2R§,3,4,0);
         §_-5T§[§_-Dt§] = new OpCode(§_-Dt§,2,5,0);
         §_-5T§[§_-Id§] = new OpCode(§_-Id§,3,6,0);
         §_-5T§[§_-DR§] = new OpCode(§_-DR§,3,7,0);
         §_-5T§[§_-0r§] = new OpCode(§_-0r§,2,8,0);
         §_-5T§[§_-IO§] = new OpCode(§_-IO§,2,9,0);
         §_-5T§[§_-GW§] = new OpCode(§_-GW§,2,10,0);
         §_-5T§[§_-6E§] = new OpCode(§_-6E§,3,11,0);
         §_-5T§[§_-9h§] = new OpCode(§_-9h§,2,12,0);
         §_-5T§[§_-Gq§] = new OpCode(§_-Gq§,2,13,0);
         §_-5T§[§_-8Q§] = new OpCode(§_-8Q§,2,14,0);
         §_-5T§[§_-BS§] = new OpCode(§_-BS§,2,15,0);
         §_-5T§[§ get§] = new OpCode(§ get§,2,16,0);
         §_-5T§[§_-Kz§] = new OpCode(§_-Kz§,3,17,0);
         §_-5T§[DP3] = new OpCode(DP3,3,18,0);
         §_-5T§[DP4] = new OpCode(DP4,3,19,0);
         §_-5T§[§_-LY§] = new OpCode(§_-LY§,2,20,0);
         §_-5T§[§_-0A§] = new OpCode(§_-0A§,2,21,0);
         §_-5T§[§_-d§] = new OpCode(§_-d§,2,22,0);
         §_-5T§[M33] = new OpCode(M33,3,23,§_-Jz§);
         §_-5T§[M44] = new OpCode(M44,3,24,§_-Jz§);
         §_-5T§[M34] = new OpCode(M34,3,25,§_-Jz§);
         §_-5T§[§ var§] = new OpCode(§ var§,1,26,§_-KX§ | §_-JW§ | §_-36§);
         §_-5T§[§_-M-§] = new OpCode(§_-M-§,1,27,§_-KX§ | §_-JW§ | §_-36§);
         §_-5T§[§ else§] = new OpCode(§ else§,2,28,§_-KX§ | §_-JW§ | §_-36§);
         §_-5T§[§_-Lu§] = new OpCode(§_-Lu§,2,29,§_-KX§ | §_-JW§ | §_-36§);
         §_-5T§[§_-6g§] = new OpCode(§_-6g§,2,30,§_-KX§ | §_-JW§ | §_-36§);
         §_-5T§[§_-AJ§] = new OpCode(§_-AJ§,2,31,§_-KX§ | §_-JW§ | §_-36§);
         §_-5T§[§_-Lb§] = new OpCode(§_-Lb§,2,32,§_-KX§ | §_-JW§ | §_-36§);
         §_-5T§[§_-Dc§] = new OpCode(§_-Dc§,2,33,§_-KX§ | §_-JW§ | §_-36§);
         §_-5T§[§null §] = new OpCode(§null §,0,34,§_-KX§ | §_-JW§ | §_-Jk§);
         §_-5T§[§_-OR§] = new OpCode(§_-OR§,0,35,§_-KX§ | §_-Jk§);
         §_-5T§[§_-CF§] = new OpCode(§_-CF§,1,36,§_-KX§ | §_-JW§ | §_-36§);
         §_-5T§[§_-6s§] = new OpCode(§_-6s§,0,37,§_-KX§ | §_-Jk§);
         §_-5T§[§_-L9§] = new OpCode(§_-L9§,0,38,§_-KX§);
         §_-5T§[§_-Ni§] = new OpCode(§_-Ni§,1,39,§_-KX§ | §_-CU§);
         §_-5T§[§_-AS§] = new OpCode(§_-AS§,3,40,§_-CU§ | §_-2M§);
         §_-5T§[§_-KM§] = new OpCode(§_-KM§,3,41,0);
         §_-5T§[§_-CR§] = new OpCode(§_-CR§,3,42,0);
         §_-5T§[§_-Ct§] = new OpCode(§_-Ct§,2,43,0);
         §_-5P§[§_-9y§] = new Register(§_-9y§,"vertex attribute",0,7,§_-K§ | §_-9D§);
         §_-5P§[§_-KD§] = new Register(§_-KD§,"vertex constant",1,127,§_-K§ | §_-9D§);
         §_-5P§[override] = new Register(override,"vertex temporary",2,7,§_-K§ | §_-O2§ | §_-9D§);
         §_-5P§[§_-J5§] = new Register(§_-J5§,"vertex output",3,0,§_-K§ | §_-O2§);
         §_-5P§[§_-80§] = new Register(§_-80§,"varying",4,7,§_-K§ | §_-7q§ | §_-9D§ | §_-O2§);
         §_-5P§[§_-BH§] = new Register(§_-BH§,"fragment constant",1,27,§_-7q§ | §_-9D§);
         §_-5P§[§_-Nn§] = new Register(§_-Nn§,"fragment temporary",2,7,§_-7q§ | §_-O2§ | §_-9D§);
         §_-5P§[§_-J9§] = new Register(§_-J9§,"texture sampler",5,7,§_-7q§ | §_-9D§);
         §_-5P§[§_-MQ§] = new Register(§_-MQ§,"fragment output",3,0,§_-7q§ | §_-O2§);
         §_-1w§[D2] = new Sampler(D2,§_-3T§,0);
         §_-1w§[D3] = new Sampler(D3,§_-3T§,2);
         §_-1w§[§_-Hm§] = new Sampler(§_-Hm§,§_-3T§,1);
         §_-1w§[§_-HQ§] = new Sampler(§_-HQ§,§_-Lh§,1);
         §_-1w§[§_-2c§] = new Sampler(§_-2c§,§_-Lh§,2);
         §_-1w§[§_-6n§] = new Sampler(§_-6n§,§_-Lh§,0);
         §_-1w§[§const§] = new Sampler(§const§,§_-Lh§,0);
         §_-1w§[§_-K2§] = new Sampler(§_-K2§,§_-Il§,0);
         §_-1w§[§_-Oy§] = new Sampler(§_-Oy§,§_-Il§,1);
         §_-1w§[§_-EF§] = new Sampler(§_-EF§,§_-4Z§,1);
         §_-1w§[§_-7M§] = new Sampler(§_-7M§,§_-4Z§,2);
         §_-1w§[DEPTH] = new Sampler(DEPTH,§_-4Z§,4);
         §_-1w§[§_-2U§] = new Sampler(§_-2U§,§_-4d§,1);
         §_-1w§[WRAP] = new Sampler(WRAP,§_-4d§,1);
         §_-1w§[§_-JV§] = new Sampler(§_-JV§,§_-4d§,0);
      }
      
      public function assemble(param1:String, param2:String, param3:Boolean = false) : ByteArray
      {
         var _loc9_:int = 0;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:Array = null;
         var _loc15_:Array = null;
         var _loc16_:OpCode = null;
         var _loc17_:Array = null;
         var _loc18_:Boolean = false;
         var _loc19_:uint = 0;
         var _loc20_:uint = 0;
         var _loc21_:int = 0;
         var _loc22_:Boolean = false;
         var _loc23_:Array = null;
         var _loc24_:Array = null;
         var _loc25_:Register = null;
         var _loc26_:Array = null;
         var _loc27_:uint = 0;
         var _loc28_:uint = 0;
         var _loc29_:Array = null;
         var _loc30_:Boolean = false;
         var _loc31_:Boolean = false;
         var _loc32_:uint = 0;
         var _loc33_:uint = 0;
         var _loc34_:int = 0;
         var _loc35_:uint = 0;
         var _loc36_:uint = 0;
         var _loc37_:int = 0;
         var _loc38_:Array = null;
         var _loc39_:Register = null;
         var _loc40_:Array = null;
         var _loc41_:Array = null;
         var _loc42_:uint = 0;
         var _loc43_:uint = 0;
         var _loc44_:Sampler = null;
         var _loc45_:String = null;
         var _loc46_:uint = 0;
         var _loc47_:uint = 0;
         var _loc48_:String = null;
         var _loc4_:uint = uint(getTimer());
         this.§_-Kd§.length = 0;
         this.§_-2H§ = "";
         var _loc5_:Boolean = false;
         if(param1 == FRAGMENT)
         {
            _loc5_ = true;
         }
         else if(param1 != VERTEX)
         {
            this.§_-2H§ = "ERROR: mode needs to be \"" + FRAGMENT + "\" or \"" + VERTEX + "\" but is \"" + param1 + "\".";
         }
         this.§_-Kd§.endian = Endian.LITTLE_ENDIAN;
         this.§_-Kd§.writeByte(160);
         this.§_-Kd§.writeUnsignedInt(1);
         this.§_-Kd§.writeByte(161);
         this.§_-Kd§.writeByte(_loc5_ ? 1 : 0);
         var _loc6_:Array = param2.replace(/[\f\n\r\v]+/g,"\n").split("\n");
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = int(_loc6_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc10_ && this.§_-2H§ == "")
         {
            _loc11_ = new String(_loc6_[_loc9_]);
            _loc12_ = _loc11_.search("//");
            if(_loc12_ != -1)
            {
               _loc11_ = _loc11_.slice(0,_loc12_);
            }
            _loc13_ = _loc11_.search(/<.*>/g);
            if(_loc13_ != -1)
            {
               _loc14_ = _loc11_.slice(_loc13_).match(/(\w+)/gi);
               _loc11_ = _loc11_.slice(0,_loc13_);
            }
            _loc15_ = _loc11_.match(/^\w{3}/ig);
            _loc16_ = §_-5T§[_loc15_[0]];
            if(this.§_-C§)
            {
               trace(_loc16_);
            }
            if(_loc16_ == null)
            {
               if(_loc11_.length >= 3)
               {
                  trace("warning: bad line " + _loc9_ + ": " + _loc6_[_loc9_]);
               }
            }
            else
            {
               _loc11_ = _loc11_.slice(_loc11_.search(_loc16_.name) + _loc16_.name.length);
               if(_loc16_.flags & §_-Jk§)
               {
                  if(--_loc7_ < 0)
                  {
                     this.§_-2H§ = "error: conditional closes without open.";
                     break;
                  }
               }
               if(_loc16_.flags & §_-JW§)
               {
                  if(++_loc7_ > §_-Ne§)
                  {
                     this.§_-2H§ = "error: nesting to deep, maximum allowed is " + §_-Ne§ + ".";
                     break;
                  }
               }
               if(Boolean(_loc16_.flags & §_-CU§) && !_loc5_)
               {
                  this.§_-2H§ = "error: opcode is only allowed in fragment programs.";
                  break;
               }
               if(param3)
               {
                  trace("emit opcode=" + _loc16_);
               }
               this.§_-Kd§.writeUnsignedInt(_loc16_.emitCode);
               if(++_loc8_ > §_-4I§)
               {
                  this.§_-2H§ = "error: too many opcodes. maximum is " + §_-4I§ + ".";
                  break;
               }
               _loc17_ = _loc11_.match(/vc\[([vof][actps]?)(\d*)?(\.[xyzw](\+\d{1,3})?)?\](\.[xyzw]{1,4})?|([vof][actps]?)(\d*)?(\.[xyzw]{1,4})?/gi);
               if(_loc17_.length != _loc16_.numRegister)
               {
                  this.§_-2H§ = "error: wrong number of operands. found " + _loc17_.length + " but expected " + _loc16_.numRegister + ".";
                  break;
               }
               _loc18_ = false;
               _loc19_ = 160;
               _loc20_ = _loc17_.length;
               _loc21_ = 0;
               while(_loc21_ < _loc20_)
               {
                  _loc22_ = false;
                  _loc23_ = _loc17_[_loc21_].match(/\[.*\]/ig);
                  if(_loc23_.length > 0)
                  {
                     _loc17_[_loc21_] = _loc17_[_loc21_].replace(_loc23_[0],"0");
                     if(param3)
                     {
                        trace("IS REL");
                     }
                     _loc22_ = true;
                  }
                  _loc24_ = _loc17_[_loc21_].match(/^\b[A-Za-z]{1,2}/ig);
                  _loc25_ = §_-5P§[_loc24_[0]];
                  if(this.§_-C§)
                  {
                     trace(_loc25_);
                  }
                  if(_loc25_ == null)
                  {
                     this.§_-2H§ = "error: could not parse operand " + _loc21_ + " (" + _loc17_[_loc21_] + ").";
                     _loc18_ = true;
                     break;
                  }
                  if(_loc5_)
                  {
                     if(!(_loc25_.flags & §_-7q§))
                     {
                        this.§_-2H§ = "error: register operand " + _loc21_ + " (" + _loc17_[_loc21_] + ") only allowed in vertex programs.";
                        _loc18_ = true;
                        break;
                     }
                     if(_loc22_)
                     {
                        this.§_-2H§ = "error: register operand " + _loc21_ + " (" + _loc17_[_loc21_] + ") relative adressing not allowed in fragment programs.";
                        _loc18_ = true;
                        break;
                     }
                  }
                  else if(!(_loc25_.flags & §_-K§))
                  {
                     this.§_-2H§ = "error: register operand " + _loc21_ + " (" + _loc17_[_loc21_] + ") only allowed in fragment programs.";
                     _loc18_ = true;
                     break;
                  }
                  _loc17_[_loc21_] = _loc17_[_loc21_].slice(_loc17_[_loc21_].search(_loc25_.name) + _loc25_.name.length);
                  _loc26_ = _loc22_ ? _loc23_[0].match(/\d+/) : _loc17_[_loc21_].match(/\d+/);
                  _loc27_ = 0;
                  if(_loc26_)
                  {
                     _loc27_ = uint(_loc26_[0]);
                  }
                  if(_loc25_.range < _loc27_)
                  {
                     this.§_-2H§ = "error: register operand " + _loc21_ + " (" + _loc17_[_loc21_] + ") index exceeds limit of " + (_loc25_.range + 1) + ".";
                     _loc18_ = true;
                     break;
                  }
                  _loc28_ = 0;
                  _loc29_ = _loc17_[_loc21_].match(/(\.[xyzw]{1,4})/);
                  _loc30_ = _loc21_ == 0 && !(_loc16_.flags & §_-KX§);
                  _loc31_ = _loc21_ == 2 && Boolean(_loc16_.flags & §_-2M§);
                  _loc32_ = 0;
                  _loc33_ = 0;
                  _loc34_ = 0;
                  if(_loc30_ && _loc22_)
                  {
                     this.§_-2H§ = "error: relative can not be destination";
                     _loc18_ = true;
                     break;
                  }
                  if(_loc29_)
                  {
                     _loc28_ = 0;
                     _loc36_ = uint(_loc29_[0].length);
                     _loc37_ = 1;
                     while(_loc37_ < _loc36_)
                     {
                        _loc35_ = _loc29_[0].charCodeAt(_loc37_) - "x".charCodeAt(0);
                        if(_loc35_ > 2)
                        {
                           _loc35_ = 3;
                        }
                        if(_loc30_)
                        {
                           _loc28_ |= 1 << _loc35_;
                        }
                        else
                        {
                           _loc28_ |= _loc35_ << (_loc37_ - 1 << 1);
                        }
                        _loc37_++;
                     }
                     if(!_loc30_)
                     {
                        while(_loc37_ <= 4)
                        {
                           _loc28_ |= _loc35_ << (_loc37_ - 1 << 1);
                           _loc37_++;
                        }
                     }
                  }
                  else
                  {
                     _loc28_ = _loc30_ ? uint(15) : 228;
                  }
                  if(_loc22_)
                  {
                     _loc38_ = _loc23_[0].match(/[A-Za-z]{1,2}/ig);
                     _loc39_ = §_-5P§[_loc38_[0]];
                     if(_loc39_ == null)
                     {
                        this.§_-2H§ = "error: bad index register";
                        _loc18_ = true;
                        break;
                     }
                     _loc32_ = _loc39_.emitCode;
                     _loc40_ = _loc23_[0].match(/(\.[xyzw]{1,1})/);
                     if(_loc40_.length == 0)
                     {
                        this.§_-2H§ = "error: bad index register select";
                        _loc18_ = true;
                        break;
                     }
                     _loc33_ = _loc40_[0].charCodeAt(1) - "x".charCodeAt(0);
                     if(_loc33_ > 2)
                     {
                        _loc33_ = 3;
                     }
                     _loc41_ = _loc23_[0].match(/\+\d{1,3}/ig);
                     if(_loc41_.length > 0)
                     {
                        _loc34_ = int(_loc41_[0]);
                     }
                     if(_loc34_ < 0 || _loc34_ > 255)
                     {
                        this.§_-2H§ = "error: index offset " + _loc34_ + " out of bounds. [0..255]";
                        _loc18_ = true;
                        break;
                     }
                     if(param3)
                     {
                        trace("RELATIVE: type=" + _loc32_ + "==" + _loc38_[0] + " sel=" + _loc33_ + "==" + _loc40_[0] + " idx=" + _loc27_ + " offset=" + _loc34_);
                     }
                  }
                  if(param3)
                  {
                     trace("  emit argcode=" + _loc25_ + "[" + _loc27_ + "][" + _loc28_ + "]");
                  }
                  if(_loc30_)
                  {
                     this.§_-Kd§.writeShort(_loc27_);
                     this.§_-Kd§.writeByte(_loc28_);
                     this.§_-Kd§.writeByte(_loc25_.emitCode);
                     _loc19_ -= 32;
                  }
                  else if(_loc31_)
                  {
                     if(param3)
                     {
                        trace("  emit sampler");
                     }
                     _loc42_ = 5;
                     _loc43_ = _loc14_.length;
                     _loc37_ = 0;
                     while(_loc37_ < _loc43_)
                     {
                        if(param3)
                        {
                           trace("    opt: " + _loc14_[_loc37_]);
                        }
                        _loc44_ = §_-1w§[_loc14_[_loc37_]];
                        if(_loc44_ == null)
                        {
                           trace("Warning, unknown sampler option: " + _loc14_[_loc37_]);
                        }
                        else
                        {
                           if(_loc44_.flag != §_-4Z§)
                           {
                              _loc42_ &= ~(15 << _loc44_.flag);
                           }
                           _loc42_ |= uint(_loc44_.mask) << uint(_loc44_.flag);
                        }
                        _loc37_++;
                     }
                     this.§_-Kd§.writeShort(_loc27_);
                     this.§_-Kd§.writeShort(0);
                     this.§_-Kd§.writeUnsignedInt(_loc42_);
                     if(param3)
                     {
                        trace("    bits: " + (_loc42_ - 5));
                     }
                     _loc19_ -= 64;
                  }
                  else
                  {
                     if(_loc21_ == 0)
                     {
                        this.§_-Kd§.writeUnsignedInt(0);
                        _loc19_ -= 32;
                     }
                     this.§_-Kd§.writeShort(_loc27_);
                     this.§_-Kd§.writeByte(_loc34_);
                     this.§_-Kd§.writeByte(_loc28_);
                     this.§_-Kd§.writeByte(_loc25_.emitCode);
                     this.§_-Kd§.writeByte(_loc32_);
                     this.§_-Kd§.writeShort(_loc22_ ? _loc33_ | 0x8000 : 0);
                     _loc19_ -= 64;
                  }
                  _loc21_++;
               }
               _loc21_ = 0;
               while(_loc21_ < _loc19_)
               {
                  this.§_-Kd§.writeByte(0);
                  _loc21_ += 8;
               }
               if(_loc18_)
               {
                  break;
               }
            }
            _loc9_++;
         }
         if(this.§_-2H§ != "")
         {
            this.§_-2H§ += "\n  at line " + _loc9_ + " " + _loc6_[_loc9_];
            this.§_-Kd§.length = 0;
            trace(this.§_-2H§);
         }
         if(this.§_-C§)
         {
            _loc45_ = "generated bytecode:";
            _loc46_ = this.§_-Kd§.length;
            _loc47_ = 0;
            while(_loc47_ < _loc46_)
            {
               if(!(_loc47_ % 16))
               {
                  _loc45_ += "\n";
               }
               if(!(_loc47_ % 4))
               {
                  _loc45_ += " ";
               }
               _loc48_ = this.§_-Kd§[_loc47_].toString(16);
               if(_loc48_.length < 2)
               {
                  _loc48_ = "0" + _loc48_;
               }
               _loc45_ += _loc48_;
               _loc47_++;
            }
            trace(_loc45_);
         }
         if(param3)
         {
            trace("AGALMiniAssembler.assemble time: " + (getTimer() - _loc4_) / 1000 + "s");
         }
         return this.§_-Kd§;
      }
      
      public function get §_-Kd§() : ByteArray
      {
         return this.§_-FE§;
      }
      
      public function get §_-a§() : String
      {
         return this.§_-2H§;
      }
   }
}

class OpCode
{
   
   private var _flags:uint;
   
   private var _numRegister:uint;
   
   private var _name:String;
   
   private var _emitCode:uint;
   
   public function OpCode(param1:String, param2:uint, param3:uint, param4:uint)
   {
      super();
      this._name = param1;
      this._numRegister = param2;
      this._emitCode = param3;
      this._flags = param4;
   }
   
   public function get emitCode() : uint
   {
      return this._emitCode;
   }
   
   public function get flags() : uint
   {
      return this._flags;
   }
   
   public function get numRegister() : uint
   {
      return this._numRegister;
   }
   
   public function get name() : String
   {
      return this._name;
   }
   
   public function toString() : String
   {
      return "[OpCode name=\"" + this._name + "\", numRegister=" + this._numRegister + ", emitCode=" + this._emitCode + ", flags=" + this._flags + "]";
   }
}

class Register
{
   
   private var _longName:String;
   
   private var _flags:uint;
   
   private var _name:String;
   
   private var _range:uint;
   
   private var _emitCode:uint;
   
   public function Register(param1:String, param2:String, param3:uint, param4:uint, param5:uint)
   {
      super();
      this._name = param1;
      this._longName = param2;
      this._emitCode = param3;
      this._range = param4;
      this._flags = param5;
   }
   
   public function get emitCode() : uint
   {
      return this._emitCode;
   }
   
   public function get longName() : String
   {
      return this._longName;
   }
   
   public function get name() : String
   {
      return this._name;
   }
   
   public function get flags() : uint
   {
      return this._flags;
   }
   
   public function toString() : String
   {
      return "[Register name=\"" + this._name + "\", longName=\"" + this._longName + "\", emitCode=" + this._emitCode + ", range=" + this._range + ", flags=" + this._flags + "]";
   }
   
   public function get range() : uint
   {
      return this._range;
   }
}

class Sampler
{
   
   private var _flag:uint;
   
   private var _name:String;
   
   private var _mask:uint;
   
   public function Sampler(param1:String, param2:uint, param3:uint)
   {
      super();
      this._name = param1;
      this._flag = param2;
      this._mask = param3;
   }
   
   public function get mask() : uint
   {
      return this._mask;
   }
   
   public function get name() : String
   {
      return this._name;
   }
   
   public function get flag() : uint
   {
      return this._flag;
   }
   
   public function toString() : String
   {
      return "[Sampler name=\"" + this._name + "\", flag=\"" + this._flag + "\", mask=" + this.mask + "]";
   }
}
