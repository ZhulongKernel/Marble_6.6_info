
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
static int ir_spi_tx(struct rc_dev *dev,
		     unsigned int *buffer, unsigned int count)
{
	int i;
	int ret;
	unsigned int len = 0;
	struct ir_spi_data *idata = dev->priv;
	struct spi_transfer xfer;

	/* convert the pulse/space signal to raw binary signal */
	for (i = 0; i < count; i++) {
		unsigned int periods;
		int j;
		u16 val;

		periods = DIV_ROUND_CLOSEST(buffer[i] * idata->freq, 1000000);

		if (len + periods >= IR_SPI_MAX_BUFSIZE)
			return -EINVAL;

		/*
		 * the first value in buffer is a pulse, so that 0, 2, 4, ...
		 * contain a pulse duration. On the contrary, 1, 3, 5, ...
		 * contain a space duration.
		 */
		val = (i % 2) ? idata->space : idata->pulse;
		for (j = 0; j < periods; j++)
			idata->tx_buf[len++] = val;
	}

	memset(&xfer, 0, sizeof(xfer));

	xfer.speed_hz = idata->freq * 16;
	xfer.len = len * sizeof(*idata->tx_buf);
	xfer.tx_buf = idata->tx_buf;

	ret = regulator_enable(idata->regulator);
	if (ret)
		return ret;

	ret = spi_sync_transfer(idata->spi, &xfer, 1);
	if (ret)
		dev_err(&idata->spi->dev, "unable to deliver the signal\n");

	regulator_disable(idata->regulator);

	return ret ? ret : count;
}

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
