"""Compile the actual update function with harmless stubs; never access hardware."""
from pathlib import Path
import subprocess,tempfile
root=Path(__file__).resolve().parent
src=(root/'goodix_berlin_driver/goodix_brl_fwupdate.c').read_text()
start=src.index('int goodix_fw_update_proc(');brace=src.index('{',start);level=0
for i in range(brace,len(src)):
 if src[i]=='{':level+=1
 elif src[i]=='}':
  level-=1
  if level==0:func=src[start:i+1];break
else:raise AssertionError('function is incomplete')
stub=r'''
#include <assert.h>
#define UPDATE_MODE_FORCE 1
#define COMPARE_EQUAL 0
#define UPSTA_PREPARING 1
#define UPSTA_UPDATING 2
#define ts_info(...) ((void)0)
#define ts_err(...) ((void)0)
struct config { int len; };
struct fw_update_ctrl { int fw_data, mode, status; struct config *ic_config; };
int comparison, flashes, prepares, finishes;
int goodix_parse_firmware(int *p) { (void)p; return 0; }
int goodix_fw_version_compare(struct fw_update_ctrl *p) { (void)p; return comparison; }
int goodix_update_prepare(struct fw_update_ctrl *p) { (void)p; prepares++; return 0; }
int goodix_flash_firmware(struct fw_update_ctrl *p) { (void)p; flashes++; return 0; }
int goodix_update_finish(struct fw_update_ctrl *p) { (void)p; finishes++; return 0; }
'''
test=r'''
int main(void) {
 struct config valid = { .len = 10 }; struct fw_update_ctrl c = { .ic_config = &valid };
 comparison=COMPARE_EQUAL; assert(goodix_fw_update_proc(&c)==0); assert(flashes==0 && prepares==0);
 comparison=1; assert(goodix_fw_update_proc(&c)==0); assert(flashes==1 && prepares==1);
 c.mode=UPDATE_MODE_FORCE; comparison=COMPARE_EQUAL; assert(goodix_fw_update_proc(&c)==0); assert(flashes==2);
 c.mode=0; c.ic_config=0; assert(goodix_fw_update_proc(&c)==0); assert(flashes==3);
 return 0;
}
'''
with tempfile.TemporaryDirectory() as tmp:
 c=Path(tmp)/'test.c';exe=Path(tmp)/'test';c.write_text(stub+'\n'+func+'\n'+test)
 subprocess.run(['cc','-std=c11','-Wall','-Wextra','-Werror',str(c),'-o',str(exe)],check=True)
 subprocess.run([str(exe)],check=True)
print('PASS equal valid firmware skips flash; mismatches, forced update and missing config preserve prior path')
