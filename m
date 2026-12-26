Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273168;
	b=fZFn6ovlgb16jSv821IkYz2gbGOuDG48LI0g6O4B9tIUa5fvXAR9bdpF21bbs8dGIxoi
	 u9UT2+FptUGERpA5r4LCyjZtgwFpmElQJGnrS0r0Vn7Ek2b8wD5ApAgXB3rytPkWnRMZv
	 uNL1C1xEQ6oBlfFxCdH2OOAm7Y3sFLcwsz4bys0nIuBQsCdNxj+irM1AkJGj96L8iiEAd
	 dItIiLeyab8YA5Ocw6If+T2caAY/BLjseaCZVl0UA6G2nCypP/APOMAB+UteluNrfor/6
	 3ZEC/ba9kfEhmhtjqLSV+F+kHifeofqpGkMARV/hWAsIGOcnwEsfCx0H5bfVaxwbF2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yJvv6nWr8ljWNymLrmFjcp2+4TRm1yCKynez6xKcvbw=;
	b=2LpHha8aVF0rjKg30AlWDW88/+QahOs67f53nKqS+j5CidbMDULU6iAXznh0zWh7ciuf
	 AP8fyTzpCGlkJeAQVKLtj9guO/gr78NTzgl8Faps9HurQsHIjnBQ9Sqdl2hxlu923745E
	 4Xd3ZFEBFZIE7eCh3vwmFUMMIrIYoPB3dUVBonOvg1rexhI9Fgd5q36oW5LWxnavzrjr/
	 CL3IxRzuERvJQ/LYZvbe9xG2cSas9IxzyG4/m6n01/Ur6wsw9CqmwGmos/iMivx88TNP9
	 X0Ntv7vwuzOD9mBmQ1ZXLVj99h2CoPViL9HOnhBkWKA5N51hHiRooBDJ4d13nzqHW9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tywnQPN4;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309CA606A323
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309CA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tywnQPN4
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so5510767a12.2
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273166; x=1798877966; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJvv6nWr8ljWNymLrmFjcp2+4TRm1yCKynez6xKcvbw=;
        b=tywnQPN4gPtBsqia3q8ooVQux3ZcXCoGqD29jTrYLQRBQNduv/F4heWi7s5r81eqL+
         D8VxkMEIFBRmp1Lnm/iRQiwwX3YNRcn8OfgO4UNSBlwxtcI9/eSNIP9SV5FTouMjUaOh
         wV4jJFiV0VjNwWeUhA2zTR+YJBvHOSAP6UkDEqAYr8O8QVggUZNvV8i248SRxQyhf301
         ZCLLP3/rQ0oXtIlwiCepEpze/2pgF1tFTXa5wmXL8R2rYcNKN/NmlK9FRYWOBr+UHHm3
         5TjevLoJ+DtCZ2PUlpIpPG1hvxVIuDIx70QF/uQMPEtNJ+smyjS5EaPRR4DrD9kWmzRn
         WEkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273166; x=1798877966;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yJvv6nWr8ljWNymLrmFjcp2+4TRm1yCKynez6xKcvbw=;
        b=ufD6zOeM6koAgA3f9UotjFdlrsYDwVvADnlZXxcv0PEbkIdD7/AIhNhCHdEjFwOA99
         tZ48SgNVfHzitLslqlnh95YpdmlQcWcwU7+M2oICP1Lk/anhTJ5H71dY8iEMxS+MFrP9
         oG2LMLWxA3ZfYNva+vyIQ4Ps6vzoqjF+XFvZ2guA254LSGkF08Ir/pr4Na+tx0mX11Hl
         uhZy5BwsZ8SQAPkbM9Jovcy1GexbzmJU7tuJ6Luw0zM2K7axt44iHeyB0RoFPxvHOvP0
         MwWXh8VMEpi40P37xwf+9W/j6xfSbzMvcqmmnuuI9WNhwMSDq0LDSKXlvqzR2O4poI/c
         /FXw==
X-Forwarded-Encrypted: i=1; AL+hErHl0jXQn59rReIOoyqgxxXDeNloQXWMLnG+Sxa2AOrDw4+WkJuGRrDeFK6F04yey94nKX4EV8GNI8cK@lists.linux.dev
X-Gm-Message-State: AB4q+uE3MTgkV1hR8sxeSri9R4TBU3HcxHnWnWkBIqTqOZXK+L6ICkt6
	r1fMSI4s3Bc1PmxSIEfXYeEOBSezxn0MLpsSMpEXNBeBp4SWuajFWyDhABu6XEWooy0=
X-Gm-Gg: AZFdTZfQtPgRf7XuiwOlV0JaHIJEsHLiIiSycyC0Dk1mkW0zRawEY1D+FgZTkylJMwW
	v47zDhvKxSsl++qmzOPeTQn450szCNiYq0rQWMty49vhCmi6/USJyQGrfNSQ1VlOcUYe8Q8s0f1
	mV3QFrTGk8KqEaSeOf87X3loVGSd5wN8b/Az9krqPgCxI2w0tji4byoZqRO/vOKw6p/vLBhr4Tg
	UMLolMwPvKtzuqglXIsAOFxkIUmalW3GyCIf4sEHEJQF5pIsUeJ9gYugsKaLQVSMB/FhIWTJmdR
	wtunp3QXugSCIfpCY2N/TTU2fp58LrXhOHPjem8mQxPovdS/CeryIuL7G+K98HkaVZnRuGkLOAY
	vOH97excrartHayBDZ/UUeHQlyfdYFhN7IhgGQ34McKw++MKp5+vYVudUhmKg2fjjA/f0VovwXO
	hKvXmm3tam5QBJ2k2MGLy2exTpKF5YlCl2a5CyWfS/W+T1DP9CGZdSyBKtv5praPYgko1TTYAQh
	Q1jCbhwX1Ut/oOsbMR17SrQivRdR2ovkkCwNPuRcBiD1N2PmiTjT2aggOkvQ0viVFoDa1ZweoRL
	ylwGfYhdffKTAdzTEXK6+jkSNRufehgnxC1oV2uO9p/iTiB8lEJe6RcLjoHGiWO6Quj9QgVNLIL
	+FGEyzaPWa8dGmSwqvLDnarI5/ujjDafexkBq7t8=
