Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273176;
	b=KDwcKm2S/qxic2P+EnS15V6wIY5LTMCWPTDoCrCZisoFTHbyJceSBtBMX5Of5i3CllWP
	 k3ofpKDSIawlsSGFi77w2BW2rvTUq4+m56vKsZ47Ua7dMxJRFx59EhLwYaofGMYYFz6kf
	 ZLIUqSMnp87njWAW1YTYpDCoBKvGx56Yg2+velL8L4bOgGGdo7EPoGvY9C8oSg2jGz4h3
	 39ReKly95aZOs0OCzb8RFdZCl3qfHoF6k3QLhwrETkAnUeHchI+ovX6p2DF6/eGKPu8ZW
	 WiY923irooAVEc703UHwot6OFUzOdaebz3M4/BAGQaUgVpZZddDyRYg9dR+Fo/5W9oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PpXpBr1o0mUI+Mk4SqXyjYmJV6hPomSaSuhtYAGc5go=;
	b=xIXShPNl+d8DSFNWyAAAcYZS4HT1CeT2WrC+dIFkcP9jd8UXDptFCFawI+rdlA2ZNDZg
	 w+VjoOqsTZoP17lrWi+UevKqc62mAgv45kcAax5DmYhHXpYe1hfLF2rN8D+cdc++24Tit
	 GavyodJjWnb8VgXWj7xSVctrX3ar/bd3I2eaYY9N91qbmcipANu1NFhJvdHzC3fHEYbaK
	 kFB+/ZNnwB/o7Q2q4cPrAOaJKFgp5woVNV60YQZYdrAB1Uut0bWMO7iQLrcD+kehasZAY
	 52JzbEW1WXdWjdFxO3VtgBNUPpEUFAwvk5z2+9NcrekppYctW3CQ+iTPhsCLD2sfWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R5EA78Fd;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A509606A320
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A509606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R5EA78Fd
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so4369835a12.1
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273174; x=1798877974; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpXpBr1o0mUI+Mk4SqXyjYmJV6hPomSaSuhtYAGc5go=;
        b=R5EA78FdC6mQ3qgk5q0wIjadmXN9udMQAHVle298a8PDHotRWE00x6BOjf82yBkCoT
         1c2EL22iQExiyamliFb0gvFfcQZb41UwhJi6vzTBb3REbRZUm8rg+2/vt7hEJ2Rv1+6V
         TvOA3ln3EybqSCp4oAxbbmgzURI6+srrPsyLpNw6YVj/xqGSs6MAt6bqKzVJmI1gO3VY
         QJ1RPTMb5ItmN8nE+rp5cYMeizYtjfxBHXaG28Mz3AcBZhhG2owNLrMA3sc+aOf8zyUv
         IzU1LNmKUgtBSlsms8EAwgV/qzOZY9K88BvnTJdMVAJD7smzbj97ZZYsiYWgvBqI1QWw
         DQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273174; x=1798877974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpXpBr1o0mUI+Mk4SqXyjYmJV6hPomSaSuhtYAGc5go=;
        b=RmIPCe/8OUsrrmsbdGK8Bh/xA6AXJKXpwtFYiXDKpQZrY/AiSbLXmNoe6iSdlUq8XQ
         4Esg8lAKD0gavuMOfYgv8dQqnXMYgHAC+JYNoFm2RSvCFQf55OohJj13li1Q01TjKT60
         A/84nsX7YmjNdspdljbfyC4KtlQP6hxDo22nT7A9Azwc0iF7F0fpuKYvSQmm+mQzXR9e
         DLDK5LztBzSffm6BeN9+39wJaOLiDppnqZ/wHVHrA0J9nKEhS6uiLZJ+ntAdwawHsR71
         SHoeLtpz99L61bQ/ao2yRjqOcsIb+M7ZlWbaG8WrKn1tXbbbDdehbFw07obPpcg7thCQ
         Uj5g==
