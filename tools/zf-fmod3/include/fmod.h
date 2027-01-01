/*
 * fmod.h - low-level reconstruction of the FMOD 3.75 public API surface
 * as used by Zyberflux (the original SDK headers are long lost; the
 * library binary libfmod.so survives in the zyberflux tree and exports
 * the matching FMOD 3 symbols - FSOUND_GetVersion() returns 3.75).
 *
 * Only the types, constants and entry points that client code actually
 * references are declared; values follow the published FMOD 3.75
 * constants.
 */
#ifndef _FMOD_H
#define _FMOD_H

#ifdef __cplusplus
extern "C" {
#endif

#define FMOD_VERSION 3.75f

#ifndef F_CALLBACKAPI
#define F_CALLBACKAPI
#endif
#ifndef F_API
#define F_API
#endif

typedef int            FMOD_BOOL;
typedef unsigned int   FSOUND_TIME;
typedef void           FSOUND_SAMPLE;
typedef void           FSOUND_STREAM;
typedef void           FSOUND_DSPUNIT;

typedef enum FMOD_RESULT
{
    FMOD_OK = 0,
    FMOD_ERR_ALLOCATED,
    FMOD_ERR_BADCOMMAND,
    FMOD_ERR_CHANNEL_STOLEN,
    FMOD_ERR_DMA,
    FMOD_ERR_DSP_CONNECTION,
    FMOD_ERR_DSP_INVALID,
    FMOD_ERR_FILE_BAD,
    FMOD_ERR_FILE_COULDNOTSEEK,
    FMOD_ERR_FILE_NOTFOUND,
    FMOD_ERR_FORMAT,
    FMOD_ERR_INIT,
    FMOD_ERR_INVALID_PARAM,
    FMOD_ERR_MEMORY,
    FMOD_ERR_NETWORK,
    FMOD_ERR_NOTREADY,
    FMOD_ERR_OUTPUT_DISCONNECTED,
    FMOD_ERR_PLUGIN_VERSION_MISMATCH,
    FMOD_ERR_RECORD,
    FMOD_ERR_TCPNPC,
    FMOD_ERR_UNKNOWN,
    FMOD_ERR_UNCABINET,
    FMOD_NUM_RESULTS
} FMOD_RESULT;

/* system */
FMOD_BOOL      FSOUND_Init(int mixrate, int maxsoftwarechannels,
                           unsigned int flags);
void           FSOUND_Close(void);
float          FSOUND_GetVersion(void);
FMOD_RESULT    FSOUND_GetError(void);
int            FSOUND_GetNumDrivers(void);
const char    *FSOUND_GetDriverName(int id);
FMOD_BOOL      FSOUND_SetDriver(int id);
int            FSOUND_GetDriver(void);
FMOD_BOOL      FSOUND_SetOutput(int mode);
int            FSOUND_GetOutput(void);
FMOD_BOOL      FSOUND_SetMixer(int mode);
int            FSOUND_GetMixer(void);

/* output / mixer enumerations */
#define FSOUND_OUTPUT_NOSOUND   0x00000000
#define FSOUND_OUTPUT_WINMM     0x00000001
#define FSOUND_OUTPUT_DSOUND    0x00000002
#define FSOUND_OUTPUT_OSS       0x00000004
#define FSOUND_OUTPUT_ESD       0x00000008
#define FSOUND_OUTPUT_ALSA      0x00000010
#define FSOUND_OUTPUT_ASIO      0x00000020

#define FSOUND_MIXER_QUALITY_FPU    0
#define FSOUND_MIXER_QUALITY_MMXP5  1
#define FSOUND_MIXER_QUALITY_MMXP6  2
/* RECONSTRUCTION GUESS: the legacy mixer aliases must take distinct
 * values - zyberflux's audiotest switch() labels all six names. */
#define FSOUND_MIXER_BLENDMODE      3
#define FSOUND_MIXER_MMXP5          4
#define FSOUND_MIXER_MMXP6          5

/* sample modes */
#define FSOUND_LOOP_OFF         0x00000001
#define FSOUND_LOOP_NORMAL      0x00000002
#define FSOUND_LOOP_BIDI        0x00000004
#define FSOUND_8BITS            0x00000008
#define FSOUND_16BITS           0x00000010
#define FSOUND_FLOAT            0x00000020
#define FSOUND_MONO             0x00000040
#define FSOUND_STEREO           0x00000080
#define FSOUND_UNSIGNED         0x00000100
#define FSOUND_SIGNED           0x00000000
#define FSOUND_LITTLEENDIAN     0x00000000
#define FSOUND_BIGENDIAN        0x00000200
#define FSOUND_NORMAL           (FSOUND_16BITS | FSOUND_STEREO | \
                                 FSOUND_SIGNED | FSOUND_LITTLEENDIAN)

#define FSOUND_MPEGACCURATE     0x00008000
#define FSOUND_LOADRAW          0x01000000
#define FSOUND_LOADMEMORY       0x02000000

#define FSOUND_FREE             (-1)
#define FSOUND_UNMANAGED        (-2)

/* samples */
FSOUND_SAMPLE *FSOUND_Sample_Load(int index, const char *name,
                                  unsigned int mode, int offset, int length);
void           FSOUND_Sample_Free(FSOUND_SAMPLE *sample);
FMOD_BOOL      FSOUND_Sample_SetMode(FSOUND_SAMPLE *sample,
                                     unsigned int mode);
