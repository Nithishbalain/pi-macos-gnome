#!/usr/bin/env python3
import ctypes, getpass, sys

secret = sys.stdin.read().rstrip("\r\n")
if not secret:
    raise SystemExit(1)

user = sys.argv[1] if len(sys.argv) > 1 else getpass.getuser()

libpam = ctypes.CDLL("libpam.so.0")
libc = ctypes.CDLL("libc.so.6")
libc.strdup.argtypes = [ctypes.c_char_p]
libc.strdup.restype = ctypes.c_void_p

class PamMessage(ctypes.Structure):
    _fields_ = [("msg_style", ctypes.c_int), ("msg", ctypes.c_char_p)]

class PamResponse(ctypes.Structure):
    _fields_ = [("resp", ctypes.c_void_p), ("resp_retcode", ctypes.c_int)]

CONV_FUNC = ctypes.CFUNCTYPE(
    ctypes.c_int,
    ctypes.c_int,
    ctypes.POINTER(ctypes.POINTER(PamMessage)),
    ctypes.POINTER(ctypes.POINTER(PamResponse)),
    ctypes.c_void_p,
)

class PamConv(ctypes.Structure):
    _fields_ = [("conv", CONV_FUNC), ("appdata_ptr", ctypes.c_void_p)]

def conv(n_msg, msg, resp, _appdata):
    arr_type = PamResponse * n_msg
    libc.calloc.argtypes = [ctypes.c_size_t, ctypes.c_size_t]
    libc.calloc.restype = ctypes.c_void_p
    buf = libc.calloc(n_msg, ctypes.sizeof(PamResponse))
    responses = ctypes.cast(buf, ctypes.POINTER(PamResponse))
    for i in range(n_msg):
        if msg[i].contents.msg_style in (1, 2):
            responses[i].resp = libc.strdup(secret.encode("utf-8"))
    resp[0] = responses
    return 0

handle = ctypes.c_void_p()
conv_obj = PamConv(CONV_FUNC(conv), None)
rc = libpam.pam_start(b"login", user.encode("utf-8"), ctypes.byref(conv_obj), ctypes.byref(handle))
if rc != 0:
    raise SystemExit(1)
auth = libpam.pam_authenticate(handle, 0)
libpam.pam_end(handle, auth)
raise SystemExit(0 if auth == 0 else 1)