X-Forwarded-Encrypted: i=1; AL+hErE6pz3E7fHqr6iTqIWQBaV/B0CUlV1owhGg7HJTBa97/gy/sVTdSvt896qt2CxV92Ds/pKlpaQGdvXx@lists.linux.dev
X-Gm-Message-State: AB4q+uEzN8DN2rh4tHw7jLwHiTx5/MYwaFC2CVFEFLOTO1EMOKPEEDlJ
	jtib+1QBpmwA8TUeKmreNvtSc/Yj7DqeRG9uYpGJ0UN2w/fu38uOtUYSzLqsoqiuOAI=
X-Gm-Gg: AZFdTZf15fO8rzWrMeNDU+s9VgVYjvG3v2zzVRLcxlkqrvYmzjKoAlIEXe5h0sk8QHU
	zCoB8xPYZQHfT85bxbxyCedkC8HNox8ixIsJd2RtwKxmSDuO3mKFv7Thkruvea2TV+9Z3IAxajV
	VpW2+t5HdobQFKWuiYhxz3HiUUYyQaVI6cpua7IqB2npcGlmjfkySk1HYnO1uOFMze5ypvVaHk3
	to2SehevccM8Ft0B7v5dWazRBw4wzsoWUhjqwy+7obKanm1nPdKGGVpetFSpiVAChdCaqHbzX/B
	4Ysxz95c1xQTL2MbkBdyuLSQDUgEFfne5g2EpzskZe//CeuUYVuMZBqHFqttMCxfWodORDduDaV
	MMXpgkcuWpir2O+J69VN1BGi0Rkb7v+4tVWglauJyoxwb0vsP7CDEhAR6rs6et2rUZs73Uc9CG+
	CJ44k1JlAOVb4XYijQTkOAg4PYaZw98oWI9epDtKx2DEux0o7vCY7ummiprO1g+Ot0cU6iYk4A7
	bqEwT7T71YBiHms8XmQzhzx2gV0vhgtIMgZ/18PFggjUUO52VtYqdxszTaDVFXrhPgjRrq0bbj5
	t5KKcMuDXlqnM2ohdR8cu4tGS3tMvNQDekC2JBGIEf53BD+PrKuYcxY6VoZ+RMWmgqmEqpuHBeD
	va1rttlqeKRsDPDHpIpA4T/qSUb3PoyjYZc/bo94ySgcpGcaTOQTAHt2zSwfd
X-Received: by 2002:a05:6402:2410:b0:6d1:c8a5:cad1 with SMTP id 4fb4d7f45d1cf-6d2ffda14e8mr7304149a12.26.1798273173973;
        Sat, 26 Dec 2026 00:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:12 +0000
Subject: [PATCH 14/15] scsi: ufs: dwc-google: enable per-queue MCQ IRQs
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-14-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Enable per-queue MCQ completion interrupts on Tensor G5 so completions
are handled per hardware queue on the submitting CPUs instead of
scanning every non-poll queue on the single main UFSHCI interrupt line.

This Synopsys DesignWare UFSHC revision does not support MSI-based ESI.
Instead, Tensor G5 routes 16 dedicated level-high interrupts from MCQ
interrupt aggregation groups 0 through 15 to the GIC. The number of
hardware queues is only known once MCQ is set up, and the blk-mq queue
map only once the SCSI host has been added, which happens before the
core calls vops->config_esi.

Implement vops->config_esi to request one named "mcq-iag<N>" interrupt
per non-poll hardware queue on first entry (after hba->uhq and MCQ DMA
rings are allocated, so devres frees them in reverse order) and set
UFSHCD_QUIRK_MCQ_BROKEN_INTR so the core keeps CQES and IAGES masked on
the main interrupt.

Bind each completion queue to its aggregation group through REG_CQCFG
and ufshcd_mcq_write_mcqiacr() (threshold 1), and on first use steer
each interrupt to the online CPUs blk-mq maps to its queue. If the
device tree supplies fewer interrupts than there are queues, or
requesting them fails, keep using the main interrupt.

