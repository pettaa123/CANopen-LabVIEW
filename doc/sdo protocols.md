#Protocol SDO download initiate
request client->server
byte0(ccs=1(7..5),x(4),n(3..2),e(1),s(0)),byte1..3(m),byte4..7(d)
response
byte0(scs=3(7..5),x(4..0)),byte1..3(m),byte4..7(reserved)
with
ccs: client command specifier
1: initiate download request
• scs: server command specifier
3: initiate download response
• n: Only valid if e = 1 and s = 1, otherwise 0. If valid it indicates the number of bytes in d that do not
contain data. Bytes [8-n, 7] do not contain data.
• e: transfer type
0: normal transfer
1: expedited transfer
• s: size indicator
0: data set size is not indicated
1: data set size is indicated
• m: multiplexer. It represents the index/sub-index of the data to be transfer by the SDO.
• d: data
e = 0, s = 0: d is reserved for further use.
e = 0, s = 1: d contains the number of bytes to be downloaded.
Byte 4 contains the LSB and byte 7 contains the MSB.
e = 1, s = 1: d contains the data of length 4-n to be downloaded,
the encoding depends on the type of the data referenced by index and subindex
e = 1, s = 0: d contains unspecified number of bytes to be downloaded
• x: not used, always 0
• reserved: reserved for further use, always 0

#Protocol SDO upload initiate
request client->server
byte0(ccs=2(7..5),x(4..0)),byte1..3(m),byte4..7(reserved)
response
byte0(scs=2(7..5),x(4),n(3..2),e(1),s(0)),byte1..3(m),byte4..7(d)
with
ccs: client command specifier
2: initiate upload request
• scs: server command specifier
2: initiate upload response
• n: Only valid if e = 1 and s = 1, otherwise 0. If valid it indicates the number of bytes in d that do not
contain data. Bytes [8-n, 7] do not contain segment data.
• e: transfer type
0: normal transfer
1: expedited transfer
• s: size indicator
0: data set size is not indicated
1: data set size is indicated
• m: multiplexer. It represents the index/sub-index of the data to be transfer by the SDO.
• d: data
e = 0, s = 0: d is reserved for further use.
e = 0, s = 1: d contains the number of bytes to be uploaded.
Byte 4 contains the lsb and byte 7 contains the msb.
e = 1, s = 1: d contains the data of length 4-n to be uploaded,
the encoding depends on the type of the data referenced by index and subindex
e = 1, s = 0: d contains unspecified number of bytes to be uploaded.
• X: not used, always 0
• reserved: reserved for further use , always 0

#Protocol SDO download segment
request client->server
byte0(ccs=0(7..5),t(4),n(3..1),c(0)),byte1..7(seg-data)
response
byte0(scs=1(7..5),t(4),x(3..0),e(1)),byte1..7(reserved)
with
ccs: client command specifier
0: download segment request
• scs: server command specifier
1: download segment response
• seg-data: at most 7 bytes of segment data to be downloaded. The encoding depends on the type
of the data referenced by index and sub-index
• n: indicates the number of bytes in seg-data that do not contain segment data. Bytes [8-n, 7] do
not contain segment data. If n = 0 bytes 1 to 7 shall contain segment data.
NOTE: If the size in the initiation is indicated this applies to the overall data transferred.
• c: indicates whether there are still more segments to be downloaded.
0 more segments to be downloaded
1: no more segments to be downloaded
• t: toggle bit. This bit shall alternate for each subsequent segment that is downloaded. The first
segment shall have the toggle-bit set to 0. The toggle bit shall be equal for the request and the
response message.
• X: not used, always 0
• reserved: reserved for further use, always 0

