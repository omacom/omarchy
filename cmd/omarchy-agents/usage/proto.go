package usage

import "strings"

// Minimal protobuf wire decoder used for Devin's GetUserStatus cache.

func decodeVarint(data []byte, pos int) (uint64, int, bool) {
	var result uint64
	var shift uint
	for pos < len(data) {
		b := data[pos]
		pos++
		result |= uint64(b&0x7f) << shift
		if b&0x80 == 0 {
			return result, pos, true
		}
		shift += 7
		if shift > 63 {
			return 0, pos, false
		}
	}
	return 0, pos, false
}

type protoVal struct {
	isBytes bool
	u64     uint64
	raw     []byte
}

func protoFields(data []byte) map[uint64]protoVal {
	found := map[uint64]protoVal{}
	pos := 0
	for pos < len(data) {
		tag, next, ok := decodeVarint(data, pos)
		if !ok {
			break
		}
		pos = next
		num := tag >> 3
		wire := tag & 0x07
		switch wire {
		case 0:
			v, next2, ok := decodeVarint(data, pos)
			if !ok {
				return found
			}
			pos = next2
			if _, exists := found[num]; !exists {
				found[num] = protoVal{u64: v}
			}
		case 1:
			if pos+8 > len(data) {
				return found
			}
			pos += 8
		case 2:
			length, next2, ok := decodeVarint(data, pos)
			if !ok || pos > len(data) || next2+int(length) > len(data) || int(length) < 0 {
				return found
			}
			raw := make([]byte, int(length))
			copy(raw, data[next2:next2+int(length)])
			pos = next2 + int(length)
			if _, exists := found[num]; !exists {
				found[num] = protoVal{isBytes: true, raw: raw}
			}
		case 5:
			if pos+4 > len(data) {
				return found
			}
			pos += 4
		default:
			return found
		}
	}
	return found
}

func protoMessage(fields map[uint64]protoVal, num uint64) map[uint64]protoVal {
	if v, ok := fields[num]; ok && v.isBytes {
		return protoFields(v.raw)
	}
	return map[uint64]protoVal{}
}

func protoVarint(fields map[uint64]protoVal, num uint64) (int64, bool) {
	v, ok := fields[num]
	if !ok || v.isBytes {
		return 0, false
	}
	return int64(v.u64), true
}

func protoText(fields map[uint64]protoVal, num uint64) string {
	v, ok := fields[num]
	if !ok || !v.isBytes {
		return ""
	}
	return strings.TrimSpace(string(v.raw))
}
