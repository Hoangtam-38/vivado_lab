COMPILER :=
ARCHIVER :=
CP := cp
COMPILER_FLAGS :=
EXTRA_COMPILER_FLAGS :=
LIB := libxil.a

RELEASEDIR := ../../../lib
INCLUDEDIR := ../../../include
INCLUDES := -I./. -I${INCLUDEDIR}

INCLUDEFILES := pwm_ip1.h
LIBSOURCES   := pwm_ip1.c pwm_ip1_selftest.c
OUTS         := pwm_ip1.o pwm_ip1_selftest.o

libs:
	@echo "Compiling pwm_ip1..."
	$(COMPILER) $(COMPILER_FLAGS) $(EXTRA_COMPILER_FLAGS) $(INCLUDES) -c $(LIBSOURCES)
	$(ARCHIVER) -rcs ${RELEASEDIR}/${LIB} ${OUTS}
	$(MAKE) clean

include:
	${CP} $(INCLUDEFILES) $(INCLUDEDIR)

clean:
	rm -rf ${OUTS}