X-Received: by 2002:a05:6402:5113:b0:6ba:9d0c:cca4 with SMTP id 4fb4d7f45d1cf-6d2ff8cc12fmr7731168a12.33.1798273165639;
        Sat, 26 Dec 2026 00:19:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:24 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:07 +0000
Subject: [PATCH 09/15] scsi: ufs: core: add mcq_set_irq_state variant op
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
Message-Id: <20261226-blazer-ufs-v1-9-b40144510d55@linaro.org>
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

Host drivers with per-queue MCQ interrupts enabled in vops->config_esi()
can run their completion queue handlers while the controller or queues
are not ready.

This happens during probe before queue initialization, on probe failure
after ufshcd_config_mcq(), when HCE is cleared on reset, remove,
shutdown, or link-off suspend, and while
ufshcd_mcq_make_queues_operational() resets queue state without holding
cq_lock.

The core triggers these gaps because ufshcd_hba_stop() disables only the
main hba->irq before clearing HCE, ufshcd_init() does not disable
host-managed MCQ interrupts on its error path, and ufshcd_config_mcq()
calls vops->config_esi() before ufshcd_mcq_make_queues_operational().

Add an mcq_set_irq_state() callback to struct ufs_hba_variant_ops. Call
it with enable=false in ufshcd_hba_stop() before clearing HCE and in the
ufshcd_init() error path before ufshcd_hba_exit() so host drivers can
disable and synchronize their per-queue MCQ interrupts while the
controller is stopped.

Call it with enable=true in ufshcd_config_mcq() when ESI is enabled,
after ufshcd_mcq_make_queues_operational() and ufshcd_mcq_config_mac()
complete.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h | 7 +++++++
 drivers/ufs/core/ufshcd.c      | 4 ++++
 include/ufs/ufshcd.h           | 5 +++++
 3 files changed, 16 insertions(+)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 8352c0dbda2e..33dbdd03d0aa 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -305,6 +305,13 @@ static inline int ufshcd_mcq_vops_config_esi(struct ufs_hba *hba)
 	return -EOPNOTSUPP;
 }
 
+static inline void ufshcd_mcq_vops_set_irq_state(struct ufs_hba *hba,
+						 bool enable)
+{
+	if (hba->vops && hba->vops->mcq_set_irq_state)
+		hba->vops->mcq_set_irq_state(hba, enable);
+}
+
 static inline u32 ufshcd_vops_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
 {
 	if (hba->vops && hba->vops->freq_to_gear_speed)
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index fe1719826a3d..ed9b748fb558 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -5217,6 +5217,7 @@ void ufshcd_hba_stop(struct ufs_hba *hba)
 	int err;
 
 	ufshcd_disable_irq(hba);
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	ufshcd_writel(hba, CONTROLLER_DISABLE,  REG_CONTROLLER_ENABLE);
 	err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
 					CONTROLLER_ENABLE, CONTROLLER_DISABLE,
@@ -9502,6 +9503,8 @@ static void ufshcd_config_mcq(struct ufs_hba *hba)
 
 	ufshcd_mcq_make_queues_operational(hba);
 	ufshcd_mcq_config_mac(hba, hba->nutrs);
+	if (hba->mcq_esi_enabled)
+		ufshcd_mcq_vops_set_irq_state(hba, true);
 
 	dev_info(hba->dev, "MCQ configured, nr_queues=%d, io_queues=%d, read_queue=%d, poll_queues=%d, queue_depth=%d\n",
 		 hba->nr_hw_queues, hba->nr_queues[HCTX_TYPE_DEFAULT],
@@ -11563,6 +11566,7 @@ int ufshcd_init(struct ufs_hba *hba, void __iomem *mmio_base, unsigned int irq)
 	return 0;
 
 out_release:
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	ufshcd_release(hba);
 out_disable:
 	hba->is_irq_enabled = false;
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index c0eb33845360..f94fe6a1c20a 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -421,6 +421,10 @@ struct ufshcd_tx_eq_params {
  * @op_runtime_config: called to config Operation and runtime regs Pointers
  * @get_outstanding_cqs: called to get outstanding completion queues
  * @config_esi: called to config Event Specific Interrupt
+ * @mcq_set_irq_state: called from sleepable process context without spinlocks
+ *	to enable or disable host-managed MCQ interrupts around controller stop,
+ *	probe teardown, and MCQ queue setup. Must be idempotent and safe to call
+ *	before @config_esi.
  * @config_scsi_dev: called to configure SCSI device parameters
  * @freq_to_gear_speed: called to map clock frequency to the max supported gear speed
  * @apply_tx_eqtr_settings: called to apply settings for TX Equalization
@@ -478,6 +482,7 @@ struct ufs_hba_variant_ops {
 	int	(*get_outstanding_cqs)(struct ufs_hba *hba,
 				       unsigned long *ocqs);
 	int	(*config_esi)(struct ufs_hba *hba);
+	void	(*mcq_set_irq_state)(struct ufs_hba *hba, bool enable);
 	void	(*config_scsi_dev)(struct scsi_device *sdev);
 	u32	(*freq_to_gear_speed)(struct ufs_hba *hba, unsigned long freq);
 	int	(*get_rx_fom)(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog

