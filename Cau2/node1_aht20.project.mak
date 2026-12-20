####################################################################
# Automatically-generated file. Do not edit!                       #
# Makefile Version 16                                              #
####################################################################

BASE_SDK_PATH = /home/artorius/SimplicityStudio/SDKs/simplicity_sdk
BASE_PKG_PATH = /home/artorius/.silabs/slt/installs
UNAME:=$(shell $(POSIX_TOOL_PATH)uname -s | $(POSIX_TOOL_PATH)sed -e 's/^\(CYGWIN\).*/\1/' | $(POSIX_TOOL_PATH)sed -e 's/^\(MINGW\).*/\1/')
ifeq ($(UNAME),MINGW)
# Translate "C:/super" into "/C/super" for MinGW make.
SDK_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_SDK_PATH) | sed s/://)
PKG_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_PKG_PATH) | sed s/://)
endif
SDK_PATH ?= $(BASE_SDK_PATH)
PKG_PATH ?= $(BASE_PKG_PATH)
COPIED_SDK_PATH ?= 

# This uses the explicit build rules below
PROJECT_SOURCE_FILES =

C_SOURCE_FILES   += $(filter %.c, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cpp, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cc, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.s, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.S, $(PROJECT_SOURCE_FILES))
LIB_FILES        += $(filter %.a, $(PROJECT_SOURCE_FILES))

C_DEFS += \

ASM_DEFS += \

INCLUDES += \
 -Iautogen

GROUP_START =-Wl,--start-group
GROUP_END =-Wl,--end-group

PROJECT_LIBS = \

LIBS += $(GROUP_START) $(PROJECT_LIBS) $(GROUP_END)

LIB_FILES += $(filter %.a, $(PROJECT_LIBS))

C_FLAGS += \

CXX_FLAGS += \

ASM_FLAGS += \

LD_FLAGS += \


####################################################################
# Pre/Post Build Rules                                             #
####################################################################
pre-build:
	# No pre-build defined

post-build: $(OUTPUT_DIR)/$(PROJECTNAME).out
	# No post-build defined

####################################################################
# SDK Build Rules                                                  #
####################################################################
$(OUTPUT_DIR)/project/autogen/gatt_db.o: autogen/gatt_db.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/gatt_db.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/gatt_db.c
CDEPS += $(OUTPUT_DIR)/project/autogen/gatt_db.d
OBJS += $(OUTPUT_DIR)/project/autogen/gatt_db.o

# Automatically-generated Simplicity Studio Metadata
# Please do not edit or delete these lines!
# SIMPLICITY_STUDIO_METADATA=eJy1Vetu2jAUfpUoPydmh/SyNaJUE6UrWxkIQqWpriLjGOItiSPH6UWId99xbtCuq7pJk5Cxz9X+zndONvZ0NvkyHPjBbDLxbc/eEHs2vPrkj66Hwb6K2B6xib21O63HfLKYDYZzcOqdPSSxdcdVLmR6Suwucoht8ZTJUKRrECz8i/cfiX3WJ2kvU/IHZ9qC/4wr/Thn8A82tZzYYGRZvZWMQ66slCZGSQst1zytlUYtYt4o11TrIFwiBkkLJUBitB6OZMIxVVoqUeT4UrLApxm+/NoNvtHkEPuXwWd/7ONplRgPaOHiVIa8G9BIuw6uk+K9+Pi1/NF/zh81+Xu4Qqc6MJmuxLpQVAP6zZ3O+YoWMaBpxXTJ4yeSpaQqHMgkA4+liIV+BDWTCcoFGOeo1KNUptxzkFPWMoNnPPdIWIGoShBfqQMXJWu3W23Njjqus+o67qFIDlzw11LGLKIifR4EdHn485XLgBblmjJYBew913GP0DE6QMHJh2One9Q9cXasCHnOlMgMEP0e3j9VsD2BypAR16yDPTB7PhpPr0aDkf89mPuL89EkGE/OF1clx2+gM5aFiLVIhw8sLiA49MTNbYfYiifyjodwXNE4553WcC4LxSq7lsL7bOr8LoUam5CJDIuYl03XNIw3HpdCC3otzb1aekoIsSOtMw/j+/v7BjUAEOd5Qy3EmVTcWFr1zUo3rYpKKMLyXDBU5UU510WGaAawB0sovEENoTVjpXkWJk/8+6REV6QAi5kAOdBFa66qLOidWbExauFu3tIvMajvBK81Ebe3L1Ziej5uRw0hz4cNSF4cN2Q3cMCk7o23vNNEfGVCQVwwgF89p3bB9yZVa9SYwlTYGe7xAIRtXSpUjQiicGAqD1shfmvM6N9i7ubKTlRWNeRTqiM4VuMt10UopNdUE7dvroLtdRX5Q1/BN2Q6nPmjsrU2ZgwA0zeGKDmFVppryX5eUyXoMob+IUYNy2Zr1m1Jmnac/ZWj+X5BNQUPLwC43PT1rb39BQL9Y8A==END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA