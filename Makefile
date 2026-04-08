# Makefile for footnote lisp code

# This file is part of XEmacs.

# XEmacs is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the
# Free Software Foundation; either version 2, or (at your option) any
# later version.

# XEmacs is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
# for more details.

# You should have received a copy of the GNU General Public License
# along with XEmacs; see the file COPYING.  If not, write to
# the Free Software Foundation, Inc., 59 Temple Place - Suite 330,
# Boston, MA 02111-1307, USA.

# For the time being, remove MULE_ELCS from the all dependencies if
# building without Mule.

VERSION = 1.18
AUTHOR_VERSION = 0.18x
MAINTAINER = SL Baur <steve@xemacs.org>
PACKAGE = footnote
PKG_TYPE = regular
REQUIRES = mail-lib xemacs-base
CATEGORY = standard

include ../../Local.rules.inc

ELCS = footnote.elc

ifeq ($(BUILD_WITHOUT_MULE),)
ELCS += footnote-cyrillic.elc footnote-greek.elc \
	footnote-han.elc footnote-hebrew.elc footnote-kana.elc
endif

include ../../XEmacs.rules
