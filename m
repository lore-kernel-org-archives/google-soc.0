Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627404;
	b=2UZXWW9UvZjBA8Kryf89ddCp9vLKYaVgRPhM7EfgspJP7m2MJCPQs2HrVaMIILfixgUO
	 tPRoYpKE4OazUBpznYxzq6LzIuu2Tq690jFCx5yYO7B+2oFf9B3MJOG1m1/BiQGQtHS+k
	 Yqxp0oesygjynldGPpr1NAggG5V9a1cjLkF2E0g6I+iByhYcA8H0uQtb+WKsq5dcmC8/k
	 jrBepTxjEz8riAO11Ef2X5yR338uyRRdjDxinQvloMvBhzVMyCFnkJ1Y5sHC8D7kv3Jkk
	 PNNM75LJ0ND7n2A5z5rJnGy3Mn5DXnzOttrrwzCMeii/KKJjJeInSx4UWXpO/40rO1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=i1Xv7Hm65yTBts7WP97k7QD2HTdXC30dXtGWkUTKFkA=;
	b=4UfCJpIk+r+zXH8d+O3SYRw9yen3nUfetQHRyKGS83ZNbSQqyxE3U/qQi5r32qfLjeOe
	 4hsFDKZi/v244PuYYN/nJ6eCX4FtNTP/LekBMlBUYHUHAQnFfUwI27uYGStB+vWqaJRCn
	 42l4zKtd9aumbMkNQlNeG7gzC3LwPhvq98tK+FJgEqUP2J7VAJErrepl9HyNJNTcZlWFW
	 h/W+rb7yQsY73uOaLHOn/RgGmHQ+h4gl+hy4zO2QjvfGZwP8wiWaVjLb0YyKjFeB8s55E
	 KFu7KQo4LF4e+A7TWRuXFnR/iDsojZKxg68LTRPAAthe17L7Kc0F6DoFRqGQxfr+AQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FBHSToFl;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6FA606A335
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6FA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FBHSToFl
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55e785b41fso1093983966b.2
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627402; x=1799232202; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1Xv7Hm65yTBts7WP97k7QD2HTdXC30dXtGWkUTKFkA=;
        b=FBHSToFlPIvL237hTBTLuvs+I5UpJDtTlCkURteD/GgrzZcOLZp8SWyKpZZW5SHJ/W
         ecUebfWJPCCDD0ofrl5K/EXfUvxKw1LmpdRaUjRJxU+7ndvwcTprlUPo4BMXPXKDbREN
         I9pvE3lzsi0yo6v56oj/ne9rSauewRa39lLXT0jeIjfCOV6Hm/2yjYAdeL+gEd56m0Cd
         Waj2TqT/5ijPvMovqmGZ1+3tTuwRQVeio1EMhE7hS/7Xse5TQnSoe83u9ZSOk/glLh6E
         2eHiMQQiiYGW2JbB80pgDSyZOVXJ1OP/FrPXlHNxX+UFIegFuW6uHB7ZNwvuGKmJCxzB
         3NRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627402; x=1799232202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1Xv7Hm65yTBts7WP97k7QD2HTdXC30dXtGWkUTKFkA=;
        b=B7OXrIBt207tBqJDdGR4dBtDcKwzIKzp+kaT815TiQnlrwaSBiOkSKyPEzXDSThIOT
         I3JjIsyMSVmJjiJPpGWD46wfUcE9/N6Lse0BLuG3uwq7cfJcXzuhGgt2dO8FWoSwHXtY
         LxEa3UIVUauYD8oLqgRN9GxrCwhJvIobo4vn1BUOdl2LMv3zvl86/0QdvhXqteqxeK1j
         /uWpCkrcGDFx8QiqiHfxr41VGKs89jcoUrshJJBtalOcwxBscEvDmdnD0qYSD2Z9/YJi
         rf6LwOFlhmhfCoiyang7mxke6By7ubQQKANuHek6iZwZGybykFgbdVKGNwv0PhBmOXhc
         GP6A==
