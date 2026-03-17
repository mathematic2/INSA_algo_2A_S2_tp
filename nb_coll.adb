with Ada.Text_IO;
with Ada.Strings.Unbounded;
with Hash_fun;

use Ada.Text_IO;
use Ada.Strings.Unbounded;
use Hash_fun;

procedure Nb_coll is

   type Hash_Function is access function (Mot : String; Size : Natural) return Natural;

   function Count_Collision(File_Name : String; m :Natural; Hash_f : Hash_Function) return Natural is
       F : File_Type;
       w : Unbounded_String;
       Collision : Natural := 0;
       type Tab_Count is array (Natural range <>) of Natural;
       Nbr_Occurrences : Tab_Count(0 .. m-1) := (others => 0);
       I : Natural;
       n : Natural;
      
   begin
      Open(F, In_File, File_Name);

      while not End_Of_File(F) loop
         w := To_Unbounded_String(Get_Line(F));
         I := Hash_f (To_String(w), m);
         Nbr_Occurrences(I) := Nbr_Occurrences(I) + 1;
      end loop;

      Close(F);

      for x in Nbr_Occurrences'Range loop
         if Nbr_Occurrences(x) > 1 then
            n := Nbr_Occurrences(x);
            Collision := Collision + n*(n-1)/2;
         end if;
      end loop;

      return Collision; 
   end Count_Collision;

begin
   Put_Line("Collisions =" & Natural'Image(Count_Collision("dumas", 100, Hash_1'Access)));
   Put_Line("Collisions =" & Natural'Image(Count_Collision("dumas", 100, Hash_2'Access)));
end Nb_coll;
