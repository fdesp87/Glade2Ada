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
with G2a.GObject; use G2a.GObject;

package body G2a.GViewport is

   procedure Get_New (Bx : out Viewport;
                      ID : String := "") is
   begin
      Bx := new Viewport_Block'(Default_Viewport_Block);
      Bx.ID := new String'(ID);
      Bx.Gtk_Class := Gtk_Viewport;
      Insert_In_Object_Table (Object (Bx));
   end Get_New;

   ----------------------------------------------------------------------
   overriding procedure Process_Property (OB : in out Viewport_Block;
                                          P  : Property) is
   begin
      --  process its properties
      case P.Prop is
         when Shadow_Type_Property =>
            OB.Shadow_Type := Convert_To_Shadow_Type (P.String_Value.all);
            return;
         when Hadjustment_Property =>
            OB.Hadjustment := P.String_Value;
            return;
         when HScroll_Policy_Property =>
            OB.Hscroll_Policy := Convert_To_Scroll_Policy (P.String_Value.all);
            return;
         when Vadjustment_Property =>
            OB.Vadjustment := P.String_Value;
            return;
         when VScroll_Policy_Property =>
            OB.Vscroll_Policy := Convert_To_Scroll_Policy (P.String_Value.all);
            return;

         when others => null;
      end case;

      --  call the parent to process parent's properties
      Container_Block (OB).Process_Property (P);
   end Process_Property;

end G2a.GViewport;
