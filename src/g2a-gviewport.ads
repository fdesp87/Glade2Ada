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

with G2a.GContainer;      use G2a.GContainer;
with G2a.GProperty;       use G2a.GProperty;
with G2a.GEnumerations;   use G2a.GEnumerations;

package G2a.GViewport is

   type Viewport_Block is new Container_Block with record
      Shadow_Type    : Shadow_Type_Enum;
      Hadjustment    : String_Access; --  pending
      Hscroll_Policy : Scroll_Policy_Enum;
      Vadjustment    : String_Access; --  pending
      Vscroll_Policy : Scroll_Policy_Enum;
   end record;

   type Viewport is access all Viewport_Block'Class;

   procedure Get_New (Bx :  out Viewport;
                      ID : String := "");

   overriding procedure Process_Property (OB : in out Viewport_Block;
                                          P  : Property);

   Default_Viewport_Block : constant Viewport_Block :=
                              (Default_Container_Block with
                               Shadow_Type    => In_Shadow,
                               Hadjustment    => null,
                               Hscroll_Policy => Default_Scroll_Policy,
                               Vadjustment    => null,
                               Vscroll_Policy => Default_Scroll_Policy);

end G2a.GViewport;
