package body Hash_fun is
   function Hash_1 (w : String; m : Natural) return Natural is
      
   begin
      return w'Length mod m;
   end Hash_1;

   function Hash_2 (w : String; m : Natural) return Natural is
      Somme : Natural :=0;
   begin
      for i in w'Range loop
         Somme := Somme + Character'Pos(w(i));
      end loop;

      return Somme mod m;
   end Hash_2;
   
end Hash_fun;