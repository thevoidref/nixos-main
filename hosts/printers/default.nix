{ lib, ... } :
{
    hardware.printers = {
        ensurePrinters = [{
            name = "ET2860";
            deviceUri = "ipp://192.168.1.15/ipp/print";
            model = "everywhere";
        }];
        ensureDefaultPrinter = "ET2860";
    };

    systemd.services.ensure-printers.wantedBy = lib.mkForce [ ];
}