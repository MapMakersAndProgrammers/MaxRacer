package alternativa.engine3d.loaders.collada
{
   import flash.utils.ByteArray;
   
   use namespace collada;
   
   public class DaeElement
   {
      
      private static var _byteArray:ByteArray = new ByteArray();
      
      public var data:XML;
      
      private var _parsed:int = -1;
      
      public var document:DaeDocument;
      
      public function DaeElement(data:XML, document:DaeDocument)
      {
         super();
         this.document = document;
         this.data = data;
      }
      
      protected function parseIntsArray(element:XML) : Array
      {
         var _loc5_:String = null;
         var _loc2_:Array = element.text().toString().split(/\s+/);
         var _loc3_:int = 0;
         var _loc4_:int = int(_loc2_.length);
         while(_loc3_ < _loc4_)
         {
            _loc5_ = _loc2_[_loc3_];
            _loc2_[_loc3_] = parseInt(_loc5_,10);
            _loc3_++;
         }
         return _loc2_;
      }
      
      protected function cloneString(param1:XML) : String
      {
         var _loc2_:String = null;
         if(param1 != null)
         {
            _loc2_ = param1.toString();
            _byteArray.position = 0;
            _byteArray.writeUTF(_loc2_);
            _byteArray.position = 0;
            return _byteArray.readUTF();
         }
         return null;
      }
      
      protected function parseImplementation() : Boolean
      {
         return true;
      }
      
      protected function parseNumbersArray(element:XML) : Array
      {
         var _loc5_:String = null;
         var _loc2_:Array = element.text().toString().split(/\s+/);
         var _loc3_:int = 0;
         var _loc4_:int = int(_loc2_.length);
         while(_loc3_ < _loc4_)
         {
            _loc5_ = _loc2_[_loc3_];
            if(_loc5_.indexOf(",") != -1)
            {
               _loc5_ = _loc5_.replace(/,/,".");
            }
            _loc2_[_loc3_] = parseFloat(_loc5_);
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function get name() : String
      {
         var _loc1_:XML = this.data.@name[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
      
      public function get sid() : String
      {
         var _loc1_:XML = this.data.@sid[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
      
      public function parse() : Boolean
      {
         if(this._parsed < 0)
         {
            this._parsed = this.parseImplementation() ? 1 : 0;
            return this._parsed != 0;
         }
         return this._parsed != 0;
      }
      
      protected function parseStringArray(element:XML) : Array
      {
         return element.text().toString().split(/\s+/);
      }
      
      protected function parseNumber(element:XML) : Number
      {
         var _loc2_:String = element.toString().replace(/,/,".");
         return parseFloat(_loc2_);
      }
      
      public function get id() : String
      {
         var _loc1_:XML = this.data.@id[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
   }
}