const char    *FSOUND_Sample_GetName(FSOUND_SAMPLE *sample);

/* channels */
int            FSOUND_PlaySound(int channel, FSOUND_SAMPLE *sample);
FMOD_BOOL      FSOUND_StopSound(int channel);
FMOD_BOOL      FSOUND_SetVolume(int channel, int vol);

/* streams */
FSOUND_STREAM *FSOUND_Stream_Open(const char *name, unsigned int mode,
                                  int offset, int length);
FMOD_BOOL      FSOUND_Stream_Close(FSOUND_STREAM *stream);
FMOD_BOOL      FSOUND_Stream_Stop(FSOUND_STREAM *stream);
int            FSOUND_Stream_Play(int channel, FSOUND_STREAM *stream);
FMOD_BOOL      FSOUND_Stream_SetBufferSize(int ms);
FMOD_BOOL      FSOUND_Stream_SetLoopCount(FSOUND_STREAM *stream, int count);
FMOD_BOOL      FSOUND_Stream_SetPosition(FSOUND_STREAM *stream,
                                         FSOUND_TIME pos);
FSOUND_TIME    FSOUND_Stream_GetPosition(FSOUND_STREAM *stream);
FSOUND_TIME    FSOUND_Stream_GetLength(FSOUND_STREAM *stream);
int            FSOUND_Stream_GetLengthMs(FSOUND_STREAM *stream);
FSOUND_TIME    FSOUND_Stream_GetTime(FSOUND_STREAM *stream);
int            FSOUND_Stream_GetNumSyncPoints(FSOUND_STREAM *stream);

typedef signed char (F_CALLBACKAPI *FSOUND_STREAMCALLBACK)
    (FSOUND_STREAM *stream, void *buff, int len, void *userdata);

FMOD_BOOL      FSOUND_Stream_SetEndCallback(FSOUND_STREAM *stream,
                FSOUND_STREAMCALLBACK callback, void *userdata);
FMOD_BOOL      FSOUND_Stream_SetSyncCallback(FSOUND_STREAM *stream,
                FSOUND_STREAMCALLBACK callback, void *userdata);

/* DSP */
FSOUND_DSPUNIT *FSOUND_DSP_GetFFTUnit(void);
FMOD_BOOL      FSOUND_DSP_SetActive(FSOUND_DSPUNIT *unit, FMOD_BOOL active);
float         *FSOUND_DSP_GetSpectrum(void);

/* music (module) playback */
typedef void FMUSIC_MODULE;

FMUSIC_MODULE *FMUSIC_LoadSong(const char *name);
void           FMUSIC_FreeSong(FMUSIC_MODULE *module);
FMOD_BOOL      FMUSIC_PlaySong(FMUSIC_MODULE *module);
FMOD_BOOL      FMUSIC_SetLooping(FMUSIC_MODULE *module, FMOD_BOOL looping);
int            FMUSIC_GetGlobalVolume(FMUSIC_MODULE *module);
int            FMUSIC_GetMasterVolume(FMUSIC_MODULE *module);
FMOD_BOOL      FMUSIC_SetMasterSpeed(FMUSIC_MODULE *module, float speed);
unsigned int   FMUSIC_GetTime(FMUSIC_MODULE *module);
int            FMUSIC_GetBPM(FMUSIC_MODULE *module);
int            FMUSIC_GetSpeed(FMUSIC_MODULE *module);
const char    *FMUSIC_GetName(FMUSIC_MODULE *module);
int            FMUSIC_GetType(FMUSIC_MODULE *module);
int            FMUSIC_GetNumOrders(FMUSIC_MODULE *module);
int            FMUSIC_GetNumPatterns(FMUSIC_MODULE *module);
int            FMUSIC_GetNumSamples(FMUSIC_MODULE *module);
int            FMUSIC_GetNumInstruments(FMUSIC_MODULE *module);
int            FMUSIC_GetNumChannels(FMUSIC_MODULE *module);
FSOUND_SAMPLE *FMUSIC_GetSample(FMUSIC_MODULE *module, int index);

typedef void (F_CALLBACKAPI *FMUSIC_ZXXCALLBACK)
    (FMUSIC_MODULE *module, unsigned char param);
typedef void (F_CALLBACKAPI *FMUSIC_ORDERCALLBACK)
    (FMUSIC_MODULE *module, unsigned char param);
typedef void (F_CALLBACKAPI *FMUSIC_ROWCALLBACK)
    (FMUSIC_MODULE *module, unsigned char param);
typedef void (F_CALLBACKAPI *FMUSIC_INSTCALLBACK)
    (FMUSIC_MODULE *module, unsigned char param);

FMOD_BOOL      FMUSIC_SetZxxCallback(FMUSIC_MODULE *module,
                    FMUSIC_ZXXCALLBACK callback);
FMOD_BOOL      FMUSIC_SetOrderCallback(FMUSIC_MODULE *module,
                    FMUSIC_ORDERCALLBACK callback, void *userdata);
FMOD_BOOL      FMUSIC_SetRowCallback(FMUSIC_MODULE *module,
                    FMUSIC_ROWCALLBACK callback, void *userdata);
FMOD_BOOL      FMUSIC_SetInstCallback(FMUSIC_MODULE *module,
                    FMUSIC_INSTCALLBACK callback, void *userdata);

#ifdef __cplusplus
}
#endif

#endif /* _FMOD_H */
