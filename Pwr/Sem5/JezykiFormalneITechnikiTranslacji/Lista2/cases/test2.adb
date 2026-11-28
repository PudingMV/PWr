-- header "quotes" and "" and a second -- that stays inside this comment
with Ada.Text_IO;

procedure Edge_Cases is
   Empty : constant String := "";
   Just_Dashes : constant String := "--";
   Dash_In_Text : constant String := "a--b";
   Quoted_Dash : constant String := "say ""--"" please";
   Ends_With_Dash : constant String := "end--";
   Only_Quote : constant String := """";
   Two_Quotes : constant String := """""";

   Hyphen_Char : constant Character := '-';
   Quote_Char : constant Character := ''';

   Size : constant Natural := Integer'Size;
   Len : constant Natural := "a--b"'Length;
   Image : constant String := Integer'Image (42);
   Qualified : constant String := String'("a--b");
   Split_Qualified : constant String := String' -- tick, then comment
      ("still--text");

   Spaced_Minuses : constant Integer := 10 - -3;
   Glued_Comment : constant Integer := 10--3
      ;

   Greeting : constant String := "Hello"; -- say "hi"
   No_Space : constant String := "";--comment glued to the string
begin
   -- whole line, with "quotes", "" doubles, and -- more dashes
   Ada.Text_IO.Put_Line (Just_Dashes & Dash_In_Text); -- "--" is text
   Ada.Text_IO.Put_Line (Quoted_Dash);
   Ada.Text_IO.Put_Line ("--left" & "--right");
   Ada.Text_IO.Put_Line (Empty); --
   Ada.Text_IO.Put_Line (Quote_Char & Hyphen_Char);
end Edge_Cases;
-- trailer comment with an unclosed " quote