Implement vops->mcq_set_irq_state so the core enables the per-queue
interrupts only after ufshcd_mcq_make_queues_operational() and disables
and synchronizes them in ufshcd_hba_stop() and probe teardown. Track
operational state under cq_irq_lock so PM suspend, resume, and shutdown
never re-enable per-queue interrupts while the controller is stopped.

In the per-queue handler, when CQIS is zero and INT_AGGR_STATUS_BIT is
set, reset MCQIACR and poll the completion queue so a level-high
aggregation line cannot stay asserted and no completion arriving between
CQIS read and MCQIACR reset is lost.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 306 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 301 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index f43fb779b6c0..f706427fa373 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -9,17 +9,23 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/blk-mq.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/compiler.h>
+#include <linux/cpumask.h>
 #include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/gfp_types.h>
 #include <linux/gpio/consumer.h>
+#include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/kconfig.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/notifier.h>
@@ -29,8 +35,11 @@
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
+#include <linux/sprintf.h>
 #include <linux/types.h>
 
+#include <scsi/scsi_host.h>
+
 #include <ufs/ufshcd.h>
 #include <ufs/ufshci.h>
 #include <ufs/unipro.h>
@@ -58,12 +67,33 @@
 #define MCQ_CQD_STRIDE			0x8
 #define MCQ_CQIS_STRIDE			0xc
 
+#define UFS_DWC_GOOGLE_MCQIACR_CONFIG	(INT_AGGR_ENABLE | \
+					 INT_AGGR_PARAM_WRITE | \
+					 INT_AGGR_COUNTER_AND_TIMER_RESET | \
+					 INT_AGGR_COUNTER_THLD_VAL(1))
+#define UFS_DWC_GOOGLE_MCQIACR_RESET	(INT_AGGR_ENABLE | \
+					 INT_AGGR_COUNTER_AND_TIMER_RESET)
+
+struct ufs_dwc_google_cq_irq {
+	struct ufs_hba *hba;
+	const char *name;
+	int irq;
+	unsigned int qid;
+};
+
 struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct clk *aux;
 	struct notifier_block genpd_nb;
+	struct mutex cq_irq_lock;	/* serializes CQ IRQ enable/disable */
+	struct ufs_dwc_google_cq_irq *cq_irqs;
+	unsigned int nr_cq_irqs;
 	bool aux_enabled;
+	bool cq_irqs_probed;
+	bool cq_irqs_affinity_set;
+	bool mcq_active;		/* protected by cq_irq_lock */
+	bool cq_irqs_enabled;		/* protected by cq_irq_lock */
 	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
@@ -127,6 +157,45 @@ static void ufs_dwc_google_disable_aux_action(void *host)
 	ufs_dwc_google_disable_aux(host);
 }
 