X-Forwarded-Encrypted: i=1; AL+hErGgxbC3TSsO4Mi1jXyP/jK2hoiWjRDfu99Xgitq8jVh7txYA8yX0V37KSjCHcHpF/+bLMBqZ8jrBhA7@lists.linux.dev
X-Gm-Message-State: AB4q+uH+3awZywlhqRHLGk8stAMZo+kRFooSppuaDr7l9lkBUdSXOoMk
	jmO4u5bd/NWLmbN9mrpBI8CAmr77XEGanTAwAv5nOM4EhWo5qbPMFLS5Mp+FuvqsvHI=
X-Gm-Gg: AZFdTZc1snw+8nQ89oizcz4R3cz9ynmoO2NUTk9Q2JoVdxgFNePWvTT4fmgv98bn7O9
	T1VndLniwDExyhTgMifDWC9PRyRi74Ro/6qg2TkLUk7saYafFQcE3WtIsfqr+uFa5ngE1mvUo6N
	b64k7cf88HSHpnKo3DmGGuuta88dQ2qKU2Zyur9VT13O+yg8GS6vWLtFB+LW/Pur+LsSUEcpcVA
	RSV00OXUhHaJvfYEGmuMRegFq1TU3nBxTLpHMOOQgFLaxmXzqMhT80i5TMZttTNKRMnpy0Ne2xD
	GlVd5CYzN9KGZ+Ofg8oYrGXZQ73o/3toOrbsvBKy4CTCeMCv3tHKz8a/WjajtVYx7NxZBi57Gu1
	ziBx30RnSKyHkiXz6quIBIcTtIplWyUw81paVxXQDCuJjYAFY/dg4J5auAeyrp6/p6yh0aVlv7F
	PTLDqmKeqwyuHc/Q4eidrY/CzjIiHo3ldnm9eefrtP1fjRniC+Cb0Qje7g2hrzc0FfS2kpFbOOt
	iCr5Bq8Q1M6HFncLBEcpDXHHxVGJJUMbx6cMflJNriyukurUaed/ipou1U07u6cFiZMf7/nZ3bE
	I/g8PlnLO2H2dLpeKBZihMFux3boNtjWQi5TWIcG4raN7BrmKeTIriJ34bFmzcNYOIpifjiGEIW
	O0uCC3T2OuvUMmNL1EHDV8WLMTVYVe8X1gg/9S1v8khRELNnclXgO1Fg5gzza
X-Received: by 2002:a17:907:3f10:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c59ea5d8943mr1802862066b.3.1798627401779;
        Wed, 30 Dec 2026 02:43:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:19 +0000
Subject: [PATCH v2 14/15] scsi: ufs: dwc-google: enable per-queue MCQ IRQs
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
Message-Id: <20261230-blazer-ufs-v2-14-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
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
and ufshcd_mcq_write_mcqiacr() (threshold 1), and register a CPU
hotplug online callback (cpuhp_setup_state_multi() with
CPUHP_AP_ONLINE_DYN) to steer each interrupt to the online CPUs blk-mq
maps to its queue and restore that affinity across system suspend and
CPU hotplug. If the device tree supplies fewer interrupts than there
are queues, or requesting them fails, keep using the main interrupt.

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
 drivers/ufs/host/ufs-dwc-google.c | 384 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 380 insertions(+), 4 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index 0bca8346eb40..bba31304ff62 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -9,17 +9,26 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/blk-mq.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/compiler.h>
+#include <linux/container_of.h>
+#include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
 #include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/gfp_types.h>
 #include <linux/gpio/consumer.h>
