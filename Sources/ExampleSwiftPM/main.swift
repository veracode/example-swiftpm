import Logging
import NIOCore

let logger = Logger(label: "example-swiftpm")
let buffer = ByteBufferAllocator().buffer(string: "hello")
logger.info("buffer has \(buffer.readableBytes) readable bytes")