+static void ufs_dwc_google_set_cq_irqs(struct ufs_dwc_google_host *host,
+				       bool enable)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&host->cq_irq_lock);
+
+	if (!host->nr_cq_irqs || host->cq_irqs_enabled == enable)
+		return;
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		if (enable)
+			enable_irq(host->cq_irqs[i].irq);
+		else
+			disable_irq(host->cq_irqs[i].irq);
+	}
+
+	host->cq_irqs_enabled = enable;
+}
+
+static void ufs_dwc_google_enable_cq_irqs(struct ufs_dwc_google_host *host,
+					  bool enable)
+{
+	guard(mutex)(&host->cq_irq_lock);
+	if (enable && !host->mcq_active)
+		return;
+
+	ufs_dwc_google_set_cq_irqs(host, enable);
+}
+
+static void ufs_dwc_google_mcq_set_irq_state(struct ufs_hba *hba, bool enable)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	guard(mutex)(&host->cq_irq_lock);
+	host->mcq_active = enable;
+	ufs_dwc_google_set_cq_irqs(host, enable);
+}
+
 static int ufs_dwc_google_init_mphy(struct device *dev)
 {
 	static const char * const supplies[] = { "vdd-mphy", "vddh-mphy" };
@@ -166,10 +235,19 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	if (!host)
 		return -ENOMEM;
 
+	ret = devm_mutex_init(dev, &host->cq_irq_lock);
+	if (ret)
+		return ret;
+
 	host->top_mmio = devm_platform_ioremap_resource_byname(pdev, "top");
 	if (IS_ERR(host->top_mmio))
 		return PTR_ERR(host->top_mmio);
 
+	/* The per-queue interrupts are requested once MCQ is set up. */
+	ret = platform_irq_count(pdev);
+	if (ret == -EPROBE_DEFER)
+		return ret;
+
 	host->reset = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
 	if (IS_ERR(host->reset))
 		return dev_err_probe(dev, PTR_ERR(host->reset),
@@ -241,6 +319,7 @@ static void ufs_dwc_google_exit(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
 
+	ufs_dwc_google_enable_cq_irqs(host, false);
 	gpiod_set_value_cansleep(host->reset, 1);
 }
 
@@ -443,6 +522,8 @@ static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	if (ret)
 		return ret;
 
+	ufs_dwc_google_enable_cq_irqs(host, true);
+
 	/*
 	 * If an earlier resume rollback failed to re-enter Hibern8 after
 	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
@@ -454,6 +535,125 @@ static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	return 0;
 }
 
+static irqreturn_t ufs_dwc_google_mcq_intr(int irq, void *data)
+{
+	struct ufs_dwc_google_cq_irq *cq_irq = data;
+	struct ufs_hba *hba = cq_irq->hba;
+	unsigned int qid = cq_irq->qid;
+	u32 events;
+
+	events = ufshcd_mcq_read_cqis(hba, qid);
+	if (!events) {
+		if (ufshcd_mcq_read_mcqiacr(hba, qid) & INT_AGGR_STATUS_BIT) {
+			ufshcd_mcq_write_mcqiacr(hba,
+						 UFS_DWC_GOOGLE_MCQIACR_RESET,
+						 qid);
+			ufshcd_mcq_poll_cqe_lock(hba, &hba->uhq[qid]);
+			return IRQ_HANDLED;
+		}
+		return IRQ_NONE;
+	}
+
+	ufshcd_mcq_write_cqis(hba, events, qid);
+	ufshcd_mcq_write_mcqiacr(hba, UFS_DWC_GOOGLE_MCQIACR_RESET, qid);
+
+	if (events & UFSHCD_MCQ_CQIS_TAIL_ENT_PUSH_STS)
+		ufshcd_mcq_poll_cqe_lock(hba, &hba->uhq[qid]);
+
+	return IRQ_HANDLED;
+}
+
+/*
+ * Request one interrupt per non-poll MCQ completion queue using the
+ * "mcq-iag<N>" interrupt names wired to MCQ interrupt aggregation groups
+ * 0..N-1. Keep them disabled until the core calls .mcq_set_irq_state() after
+ * making the queues operational. Without enough interrupts, fall back to the
+ * main interrupt.
+ */
+static void ufs_dwc_google_request_cq_irqs(struct ufs_hba *hba)
+{
+	struct platform_device *pdev = to_platform_device(hba->dev);
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	struct ufs_dwc_google_cq_irq *cq_irqs;
+	struct device *dev = hba->dev;
+	unsigned int nr_irqs, i;
+	int nr_avail, ret;
+	char *name;
+
+	nr_irqs = hba->nr_hw_queues - hba->nr_queues[HCTX_TYPE_POLL];
+	if (!nr_irqs)
+		return;
+
+	nr_avail = platform_irq_count(pdev) - 1;
+	if (nr_avail <= 0)
+		return;
+
+	if (nr_irqs > FIELD_MAX(CQCFG_IAG_MASK) + 1) {
+		dev_warn(dev, "%u queues exceed %lu MCQ IAGs, using single interrupt\n",
+			 nr_irqs, FIELD_MAX(CQCFG_IAG_MASK) + 1);
+		return;
+	}
+
+	if (nr_avail < nr_irqs) {
+		dev_warn(dev, "%u queues but %d MCQ interrupts, using single interrupt\n",
+			 nr_irqs, nr_avail);
+		return;
+	}
+
+	cq_irqs = devm_kzalloc_objs(dev, *cq_irqs, nr_irqs);
+	if (!cq_irqs)
+		return;
+
+	for (i = 0; i < nr_irqs; i++) {
+		char irq_name[20];
+
+		snprintf(irq_name, sizeof(irq_name), "mcq-iag%u", i);
+		cq_irqs[i].hba = hba;
+		cq_irqs[i].qid = i;
+		cq_irqs[i].irq = platform_get_irq_byname(pdev, irq_name);
+		if (cq_irqs[i].irq < 0) {
+			ret = cq_irqs[i].irq;
+			goto err;
+		}
+
+		name = devm_kasprintf(dev, GFP_KERNEL, "%s-cq%u",
+				      dev_name(dev), i);
+		if (!name) {
+			ret = -ENOMEM;
+			goto err;
+		}
+		cq_irqs[i].name = name;
+
+		ret = devm_request_irq(dev, cq_irqs[i].irq,
+				       ufs_dwc_google_mcq_intr, IRQF_NO_AUTOEN,
+				       name, &cq_irqs[i]);
+		if (ret) {
+			devm_kfree(dev, name);
+			goto err;
+		}
+	}
+
+	host->cq_irqs = cq_irqs;
+	host->nr_cq_irqs = nr_irqs;
+
+	/*
+	 * Completions are signalled on the per-queue interrupts only, so keep
+	 * CQES and IAGES masked on the main interrupt.
+	 */
+	hba->quirks |= UFSHCD_QUIRK_MCQ_BROKEN_INTR;
+
+	return;
+
+err:
+	while (i--) {
+		devm_free_irq(dev, cq_irqs[i].irq, &cq_irqs[i]);
+		devm_kfree(dev, cq_irqs[i].name);
+	}
+	devm_kfree(dev, cq_irqs);
+	dev_warn(dev, "failed to request MCQ interrupts (%d), using single interrupt\n",
+		 ret);
+}
+
 static int ufs_dwc_google_mcq_config_resource(struct ufs_hba *hba)
 {
 	hba->mcq_base = hba->mmio_base + ufshcd_mcq_queue_cfg_addr(hba);
@@ -485,6 +685,90 @@ static int ufs_dwc_google_op_runtime_config(struct ufs_hba *hba)
 	return 0;
 }
 
+/*
+ * Steer each per-queue interrupt to the CPUs that blk-mq maps to its hardware
+ * queue, so that completions are handled on the submitting CPUs.
+ */
+static void ufs_dwc_google_set_cq_irq_affinity(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	struct blk_mq_tag_set *tag_set = &hba->host->tag_set;
+	const struct blk_mq_queue_map *map;
+	unsigned int i, type, cpu;
+	cpumask_var_t mask;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_SMP))
+		return;
+
+	if (!zalloc_cpumask_var(&mask, GFP_KERNEL))
+		return;
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		cpumask_clear(mask);
+		for (type = 0; type < tag_set->nr_maps; type++) {
+			map = &tag_set->map[type];
+			if (type == HCTX_TYPE_POLL || !map->nr_queues)
+				continue;
+
+			for_each_possible_cpu(cpu)
+				if (map->mq_map[cpu] == i)
+					cpumask_set_cpu(cpu, mask);
+		}
+
+		cpumask_and(mask, mask, cpu_online_mask);
+		if (cpumask_empty(mask))
+			continue;
+
+		ret = irq_set_affinity(host->cq_irqs[i].irq, mask);
+		if (ret)
+			dev_warn(hba->dev, "failed to set CQ%u IRQ affinity (%d)\n",
+				 i, ret);
+	}
+
+	free_cpumask_var(mask);
+}
+
+static int ufs_dwc_google_config_esi(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	unsigned int i;
+
+	/*
+	 * Request the per-queue IRQs here rather than in mcq_config_resource()
+	 * so devres frees them before hba->uhq and MCQ DMA memory, and so an
+	 * SDB fallback never leaves unused IRQs registered.
+	 */
+	if (!host->cq_irqs_probed) {
+		ufs_dwc_google_request_cq_irqs(hba);
+		host->cq_irqs_probed = true;
+	}
+
+	if (!host->nr_cq_irqs)
+		return -EOPNOTSUPP;
+
+	ufs_dwc_google_mcq_set_irq_state(hba, false);
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		u32 events = ufshcd_mcq_read_cqis(hba, i);
+
+		if (events)
+			ufshcd_mcq_write_cqis(hba, events, i);
+
+		ufsmcq_writel(hba, CQCFG_IAGVLD | FIELD_PREP(CQCFG_IAG_MASK, i),
+			      ufshcd_mcq_cfg_offset(REG_CQCFG, i));
+		ufshcd_mcq_write_mcqiacr(hba, UFS_DWC_GOOGLE_MCQIACR_CONFIG, i);
+	}
+
+	/* The blk-mq queue map is known now. This also runs after host reset. */
+	if (!host->cq_irqs_affinity_set) {
+		ufs_dwc_google_set_cq_irq_affinity(hba);
+		host->cq_irqs_affinity_set = true;
+	}
+
+	return 0;
+}
+
 static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.name			= "ufs-dwc-google",
 	.init			= ufs_dwc_google_init,
