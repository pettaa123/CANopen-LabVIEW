#Protocol start remote node
byte 0 : cs = 1
byte 1 : Node-ID

The protocol as defined shall be used to implement the NMT service start remote node.
cs: NMT command specifier
1: start

#Protocol stop remote node
byte 0 : cs = 2
byte 1 : Node-ID
The protocol as defined shall be used to implement the NMT service stop remote node.
cs: NMT command specifier
2: stop

#Protocol enter pre-operational
byte 0 : cs = 128
byte 1 : Node-ID
The protocol as defined shall be used to implement the NMT service enter preoperational.
cs: NMT command specifier
128: enter pre-operational

#Protocol reset node
byte 0 : cs = 129
byte 1 : Node-ID
The protocol as defined shall be used to implement the NMT service reset node.
cs: NMT command specifier
129: reset node

#Protocol reset communication
byte 0 : cs = 130
byte 1 : Node-ID
The protocol as defined shall be used to implement the NMT service reset
communication.
cs: NMT command specifier
130: reset communication

#Error Control Protocols
##Protocol node guarding
The protocol as defined shall be used to detect remote errors in the network. Each NMT
slave serves one RTR for the node guarding protocol. This protocol implements the provider initiated
error control services.

request Remote Transmission Request with CAN-ID 1792+Node-ID
response 1 byte (bit 7:toggle-bit,bite 6-0 state byte)
request Remote Transmission Request with CAN-ID 1792+Node-ID
response 1 byte (bit 7:toggle-bit,bite 6-0 state byte)
time between request is "Node Guard Time"

s: the state of the NMT slave
4: Stopped
5: Operational
127: Pre-operational
t: toggle bit. The value of this bit shall alternate between two consecutive responses from the NMT
slave. The value of the toggle-bit of the first response after the guarding protocol becomes active
shall be 0. The toggle bit in the guarding protocol shall be reset to 0 when the NMT sub-state reset
communication is passed (no other change of NMT state resets the toggle bit). If a response is
received with the same value of the toggle-bit as in the preceding response then the new
response is handled as if it was not received.

The NMT master polls each NMT slave at regular time intervals. This time-interval is called the guard
time and may be different for each NMT slave. The response of the NMT slave contains the NMT state
of that NMT slave. The node lifetime is given by the guard time multiplied by the lifetime factor. The
node lifetime may be different for each NMT slave. If the NMT slave has not been polled during its
lifetime, a remote node error is indicated through the NMT service life guarding event.
A remote node error is indicated through the NMT service node guarding event if
• The RTR is not confirmed within the node life time
• The reported NMT slave state does not match the expected state
If it has been indicated that a remote error has occurred and the errors in the guarding protocol have
disappeared, it will be indicated that the remote error has been resolved through the NMT service
node guarding event and the NMT service life guarding event.
For the guard time, and the life time factor there are default values specified at the appropriate object
dictionary objects.

#Protocol heartbeat
The heartbeat protocol as defined defines an error control service without need for RTRs.
A heartbeat producer transmits a heartbeat message cyclically. One or more heartbeat consumer
receives the indication. The relationship between producer and consumer is configurable via the
object dictionary. The heartbeat consumer guards the reception of the heartbeat within the heartbeat
consumer time. If the heartbeat is not received within the heartbeat consumer time a heartbeat event
requests have CAN-ID = 1792 + Node-ID and are sent by the Heartbeat Producer to the consumer(s).
Every Heartbeater Producer Time interval.
byte 0(bit 7:r, bits 6..0 s)

• r: reserved (always 0)
• s: the state of the heartbeat producer
0: Boot-up
4: Stopped
5: Operational
127: Pre-operational

If the heartbeat producer time is configured on a CANopen device the heartbeat protocol begins
immediately. If a CANopen device starts with a value for the heartbeat producer time unequal to 0 the
heartbeat protocol starts on the transition from the NMT state Initialisation to the NMT state Preoperational. In this case the boot-up message is regarded as first heartbeat message. It is not allowed
to use both error control mechanisms guarding protocol and heartbeat protocol on one NMT slave at
the same time. If the heartbeat producer time is unequal 0 the heartbeat protocol is used.

#Protocol boot-up
The protocol as defined shall be used to signal that a NMT slave has entered the NMT
state Pre-operational after the NMT state Initialising. The protocol uses the same CAN-ID as the error
control protocols.
One data byte is transmitted with value 0 and CAN-ID 1792 + Node-ID by the Boot-UP producer for the Boot-Up Consumer

##Network initialization and system boot-up
# Simplified NMT startup
An example of a simplified NMT startup is shown. The definition of the process NMT
startup does not fall into the scope of this specification.
Power On->NMT server REST Communication with Node-ID set to 0->time not specified->NMT service START REMOTE NODE with Node-ID set to 0->Normal operation.