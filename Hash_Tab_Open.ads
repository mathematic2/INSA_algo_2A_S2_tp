with Ada.Strings.Unbounded;
use Ada.Strings.Unbounded;

package Hash_Tab_Open is

   Full_Table : exception;

   type T_Hash_Tab is limited private;

   procedure Create (H : out T_Hash_Tab; m : Natural);
   procedure Insert (H : in out T_Hash_Tab; w : in String; v : in Natural);
   function Search (H : in T_Hash_Tab; w : in String) return Natural;
private
   type association is record
      Key : Unbounded_String;
      Value : Natural;
   end record;

   type Ptr_Association is access association;

   type Tab_Assoc is array (Natural range <>) of Ptr_Association;
   type Ptr_Tab_Assoc is access Tab_Assoc;

   type T_Hash_Tab is record
      Data : Ptr_Tab_Assoc;
      Size : Natural;
   end record;
   
end Hash_Tab_Open;