@@ -499,6 +783,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
 	.op_runtime_config	= ufs_dwc_google_op_runtime_config,
+	.config_esi		= ufs_dwc_google_config_esi,
+	.mcq_set_irq_state	= ufs_dwc_google_mcq_set_irq_state,
 };
 
 static int ufs_dwc_google_probe(struct platform_device *pdev)
@@ -513,8 +799,10 @@ static void ufs_dwc_google_shutdown(struct platform_device *pdev)
 
 	host = ufshcd_get_variant(hba);
 
-	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled)
+	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled) {
+		ufs_dwc_google_enable_cq_irqs(host, false);
 		ufs_dwc_google_disable_aux(host);
+	}
 }
 
 static int ufs_dwc_google_pm_suspend(struct device *dev,
@@ -525,10 +813,13 @@ static int ufs_dwc_google_pm_suspend(struct device *dev,
 	int ret;
 
 	host = ufshcd_get_variant(hba);
+	ufs_dwc_google_enable_cq_irqs(host, false);
 
 	ret = suspend_fn(dev);
-	if (ret)
+	if (ret) {
+		ufs_dwc_google_enable_cq_irqs(host, true);
 		return ret;
+	}
 
 	if (!ufshcd_is_link_active(hba))
 		ufs_dwc_google_disable_aux(host);
@@ -550,10 +841,15 @@ static int ufs_dwc_google_pm_resume(struct device *dev,
 		return ret;
 
 	ret = resume_fn(dev);
-	if (ret && !ufshcd_is_link_active(hba))
-		ufs_dwc_google_disable_aux(host);
+	if (ret) {
+		if (!ufshcd_is_link_active(hba))
+			ufs_dwc_google_disable_aux(host);
+		return ret;
+	}
+
+	ufs_dwc_google_enable_cq_irqs(host, true);
 
-	return ret;
+	return 0;
 }
 
 static int ufs_dwc_google_system_suspend(struct device *dev)

-- 
2.98.0.rc2.307.g244b56dba8-goog

