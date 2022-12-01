#pragma once

//NUL4.h resource management only

#define _BSD_SOURCE  1
#define _SVID_SOURCE 1

#define BYTE uint8_t

#ifdef __cplusplus
    extern "C" {
#endif

#include "la_util.h"

#include "la_interface.h"

#include "la_data.h"
//#include "la_icon.h"
#include "la_tns.h"


#ifdef __cplusplus
    }
#endif

#include "math.h"
//#include "LA_AV.h"
//#include <direct.h>
//#include <io.h>

#include <unistd.h>
#include <dirent.h>
#include <locale.h>
#include <stddef.h> //offsetof
#include <stdio.h>
#include <time.h>
#include <sys/stat.h>
