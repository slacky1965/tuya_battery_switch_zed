// Tuya TS0215A_sos (SOS button) with OTA enabled.
// Copy of the built-in definition (zigbee-herdsman-converters 26.141.0) with `ota: true`,
// limited to _TZ3000_nxdziqzc so other TS0215A variants are untouched.
// Only needed for the first update from the stock firmware to this firmware (see doc/TS0215A-M008.md).
import * as fz from "zigbee-herdsman-converters/converters/fromZigbee";
import * as exposes from "zigbee-herdsman-converters/lib/exposes";
import * as reporting from "zigbee-herdsman-converters/lib/reporting";
import * as tuya from "zigbee-herdsman-converters/lib/tuya";

const e = exposes.presets;

export default {
    fingerprint: tuya.fingerprint("TS0215A", ["_TZ3000_nxdziqzc"]),
    model: "TS0215A_sos",
    vendor: "Tuya",
    description: "SOS button (external converter: OTA enabled)",
    fromZigbee: [fz.command_emergency, fz.battery],
    toZigbee: [],
    exposes: [e.battery(), e.battery_voltage(), e.action(["emergency"])],
    configure: async (device, coordinatorEndpoint) => {
        const endpoint = device.getEndpoint(1);
        await reporting.bind(endpoint, coordinatorEndpoint, ["genPowerCfg", "genTime", "genBasic", "ssIasAce", "ssIasZone"]);
        await reporting.batteryPercentageRemaining(endpoint);
        await reporting.batteryVoltage(endpoint);
    },
    ota: true,
};
