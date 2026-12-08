"""Remove overlapping configfs handlers in recovery; preserve other USB modes."""
import re
triggers=('none','adb','sideload','fastboot')
def apply(generic, recovery):
    generic_crlf='\r\n' in generic
    recovery_crlf='\r\n' in recovery
    generic=generic.replace('\r\n','\n')
    recovery=recovery.replace('\r\n','\n')
    for mode in triggers:
        patt=r'(?m)^on property:sys\.usb\.config='+mode+r' && property:sys\.usb\.configfs=1\n(?:    [^\n]*\n)+\n' if mode=='none' else r'(?m)^on property:sys\.usb\.config='+mode+r' && property:sys\.usb\.ffs\.ready=1 && property:sys\.usb\.configfs=1\n(?:    [^\n]*\n)+\n?'
        generic,count=re.subn(patt,'# Configfs '+mode+' handled by init.recovery.usb.rc.\n\n',generic)
        assert count==1,(mode,count)
        assert re.search(r'(?m)^on property:sys\.usb\.ffs\.ready=1 && property:sys\.usb\.config='+mode+r' && property:sys\.usb\.configfs=1$',recovery) if mode!='none' else 'on property:sys.usb.config=none && property:sys.usb.configfs=1\n' in recovery
    needle='on property:sys.usb.config=none && property:sys.usb.configfs=1\n    write /config/usb_gadget/g1/UDC "none"\n    stop adbd\n'
    assert recovery.count(needle)==1
    recovery=recovery.replace(needle,needle+'    stop fastbootd\n')
    return generic.replace('\n','\r\n') if generic_crlf else generic,recovery.replace('\n','\r\n') if recovery_crlf else recovery
