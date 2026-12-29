------------------------------------------------------------------------------
--                 G L A D E    T O     A d a                               --
--                                                                          --
--                     Copyright (C) 2025 Juan L. Freniche                  --
--                                                                          --
-- This program is free software;  you can redistribute it and/or modify it --
-- under terms of the  GNU General Public License  as published by the Free --
-- Software  Foundation;  either version 3,  or (at your  option) any later --
-- version. It is is distributed in the hope that it will be useful,        --
-- but WITHOUT ANY WARRANTY;  without even the implied warranty of MERCHAN- --
-- TABILITY or FITNESS FOR A PARTICULAR PURPOSE.                            --
--                                                                          --
-- You should have received a copy of the GNU General Public License and    --
-- a copy of the GCC Runtime Library Exception along with this program;     --
-- see the file COPYING3.  If not, see <http://www.gnu.org/licenses/>.      --
--                                                                          --
------------------------------------------------------------------------------
with G2a.GObject;       use G2a.GObject;

package body G2a.GMenubutton is

   ----------------------------------------------------------------------
   procedure Get_New (Tbt : out Menubutton;
                      ID  : String := "") is
   begin
      Tbt := new Menubutton_Block'(Default_Menubutton_Block);
      Tbt.ID := new String'(ID);
      Tbt.Gtk_Class := Gtk_Menu_Button;
      Insert_In_Object_Table (Object (Tbt));
   end Get_New;

   ----------------------------------------------------------------------
   overriding procedure Process_Property (OB : in out Menubutton_Block;
                                          P  : Property) is
   begin
      --  process its properties
      case P.Prop is
         when Popup_Property =>
            OB.Popup := P.String_Value;
            return;
         when Align_With_Property =>
            OB.Align_With := P.String_Value;
            return;
         when Direction_Property =>
            OB.Direction := Convert_To_Popup_Direction (P.String_Value.all);
            return;
         when Use_Popover_Property =>
            OB.Use_Popover := P.Boolean_Value;
            return;
         when Popover_Property =>
            OB.Popover := P.String_Value;
            return;

         when others => null;
      end case;

      --  call the parent to process parent's properties
      Togglebutton_Block (OB).Process_Property (P);
   end Process_Property;

end G2a.GMenubutton;
