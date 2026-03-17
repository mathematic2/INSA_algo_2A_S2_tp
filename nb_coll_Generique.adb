with Ada.Text_IO;
with Ada.Strings.Unbounded;
with Hash_fun;

use Ada.Text_IO;
use Ada.Strings.Unbounded;
use Hash_fun;

procedure Nb_coll is

   generic
      with function Hash(Mot : String; Size : Natural) return Natural;
   function Count_Collision(File_Name : String; m :tural) return Natural;

   function Count_Collision(File_Name : String; m : Natural) return Natural is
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
         I := Hash(To_String(w), m);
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

   function Count_Collision_H1 is new Count_Collision(Hash_1);
   function Count_Collision_H2 is new Count_Collision(Hash_2);

begin
   Put_Line(Natural'Image(Count_Collision_H1("dumas", 100)));
   Put_Line(Natural'Image(Count_Collision_H2("dumas", 100)));
end Nb_coll;
