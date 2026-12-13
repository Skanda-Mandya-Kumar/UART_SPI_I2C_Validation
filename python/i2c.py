def address_byte(address,read=False):
    if not 0<=address<128:raise ValueError("7-bit address")
    return address*2+int(read)
def write(address,data,acknowledgments):
    events=[("START",None)]
    for byte,ack in zip([address_byte(address),*data],acknowledgments,strict=True):
        if not 0<=byte<256:raise ValueError("byte")
        events.append(("BYTE",byte));events.append(("ACK" if ack else "NACK",None))
        if not ack:break
    return events+[("STOP",None)]
def resolve(*drive_low):return int(not any(drive_low))
def rise_time(resistance,capacitance):return .8473*resistance*capacitance
