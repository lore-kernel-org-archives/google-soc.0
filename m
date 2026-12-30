Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627401;
	b=k44NSOcxuor9hkI9BEOYTbLkXDuC0Smvd0rRejoG2Ptw93fQRfwUXoJ3hDKF2aLlhQMj
	 6kjMPO3Y9nBfQsgli+eHxryG6JVmKgGhTcjq2nahyXfqlV2NLt5xigSGDcdyYdiEbnnZK
	 VbimVzqVfP3/CSDuHJUAZvCBToZ8VC/uFme5x4sjU0MUEHKACspQ6xbc1j2fEV2HlXtAp
	 FLFJMdPHtRFQVWa5nf8OQywe5Ayi/eTmBIfVpwwUP0U/lxoQiX1m1TtHjKZ3cQHgYi03b
	 C6YsWyL74JFe8Des181kgPL0tAlWPpiICc5b3etjMUO7eb/+H+2dCK5Wuiw93rpl4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mEaa/4vYAZFtEqF/ZRb4R2V+NfaX4uHwFAyeaMh/OlY=;
	b=SHa2uBMhpERcLVhUjmLhFfnQkRZsXJyUd0/lyjRYBibM+1GrbWL0Q2qQzlDAq8wp1A1G
	 KmfwZZMU/KN0xJu+HY4u/jcLtY4oL5BrWfCCxhnlahC07zMk3sqdZmCxAWUdqnSsfkjhH
	 CicU/wEEx6IJ7HsBkpQbAM1amrPVXVFBWKrePjzyCCS+7t4cGRLHZYkKA9m//OigVszwR
	 MoL7ZLKhdVqgzxoxo3kglsh+tLkQTlarB3TBjrhQlZJjPCJSRkMgpfMoUaaDHGoFASvj4
	 ym0fjxBsspTnt4bImE95vM90a2Raw9Y7LyLBMSmWG6jAjtXypQgZKicX6EOtI5OrSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GempUYwo;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95EA606A697
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95EA606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GempUYwo
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59a3761303so1074111966b.3
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627399; x=1799232199; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEaa/4vYAZFtEqF/ZRb4R2V+NfaX4uHwFAyeaMh/OlY=;
        b=GempUYwotmFuAJO1qdC2LKGh/vnPzJV+g/3z8dYWEZmtLmhlxghE3Vsa0ISjBM9qio
         kbNfXS/QCdzagW+Mvu8HoMJ304YateWpBGFPIm2IUEccyC4wL556MN1WWpfv5BwZyAgp
         bq5B7nWQJqY0qvgQ9tYQur8E+Eqj/avMwvnVQ+c6VlOHyj1VMk2/qmx6UFugWo3rZttL
         8qv6AvzMPOCvi6fDpx+JTnsKMhz6PVUulIkSQpH1KYbL7LinKTgTo7Ey7UvBS3Ty3BDx
         OMg0MaX5mlUCAs3cRfB6wj3KO0U1cKaRUpqnP7TIVSAO7biIw07Ra/f7wpBKm+mSOz0G
         9CLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627399; x=1799232199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mEaa/4vYAZFtEqF/ZRb4R2V+NfaX4uHwFAyeaMh/OlY=;
        b=ZXIg6j3ntOO1nexM2QF3yr0WNr97smM1TGQqJSOu5Irl4461Cs/7t3HJPuJ3wvHYf3
         uTDvyj553jg0QwzdBD7EvzkmtMzTdMifnhPhdKXkno/fBoUinTmCfijH+nRIPPSAjQGR
         xDnQZOwdPmDW6UZXBGzOrJAjRcuu75scz0KZyCYigSWtMA/Pqcpvgs/C1xvsEByr8ep+
         K8GVUddYAmrF5jWNLlPepvoZrw5Li5tAN8GUhdh2zc579+QqMeaWWk+U/nCmjBgePNpP
         qgat7JBRFfNvvD9TbtZ4WCE+PhKU5YF4DX/Uk6ntEN5VkbdkuNPrQe1lFjCyffTq/b87
         fTWw==
X-Forwarded-Encrypted: i=1; AL+hErEwbXZgbgxAvRSoTlvlVPxwdU9L4T6qxdR0NBNWPlPMquk/X4NudWhqRIJTIV7AcN663FHNCA3MkCbB@lists.linux.dev
X-Gm-Message-State: AB4q+uESBESIptFg+bRhHr+kR/iHmsmSGGIunGU1K4kPBbypdBhzzoq1
	5hEIFr1NxQYxCRU1qreONlN1oqnYbTdqCkN+q2UjOyL2StYmtyiS06pBDNv41sDEEe5RK5MwsGX
	Sjr1FRk4=
