/*
 * fmod_errors.h - reconstruction of the FMOD 3 SDK error string helper
 * (the original shipped as a header-only table).
 */
#ifndef _FMOD_ERRORS_H
#define _FMOD_ERRORS_H

#include <fmod.h>

#ifdef __cplusplus
extern "C" {
#endif

static inline const char *FMOD_ErrorString(FMOD_RESULT errcode)
{
    switch (errcode)
    {
        case FMOD_OK:                              return "No errors.";
        case FMOD_ERR_ALLOCATED:                   return "The output object created by the soundcard/driver was already in use.";
        case FMOD_ERR_BADCOMMAND:                  return "Tried to send a command on a channel which is not currently enabled or accessible.";
        case FMOD_ERR_CHANNEL_STOLEN:              return "The channel was stolen by a higher priority sound and lost.";
        case FMOD_ERR_DMA:                         return "No DMA channels are available.";
        case FMOD_ERR_DSP_CONNECTION:              return "The DSP connection was invalid.";
        case FMOD_ERR_DSP_INVALID:                 return "The DSP unit handle is invalid or has been deleted.";
        case FMOD_ERR_FILE_BAD:                    return "Error loading file.";
        case FMOD_ERR_FILE_COULDNOTSEEK:           return "Couldn't perform seek operation.";
        case FMOD_ERR_FILE_NOTFOUND:               return "File not found.";
        case FMOD_ERR_FORMAT:                      return "Incompatible hardware format.";
        case FMOD_ERR_INIT:                        return "The output initialization has failed, either due to a lack of drivers, initialization problems, or system problems.";
        case FMOD_ERR_INVALID_PARAM:               return "An invalid parameter was passed to this function.";
        case FMOD_ERR_MEMORY:                      return "Out of memory.";
        case FMOD_ERR_NETWORK:                     return "Something went wrong with networking.";
        case FMOD_ERR_NOTREADY:                    return "A resource was not ready for use right now.";
        case FMOD_ERR_OUTPUT_DISCONNECTED:         return "The output has been disconnected or lost.";
        case FMOD_ERR_PLUGIN_VERSION_MISMATCH:     return "FMOD DSP plugin dll used a version mismatch.";
        case FMOD_ERR_RECORD:                      return "A recording related error has occurred.";
        case FMOD_ERR_TCPNPC:                      return "Error: The version of the game or tool is out of date and the server or client has refused the connection.";
        case FMOD_ERR_UNKNOWN:                     return "Unknown error.";
        case FMOD_ERR_UNCABINET:                   return "CAB extraction reference error.";
        default:                                   return "Unrecognized error code.";
    }
}

#ifdef __cplusplus
}
#endif

#endif /* _FMOD_ERRORS_H */
