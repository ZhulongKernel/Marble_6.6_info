"""Summarize saved logs only. Do not emit NFC card identifiers or APDU bytes."""
from pathlib import Path
import collections
import hashlib
import json
import math
import re

O = Path(__file__).resolve().parent
R = O.parent.parent
sensor_path = R / 'device-test/attempt-6/sensors-after-rpc.txt'
text = sensor_path.read_text(encoding='utf-8')
recent = text.split('Recent Sensor events:', 1)[1].split('Active sensors:', 1)[0]
sensor_events = []
for match in re.finditer(r'^([^\n:]+): last (\d+) events\n((?:\s+\d+ \(ts=.*\n)+)', recent, re.M):
    name, declared, block = match.groups()
    values, times = [], []
    for row in block.splitlines():
        event = re.search(r'ts=([\d.]+), wall=[^)]+\)\s*(.*)', row)
        times.append(float(event[1]))
        values.append([float(v.strip()) for v in event[2].split(',') if v.strip()])
    width = min(map(len, values))
    entry = {
        'name': name, 'declared_count': int(declared), 'parsed_count': len(values),
        'first_timestamp_s': times[0], 'last_timestamp_s': times[-1],
        'timestamps_strictly_increasing': all(b > a for a, b in zip(times, times[1:])),
        'component_min': [min(row[i] for row in values) for i in range(width)],
        'component_max': [max(row[i] for row in values) for i in range(width)],
        'any_value_changes': len(set(map(tuple, values))) > 1,
    }
    if name == 'bmi26x Accelerometer Non-wakeup':
        norms = [math.sqrt(sum(v*v for v in row[:3])) for row in values]
        entry['three_axis_norm_min_max_m_s2'] = [min(norms), max(norms)]
    sensor_events.append(entry)
assert sensor_events and all(e['declared_count'] == e['parsed_count'] for e in sensor_events)

nfc_path = O / 'nfc-snoop-decoded.json'
nfc = json.loads(nfc_path.read_text(encoding='utf-8'))
frames = nfc['frames']
activation_types = collections.Counter()
data_headers = collections.Counter()
for frame in frames:
    packet = bytes.fromhex(frame['hex'])
    if frame['direction'] == 'RX' and frame['mt'] == 3 and frame['gid'] == 1 and frame['oid'] == 5:
        # NCI RF_INTF_ACTIVATED_NTF prefix: discovery id, interface, protocol, mode.
        activation_types[(packet[4], packet[5], packet[6])] += 1
    if frame['mt'] == 0:
        assert len(packet) == 3  # summary intentionally omits ALL data payload
        data_headers[(frame['direction'], packet[2])] += 1

inputs = [sensor_path, nfc_path, O/'new-ir-spi.c', O/'new-lirc_dev.c',
          O/'stock/lib64/hw/consumerir.qcom.so', O/'consumerir.qcom.lirc-candidate.so']
result = {
    'scope': 'Saved evidence only. No phone I/O, no card UID or APDU payload copied here.',
    'inputs': {str(p.relative_to(R)): {'bytes': p.stat().st_size,
        'sha256': hashlib.sha256(p.read_bytes()).hexdigest()} for p in inputs},
    'sensors': {
        'enumerated_hw_sensors': int(re.search(r'Total (\d+) h/w sensors', text)[1]),
        'saved_recent_event_groups': sensor_events,
        'limits': 'Events prove a delivery path for listed sensors; no controlled motion, light, near/far, accuracy, batching or suspend validation.'
    },
    'nfc': {
        'frame_count': len(frames), 'start': nfc['start'], 'end': nfc['end'],
        'activation_types': [{'interface': k[0], 'protocol': k[1], 'activation_mode': k[2], 'count': v}
            for k, v in sorted(activation_types.items())],
        'data_frame_header_counts': [{'direction': k[0], 'declared_payload_length': k[1], 'count': v}
            for k, v in sorted(data_headers.items())],
        'limits': 'Data payload is omitted by snoop summary. No inference of APDU status, tag content, cloning support or application success. Same-card 5.10/6.6 comparison absent.'
    },
    'ir': {
        'status': 'OFFLINE_ANDROID_LOADER_AND_MOCKED_DEVICE_BOUNDARY_PASS_NOT_HARDWARE_VALIDATED',
        'old_path': '/dev/ir_spi', 'new_path': '/dev/lirc0',
        'candidate': 'consumerir.qcom.lirc-candidate.so',
        'remaining': ['Integrate exact ueventd and file-context fragments into a NEW reviewable candidate.',
            'Validate actual module loading/CFI within owning service.',
            'Verify enforcing SELinux/DAC plus actual ioctl/write behavior.',
            'Measure IR waveform/carrier and test an actual receiver; duty cycle and regulator/SPI behavior are unverified.']
    }
}
(O/'hardware-evidence-summary.json').write_text(json.dumps(result, indent=2, ensure_ascii=False)+'\n', encoding='utf-8')
print(json.dumps({'sensor_event_groups': len(sensor_events), 'sensors_with_values': [e['name'] for e in sensor_events],
    'nfc_activation_count': sum(activation_types.values()), 'nfc_data_header_count': sum(data_headers.values())}, indent=2))