#Protocol SDO upload segment
request client->server
byte0(ccs=3(7..5),t(4),x(3..0)),byte1..7(reserved)
response
byte0(scs=0(7..5),t(4),n(3..1),c(0),byte1..7(seg-data)
wtih
ccs: client command specifier
3: upload segment request
• scs: server command specifier
0: upload segment response
• t: toggle bit. This bit shall alternate for each subsequent segment that is uploaded. The first
segment shall have the toggle-bit set to 0. The toggle bit shall be equal for the request and the
response message.
• c: indicates whether there are still more segments to be uploaded.
0: more segments to be uploaded
1: no more segments to be uploaded
• seg-data: at most 7 bytes of segment data to be uploaded. The encoding depends on the type of
the data referenced by index and sub-index
• n: indicates the number of bytes in seg-data that do not contain segment data. Bytes [8-n, 7] do
not contain segment data. If n = 0 bytes 1 to 7 shall contain segment data.
NOTE: If the size in the initiation is indicated this applies to the overall data transferred.
• X: not used, always 0
• reserved: reserved for further use, always 0

#Protocol SDO block upload initiate
request client->server
byte0(ccs=5(7..5),x(4..3),client crc(2),cs=0(1)),byte1-3(m),byte4(blksize),byte5(pst),byte6-7(reserved)
response
byte0(scs=6(7..5),x(4..3),server crc(2),size indicator(1),server subcommand=0(0),byte1..3(m),byte4-7(size)
request
byte0(ccs=5(7..5),x(4..2),cs=3(1..0)),byte1(reserved)
with
ccs: client command specifier
5: block upload
• scs: server command specifier
6: block upload
• cs: client subcommand
0: initiate upload request
3: start upload
• ss: server subcommand
0: initiate upload response
• m: multiplexer. It represents the index/sub-index of the data to be transfer by the SDO.
• cc: client CRC support
cc = 0: Client does not support generating CRC on data
cc = 1: Client supports generating CRC on data
• sc: server CRC support
sc = 0: Server does not support generating CRC on data
sc = 1: Server supports generating CRC on data
• pst: protocol switch threshold in bytes to change the SDO transfer protocol
pst = 0: Change of transfer protocol not allowed.
pst > 0: If the size of the data in bytes is less or equal pst the server may switch to the SDO
upload protocol by transmitting the server response of the protocol SDO upload as
described in sub-clause 7.2.4.3.5.
• s: size indicator
0: data set size is not indicated
1: data set size is indicated
size: upload size in bytes
s = 0: size is reserved for further use, always 0
s = 1: size contains the number of bytes to be downloaded
Byte 4 contains the lsb and byte 7 the msb
• blksize: Number of segments per block with 0 < blksize < 128.
• X: not used, always 0
• reserved: reserved for further use, always 0

#Protocol SDO block upload sub-block
indication server->client
byte0(c(7),seqno(6..0)),byte1-7(seg-data)
response
byte0(ccs=5(7..5),x(4..2),cs=2(1..0)),byte1(ackseq),byte2(blksize),byte3..7(reserved)
with
ccs: client command specifier
5: block upload
cs: client subcommand
2: block upload response
• c: indicates whether there are still more segments to be downloaded
0: more segments to be uploaded
1: no more segments to be uploaded, enter ‘End block upload’ phase
seqno: sequence number of segment 0 < seqno < 128.
• seg-data: at most 7 bytes of segment data to be uploaded.
• ackseq: sequence number of last segment that was received successfully during the last block
upload. If ackseq is set to 0 the client indicates the server that the segment with the sequence
number 1 was not received correctly and all segments shall be retransmitted by the server.
• blksize: Number of segments per block that shall be used by server for the following block upload
with 0 < blksize < 128.
• X: not used, always 0
• reserved: reserved for further use, always 0

#Protocol SDO block upload end
indication server->client
byte0(scs=6(7..5),n(4..2),ss=1(1..0),byte1-2(crc),byte3-7(reserved)
response
byte0(ccs=5(7..5),x(4..2),x(1),cs=1(0),byte1..7(reserved)
with
ccs: client command specifier
5: block upload
• scs: server command specifier
6: block upload
• cs: client subcommand
1: end block upload request
• ss: server subcommand
1: end block upload response
• n: indicates the number of bytes in the last segment of the last block that do not contain data.
Bytes [8-n, 7] do not contain segment data.
crc: 16 bit cyclic redundancy checksum (CRC) of the data set. The algorithm for generating the CRC
is described in clause 7.2.4.3.16. CRC is only valid if in SDO block upload initiate cc and sc are set to
1 otherwise crc shall be set to 0.
• X: not used, always 0
• reserved: reserved for further use, always 0

#Protocol SDO block upload initiate
request
byte0(ccs=5(7..5),x(4..3),cc client crc(2),cs(1..0)=0),byte1-3(m),byte4(blksize),byte5(pst),byte6-7(reserved)
response
byte0(scs=6(7..5),x(4..3),sc server crc(2),s size indicator(1),ss server subcommand(0),byte1..3(m),byte4-7(size)
request
byte0(ccs=5(7..5),x(4..2),cs=3),byte1(reserved)
with:
blksize: Number of segments per block with 0 < blksize < 128
s: size indicator
0: data set size is not indicated
1: data set size is indicated
pst: protocol switch threshold in bytes to change the SDO transfer protocol
pst = 0: Change of transfer protocol not allowed.
pst > 0: If the size of the data in bytes is less or equal pst the server may switch to the SDO
upload protocol by transmitting the server response of the protocol SDO upload as
described in sub-clause 7.2.4.3.5.

#Protocol SDO block download initiate
request
byte0(ccs=6(7..5),x(4..3),cc client crc(2),s(1),cs=0),byte1-3(m),byte4-7(size)
response
byte0(scs=5(7..5),x(4..3),sc server crc(2),s server subcommand(1..0),byte1..3(m),byte4(blksize),byte5-7(reserved)
with:
ccs: client command specifier
6: block download
• scs: server command specifier
5: block download
• s: size indicator
0: data set size is not indicated
1: data set size is indicated
• cs: client subcommand
0: initiate download request
• ss: server subcommand
0: initiate download response
• cc: client CRC support
cc = 0: Client does not support generating CRC on data
cc = 1: Client supports generating CRC on data
• sc: server CRC support
sc = 0: Server does not support generating CRC on data
sc = 1: Server supports generating CRC on data
• m: multiplexer. It represents the index/sub-index of the data to be transfer by the SDO.
• size: download size in bytes
s = 0: size is reserved for further use, always 0
s = 1: size contains the number of bytes to be downloaded
Byte 4 contains the LSB and byte 7 the MSB
• blksize: Number of segments per block that shall be used by the client for the following block
download with 0 < blksize < 128
• X: not used, always 0
• reserved: reserved for further use, always 0

#Protocol SDO block download end
indication server->client
byte0(scs=6(7..5),n(4..2),ss=1(1..0),byte1-2(crc),byte3-7(reserved)
response
byte0(ccs=5(7..5),x(4..2),x(1),cs=1(0),byte1..7(reserved)
with
ccs: client command specifier
5: block upload
• scs: server command specifier
6: block upload
• cs: client subcommand
1: end block upload request
• ss: server subcommand
1: end block upload response
• n: indicates the number of bytes in the last segment of the last block that do not contain data.
Bytes [8-n, 7] do not contain segment data.
crc: 16 bit cyclic redundancy checksum (CRC) of the data set. The algorithm for generating the CRC
is described in clause 7.2.4.3.16. CRC is only valid if in SDO block upload initiate cc and sc are set to
1 otherwise crc shall be set to 0.
• X: not used, always 0
• reserved: reserved for further use, always 0

#Protocol SDO abort transfer
request client->server
byte0(cs=4(7..5),x(4..0)),byte1-3(m),byte4-7(d)
with
cs: command specifier
4: abort transfer request
• X: not used, always 0
• m: multiplexer. It represents index and sub-index of the SDO.
• d: contains a 4 byte abort code about the reason for the abort.

#CRC calculation algorithm to verify SDO block transfer
To verify the correctness of an SDO block upload and SDO block download client and server
calculating a CRC that is exchanged and verified during SDO block download end and SDO block
upload end protocol. The CRC shall have the following parameters:
— CRC polynomial: x16 + x12 + x5 + 1
— CRC width: 16 bit
— initial value: 0000h
— CRC check (result for CRC of 123456789): 31C3h