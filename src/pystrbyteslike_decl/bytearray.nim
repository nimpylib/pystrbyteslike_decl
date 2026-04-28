
import pkg/pystrbytes_decl/bytesimpl

# Begin impl
type
  PyByteArray* = ref object
    data: string
  BytesLike* = PyByteArray | PyBytes

using self: PyByteArray
using mself: PyByteArray

func newPyByteArray*: PyByteArray{.inline.} = PyByteArray()
func newPyByteArray*(s: sink string): PyByteArray{.inline.} = PyByteArray(data: s)
func newPyByteArray*(len: int): PyByteArray{.inline.} = PyByteArray(data: newString(len))

func bytes*(self: sink PyByteArray): PyBytes{.inline.} = bytes(self.data)

func asNim*(self: PyByteArray): var string =
  ## internal.
  ## returns a mutable var
  self.data
converter toPyBytes*(self): PyBytes = bytes self.data
# then all non-inplace method are dispatched to PyBytes

func getCharPtr*(self; i: Natural|Natural): ptr char =
  ## EXT.
  ## unstable. 
  ## used by Lib/array `frombytes` and `tobytes`.
  self.data[i].addr

func copy*(self): PyByteArray = newPyByteArray(self.data)
# End impl