X-Gm-Gg: AZFdTZfDCMcC4qhcD2387SQ70ADk24u80D8ZgQllJdQA6rjRODhAJRmKTibgS7+wqCF
	Vxvbe9XclHO7q5Hsg24Hb93AJGdo6YkZVUpMMZJpo5ExtF8DgVl+cJAM8w5m/f32WgnpK6k5sPD
	9f3c45M1pa67KMKZPLvGV3cIpppAQlbIzqbKnoEGz05FaNaNzsr74oiUXNTDbOKC5+2zo/WbVll
	OlP6mGy0gOTMjXrId+s24sM/nOx2aN3J9HAasSES2AIaQocI4vvPbjw3uowTSxmqzagiFAlRpYf
	zovIQ8rvmDIH7chB9uYhpg3KMXKSDimokU+sESz67jtEj293PlQiyxAZiz0LG2S561kvAaKwqqr
	YhyvuYPwGL2hr0l/dNfiUC2SuRnxQKJpdEk3Y1whQ72M1c1KQx3aLFPfVFO+8AcEX0UrqomBzC4
	Q3+4wlTxvGWzmDI/xhTMI5xQZP/OCqpNmaE87qg8huwggcAML9CKGIJcJDg/ub9pPbOc4ic1Zx0
	GsF9B0IOOEuqRRx8Vev3CaShCHu92IkEsvhTwqrB9TvK1OlQFDpHHFxltS5OzyxlHGF09F8lfgy
	VFKtnPRhs3lIAsDUmU2wbKnzuT6UFfzccEHx9KBK7tjq33pvZRFv/32cQSAjmf8dDHNPbX60kuw
	RO1rGnxQ7QJuA//E2SEYdmtdSWd0T8AEevYpoz3CmI5Dkuw5rqNKLb3K4aHHu
X-Received: by 2002:a17:907:3e20:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c59ea819692mr1518484666b.28.1798627399371;
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:14 +0000
Subject: [PATCH v2 09/15] scsi: ufs: core: add mcq_set_irq_state variant op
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
Message-Id: <20261230-blazer-ufs-v2-9-e7a333deffb9@linaro.org>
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
it with enable=false in ufshcd_hba_stop() before clearing HCE so host
drivers can disable and synchronize their per-queue MCQ interrupts
before the controller stops, and on the ufshcd_init() out_release error
path before ufshcd_hba_exit() tears down the host.

Call it with enable=true in ufshcd_config_mcq() when ESI is enabled,
after ufshcd_mcq_make_queues_operational() and ufshcd_mcq_config_mac()
complete.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h | 7 +++++++
 drivers/ufs/core/ufshcd.c      | 4 ++++
 include/ufs/ufshcd.h           | 6 ++++++
 3 files changed, 17 insertions(+)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 764d762a74a4..25e40f0a519d 100644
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
index 6779a5c99295..ed12f3f75cc6 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -5214,6 +5214,7 @@ void ufshcd_hba_stop(struct ufs_hba *hba)
 	int err;
 
 	ufshcd_disable_irq(hba);
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	scoped_guard(mutex, &hba->ahit_mutex) {
 		ufshcd_writel(hba, CONTROLLER_DISABLE, REG_CONTROLLER_ENABLE);
 		err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
@@ -9504,6 +9505,8 @@ static void ufshcd_config_mcq(struct ufs_hba *hba)
 
 	ufshcd_mcq_make_queues_operational(hba);
 	ufshcd_mcq_config_mac(hba, hba->nutrs);
+	if (hba->mcq_esi_enabled)
+		ufshcd_mcq_vops_set_irq_state(hba, true);
 
 	dev_info(hba->dev, "MCQ configured, nr_queues=%d, io_queues=%d, read_queue=%d, poll_queues=%d, queue_depth=%d\n",
 		 hba->nr_hw_queues, hba->nr_queues[HCTX_TYPE_DEFAULT],
@@ -11565,6 +11568,7 @@ int ufshcd_init(struct ufs_hba *hba, void __iomem *mmio_base, unsigned int irq)
 	return 0;
 
 out_release:
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	ufshcd_release(hba);
 out_disable:
 	hba->is_irq_enabled = false;
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 2dd315bb00f6..20ead48c95c7 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -421,6 +421,11 @@ struct ufshcd_tx_eq_params {
  * @op_runtime_config: called to config Operation and runtime regs Pointers
  * @get_outstanding_cqs: called to get outstanding completion queues
  * @config_esi: called to config Event Specific Interrupt
+ * @mcq_set_irq_state: called from sleepable process context without spinlocks
+ *	to enable or disable host-managed MCQ interrupts around controller stop,
+ *	probe teardown, and MCQ queue setup. Must be idempotent, safe to call
+ *	before @config_esi, and serialized by the host driver because the core
+ *	may invoke it concurrently.
  * @config_scsi_dev: called to configure SCSI device parameters
  * @freq_to_gear_speed: called to map clock frequency to the max supported gear speed
  * @apply_tx_eqtr_settings: called to apply settings for TX Equalization
@@ -478,6 +483,7 @@ struct ufs_hba_variant_ops {
 	int	(*get_outstanding_cqs)(struct ufs_hba *hba,
 				       unsigned long *ocqs);
 	int	(*config_esi)(struct ufs_hba *hba);
+	void	(*mcq_set_irq_state)(struct ufs_hba *hba, bool enable);
 	void	(*config_scsi_dev)(struct scsi_device *sdev);
 	u32	(*freq_to_gear_speed)(struct ufs_hba *hba, unsigned long freq);
 	int	(*get_rx_fom)(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog

