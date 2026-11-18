package alternativa.engine3d.loaders.collada
{
   import flash.utils.ByteArray;
   
   use namespace collada;
   
   public class DaeElement
   {
      
      private static var §_-8s§:ByteArray = new ByteArray();
      
      public var data:XML;
      
      private var §_-MV§:int = -1;
      
      public var §_-6v§:DaeDocument;
      
      public function DaeElement(param1:XML, param2:DaeDocument)
      {
         super();
         this.§_-6v§ = param2;
         this.data = param1;
      }
      
      protected function §_-2s§(param1:XML) : Array
      {
         var _loc5_:String = null;
         var _loc2_:Array = param1.text().toString().split(/\s+/);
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
      
      protected function §_-Am§(param1:XML) : String
      {
         var _loc2_:String = null;
         if(param1 != null)
         {
            _loc2_ = param1.toString();
            §_-8s§.position = 0;
            §_-8s§.writeUTF(_loc2_);
            §_-8s§.position = 0;
            return §_-8s§.readUTF();
         }
         return null;
      }
      
      protected function parseImplementation() : Boolean
      {
         return true;
      }
      
      protected function §_-D-§(param1:XML) : Array
      {
         var _loc5_:String = null;
         var _loc2_:Array = param1.text().toString().split(/\s+/);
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
      
      public function §_-JN§() : Boolean
      {
         if(this.§_-MV§ < 0)
         {
            this.§_-MV§ = this.parseImplementation() ? 1 : 0;
            return this.§_-MV§ != 0;
         }
         return this.§_-MV§ != 0;
      }
      
      protected function §_-4B§(param1:XML) : Array
      {
         return param1.text().toString().split(/\s+/);
      }
      
      protected function §_-L§(param1:XML) : Number
      {
         var _loc2_:String = param1.toString().replace(/,/,".");
         return parseFloat(_loc2_);
      }
      
      public function get id() : String
      {
         var _loc1_:XML = this.data.@id[0];
         return _loc1_ == null ? null : _loc1_.toString();
      }
   }
}

