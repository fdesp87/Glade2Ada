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

with G2a.GTogglebutton; use G2a.GTogglebutton;
with G2a.GProperty;     use G2a.GProperty;
with G2a.GEnumerations; use G2a.GEnumerations;

package G2a.GMenubutton is

   type Menubutton_Block is new Togglebutton_Block with record
      Popup       : String_Access; --  pending
      Align_With  : String_Access; --  pending
      Direction   : Popup_Direction_Enum;
      Use_Popover : Boolean;
      Popover     : String_Access; --  pending
   end record;
   type Menubutton is access all Menubutton_Block'Class;

   procedure Get_New (Tbt : out Menubutton;
                      ID  : String := "");

   overriding procedure Process_Property (OB : in out Menubutton_Block;
                                          P  : Property);

   Default_Use_Popover : constant Boolean := True;

   Default_Menubutton_Block : constant Menubutton_Block :=
       (Default_Togglebutton_Block
        with
        Popup       => null,
        Align_With  => null,
        Direction   => Default_Popup_Direction,
        Use_Popover => Default_Use_Popover,
        Popover     => null);

end G2a.GMenubutton;
