with hash_fun;
with Ada.Text_IO;
use Hash_fun;
use Ada.Text_IO;
procedure Test_Hash is
begin
   Put_Line("Test Hash_1:");

   Put_Line("chat, 10 ->" & Natural'Image(Hash_1("chat", 10)));
   Put_Line("bonjour, 5 ->" & Natural'Image(Hash_1("bonjour", 5)));

end Test_Hash;