+#include <linux/init.h>
+#include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/kconfig.h>
+#include <linux/lockdep.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -30,8 +39,11 @@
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
@@ -59,15 +71,42 @@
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
+	cpumask_var_t affinity;
+	int irq;
+	unsigned int qid;
+};
+
 struct ufs_dwc_google_host {
+	struct ufs_hba *hba;
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct clk *aux;
 	struct notifier_block genpd_nb;
+	struct hlist_node cpuhp_node;
+	struct mutex cq_irq_lock;	/* serializes CQ IRQ enable/disable */
+	struct ufs_dwc_google_cq_irq *cq_irqs;
+	unsigned int nr_cq_irqs;
 	bool aux_enabled;
+	bool cq_irqs_probed;
+	bool cq_irqs_affinity_set;
+	bool cpuhp_registered;
+	bool mcq_active;		/* protected by cq_irq_lock */
+	bool cq_irqs_enabled;		/* protected by cq_irq_lock */
 	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
+static enum cpuhp_state ufs_dwc_google_cpuhp_state;
+
 static int ufs_dwc_google_genpd_notify(struct notifier_block *nb,
 				       unsigned long action, void *data)
 {
@@ -128,6 +167,45 @@ static void ufs_dwc_google_disable_aux_action(void *host)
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
@@ -167,10 +245,21 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	if (!host)
 		return -ENOMEM;
 
+	host->hba = hba;
+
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
@@ -241,7 +330,17 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 static void ufs_dwc_google_exit(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	unsigned int i;
+
+	if (host->cpuhp_registered) {
+		cpuhp_state_remove_instance_nocalls(ufs_dwc_google_cpuhp_state,
+						    &host->cpuhp_node);
+		host->cpuhp_registered = false;
+		for (i = 0; i < host->nr_cq_irqs; i++)
+			free_cpumask_var(host->cq_irqs[i].affinity);
+	}
 
+	ufs_dwc_google_enable_cq_irqs(host, false);
 	gpiod_set_value_cansleep(host->reset, 1);
 }
 
@@ -459,6 +558,8 @@ static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	if (ret)
 		return ret;
 
+	ufs_dwc_google_enable_cq_irqs(host, true);
+
 	/*
 	 * If an earlier resume rollback failed to re-enter Hibern8 after
 	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
@@ -470,6 +571,125 @@ static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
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
@@ -501,6 +721,120 @@ static int ufs_dwc_google_op_runtime_config(struct ufs_hba *hba)
 	return 0;
 }
 
+static int ufs_dwc_google_cpu_online(unsigned int cpu, struct hlist_node *node)
+{
+	struct ufs_dwc_google_host *host = container_of(node,
+							struct ufs_dwc_google_host,
+							cpuhp_node);
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		struct ufs_dwc_google_cq_irq *cq_irq = &host->cq_irqs[i];
+
+		if (!cpumask_test_cpu(cpu, cq_irq->affinity))
+			continue;
+
+		ret = irq_set_affinity(cq_irq->irq, cq_irq->affinity);
+		if (ret)
+			dev_warn(host->hba->dev,
+				 "failed to set CQ%u IRQ affinity (%d)\n",
+				 i, ret);
+	}
+
+	return 0;
+}
+
+/*
+ * Steer each per-queue interrupt to the online CPUs that blk-mq maps to its
+ * hardware queue, and restore that affinity when CPUs come back online after
+ * system suspend or CPU hotplug.
+ */
+static void ufs_dwc_google_init_cq_irq_affinity(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	struct blk_mq_tag_set *tag_set = &hba->host->tag_set;
+	const struct blk_mq_queue_map *map;
+	unsigned int i, type, cpu;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_SMP))
+		return;
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		if (!zalloc_cpumask_var(&host->cq_irqs[i].affinity, GFP_KERNEL))
+			goto err_free;
+
+		for (type = 0; type < tag_set->nr_maps; type++) {
+			map = &tag_set->map[type];
+			if (type == HCTX_TYPE_POLL || !map->nr_queues)
+				continue;
+
+			for_each_possible_cpu(cpu) {
+				if (map->mq_map[cpu] == i)
+					cpumask_set_cpu(cpu,
+							host->cq_irqs[i].affinity);
+			}
+		}
+	}
+
+	ret = cpuhp_state_add_instance(ufs_dwc_google_cpuhp_state,
+				       &host->cpuhp_node);
+	if (ret) {
+		dev_warn(hba->dev, "failed to register CPU hotplug state (%d)\n",
+			 ret);
+		goto err_free;
+	}
+
+	host->cpuhp_registered = true;
+
+	return;
+
+err_free:
+	while (i--)
+		free_cpumask_var(host->cq_irqs[i].affinity);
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
+	/* The blk-mq queue map is known once config_esi() first runs. */
+	if (!host->cq_irqs_affinity_set) {
+		ufs_dwc_google_init_cq_irq_affinity(hba);
+		host->cq_irqs_affinity_set = true;
+	}
+
+	return 0;
+}
+
 static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.name			= "ufs-dwc-google",
 	.init			= ufs_dwc_google_init,
