"""Compile the exact saved driver tx function with only regulator/SPI mocked."""
from pathlib import Path
import hashlib
import json
import subprocess

O=Path(__file__).resolve().parent
source=(O/'new-ir-spi.c').read_text()
start=source.index('static int ir_spi_tx(')
end=source.index('\nstatic int ir_spi_set_tx_carrier(',start)
function=source[start:end]
prefix=r'''
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <errno.h>
typedef uint16_t u16;
#define IR_SPI_MAX_BUFSIZE 32768
#define DIV_ROUND_CLOSEST(n,d) (((n)+((d)/2))/(d))
#define dev_err(...) ((void)0)
struct regulator {int unused;};
struct spi_device {int dev;};
struct spi_transfer {unsigned speed_hz,len;const void*tx_buf;};
struct rc_dev {void*priv;};
struct ir_spi_data {unsigned freq;int negated;u16 tx_buf[IR_SPI_MAX_BUFSIZE];u16 pulse,space;struct rc_dev*rc;struct spi_device*spi;struct regulator*regulator;};
static int enables,disables,transfers,enable_error,transfer_error;
static struct spi_transfer sent;
static int regulator_enable(struct regulator*r){(void)r;enables++;return enable_error;}
static int regulator_disable(struct regulator*r){(void)r;disables++;return 0;}
static int spi_sync_transfer(struct spi_device*s,struct spi_transfer*t,int n){(void)s;assert(n==1);transfers++;sent=*t;return transfer_error;}
'''
suffix=r'''
int main(void){
 struct ir_spi_data data={.freq=38000,.pulse=0xff,.space=0};
 struct rc_dev dev={.priv=&data};unsigned durations[]={9000,4500,560};
 assert(ir_spi_tx(&dev,durations,3)==3);
 assert(enables==1&&disables==1&&transfers==1);
 assert(sent.speed_hz==608000&&sent.len==1068&&sent.tx_buf==data.tx_buf);
 for(unsigned i=0;i<534;i++)assert(data.tx_buf[i]==((i<342||i>=513)?0xff:0));
 enable_error=-5;assert(ir_spi_tx(&dev,durations,3)==-5);
 assert(enables==2&&disables==1&&transfers==1);
 enable_error=0;transfer_error=-121;assert(ir_spi_tx(&dev,durations,3)==-121);
 assert(enables==3&&disables==2&&transfers==2);
 puts("EXACT_SAVED_IR_SPI_TX_CONVERTER_AND_ERROR_PATHS_PASS");return 0;
}
'''
path=O/'ir_saved_driver_harness.c'
path.write_text(prefix+function+suffix)
binary=O/'ir_saved_driver_harness'
subprocess.run(['clang-21','-O2','-Wall','-Wextra','-Werror','-Wno-sign-compare',str(path),'-o',str(binary)],check=True)
result=subprocess.run([str(binary)],text=True,stdout=subprocess.PIPE,check=True)
(O/'ir-saved-driver-test.json').write_text(json.dumps({
 'status':'PASS', 'scope':'Native host execution of exact saved driver tx source, regulator/SPI boundary mocked; no physical waveform measured.',
 'driver_function_sha256':hashlib.sha256(function.encode()).hexdigest(),
 'result':result.stdout.strip()},indent=2)+'\n')
print(result.stdout,end='')
