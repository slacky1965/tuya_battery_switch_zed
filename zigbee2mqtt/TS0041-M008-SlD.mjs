// Zigbee2MQTT external converter for TS0041-M008-SlD:
// Tuya TS0215A SOS button (_TZ3000_nxdziqzc, board RSH-SOS05-ZIGBEE-V1.0) with this custom firmware.
// Reuses the built-in TS0041-M001-SlD definition (1 button) with the M008 model ID.
// Not needed once TS0041-M008-SlD is added to zigbee-herdsman-converters.
import {definitions} from "zigbee-herdsman-converters/devices/slacky_diy";

const base = definitions.find((d) => d.model === "TS0041-M001-SlD");

export default {
    ...base,
    fingerprint: [{modelID: "TS0041-M008-SlD", manufacturerName: "Slacky-DIY"}],
    model: "TS0041-M008-SlD",
    description: "Tuya TS0215A SOS button with custom firmware (1 button)",
    whiteLabel: undefined,
};