@@ -515,6 +849,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
 	.op_runtime_config	= ufs_dwc_google_op_runtime_config,
+	.config_esi		= ufs_dwc_google_config_esi,
+	.mcq_set_irq_state	= ufs_dwc_google_mcq_set_irq_state,
 };
 
 static int ufs_dwc_google_probe(struct platform_device *pdev)
@@ -529,8 +865,10 @@ static void ufs_dwc_google_shutdown(struct platform_device *pdev)
 
 	host = ufshcd_get_variant(hba);
 
-	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled)
+	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled) {
+		ufs_dwc_google_enable_cq_irqs(host, false);
 		ufs_dwc_google_disable_aux(host);
+	}
 }
 
 static int ufs_dwc_google_pm_suspend(struct device *dev,
@@ -541,10 +879,13 @@ static int ufs_dwc_google_pm_suspend(struct device *dev,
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
@@ -570,7 +911,13 @@ static int ufs_dwc_google_pm_resume(struct device *dev,
 	 * the shared hba->irq while aux is gated. host->aux_enabled keeps
 	 * subsequent enable and disable calls idempotent.
 	 */
-	return resume_fn(dev);
+	ret = resume_fn(dev);
+	if (ret)
+		return ret;
+
+	ufs_dwc_google_enable_cq_irqs(host, true);
+
+	return 0;
 }
 
 static int ufs_dwc_google_system_suspend(struct device *dev)
@@ -624,7 +971,36 @@ static struct platform_driver ufs_dwc_google_driver = {
 		.of_match_table	= ufs_dwc_google_of_match,
 	},
 };
-module_platform_driver(ufs_dwc_google_driver);
+
+static int __init ufs_dwc_google_driver_init(void)
+{
+	int ret;
+
+	if (IS_ENABLED(CONFIG_SMP)) {
+		ret = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN,
+					      "ufs/dwc-google:online",
+					      ufs_dwc_google_cpu_online, NULL);
+		if (ret < 0)
+			return ret;
+
+		ufs_dwc_google_cpuhp_state = ret;
+	}
+
+	ret = platform_driver_register(&ufs_dwc_google_driver);
+	if (ret && IS_ENABLED(CONFIG_SMP))
+		cpuhp_remove_multi_state(ufs_dwc_google_cpuhp_state);
+
+	return ret;
+}
+module_init(ufs_dwc_google_driver_init);
+
+static void __exit ufs_dwc_google_driver_exit(void)
+{
+	platform_driver_unregister(&ufs_dwc_google_driver);
+	if (IS_ENABLED(CONFIG_SMP))
+		cpuhp_remove_multi_state(ufs_dwc_google_cpuhp_state);
+}
+module_exit(ufs_dwc_google_driver_exit);
 
 MODULE_AUTHOR("André Draszik <andre.draszik@linaro.org>");
 MODULE_DESCRIPTION("Google Tensor glue for the Synopsys DesignWare UFS host controller");

-- 
2.98.0.rc2.307.g244b56dba8-goog

