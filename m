Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273158;
	b=l7l128r3quhgkIodEDzcSmdcObMI7Za4b72WXX1KXoboNq2QCCmbz1bglCoIRdX/qR8H
	 HpTAbqpvsk4ITpI4C2Onxt8Pjhx1zh6CBcoG23Vx3/P6QgAIhcPyWPJ+7QVX3PPM0hNO/
	 QG2Nsl/6rBM9/GOGCAjzOohZ0eUdIkMZhftWSkn4WdghxIp8EWmbR+XwpYfxyWSGI2Ejf
	 7qTdlgMd/33iTx7lza6caLJmN2RrIjRwREKOu1wP1dS3WdP7MxIJESMErWvDbVpeVNxyr
	 E3eHliM835aTfqJnvBjMnDaDBIi3RIaZsnYm/M57+Kewj0XZ8c179N/gtvo+jiGpi/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
	b=lEslHCQ2onBPZl7mRK9FYqIGA3Baq2L2Y2fXdQaXMiRncE7mRHW+BT/zka+mfLL8z74n
	 MRA2+8N4q4O3w8UNgRggC1TzG1wtNWSwWpY3V/cVj1Mr7xM17l60F+AXIKFGA1hI6TZ6g
	 pvYT1vu+sIcwbp05yoq/U+VqNay2vUENXpSOKnTB6huxj4raJV4estyJzHV21B9FoOYaf
	 0MVxW36erlDV8k3jHxTKL2zViwBmGPwNI6DLq6cdeW629WM9Ki9UauQcHevOkem336q+J
	 Q+czJDEy1BUIWLJEXYTuFkIxnfdjBdc79GdcKh2+iSKotDx7XxwVONUzpCD7CsGvXhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sU4skNwc;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566A4606A320
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566A4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sU4skNwc
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso4477284a12.3
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273157; x=1798877957; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
        b=sU4skNwcBr2wYWkVJ94ptUYgRGfjt+ogdHZJzeJnGie/iV2JHD5DDDaCnLOjmCewVa
         pEhLY00512Zo5BCFZsFN4ssiWaqDyTknu0vXOeH14aoPael6NpbLVuzy1djOHeRu+xxV
         HtkzpJacWvwyCL+8b0Wh2MBGdk1xImC8J41FEKkMRQbGzt1Pb1VXAxgFPG/DE1vUFqeb
         JE1PYMA+2aqTf2tAfsnZyGokq505jHO9Xt2HBMpB6Ouh2CSlzVjRmF/OwoFkTOCcfPyY
         j7Qf9mAqt8VfuA2yETWPAfn+P4GGZtv/DaoDr/rxF4UNizsirq4m2xUbS1Gk8WormkgF
         NzEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273157; x=1798877957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
        b=yMxj98UsN/pMPPkPZb10ERAqi8wOgOUmvfJWdS0qSf193kBGgDPwdWudIGNPuh6cFa
         QsJVIzaihGUO9Nig4mTeDFqmPlEy2HbgIMEs2e4FeKH6DR0+W4hRRzE2n7G4Rsra48jF
         QBv/QJhPxbxQH4XGeQ56J+oM6dfxdIQzi0PoGkevF32EpaUjsX807S2f4ZeX4E2jkdWD
         VpNgaRz2OMd6+LGcRKhFjtWkZrhgMFCbv25jfKrMKVfpcWZF2lzXT4q+ndbfMmPcwoPU
         rxj1z4iT5jFkKwQzKb2Y24hu0wIPoQTiSVIXZYwuzjILSRlgpFEuvIjHLyyG7aCoyg4D
         XizQ==
X-Forwarded-Encrypted: i=1; AL+hErGQ+hynbZgbLX2OOoUyAdfSepGYHozb9kTQNy//9cI9Tff5K/Cn8DTTV1CB11OrV8mCS5tfqK4z2Na2@lists.linux.dev
X-Gm-Message-State: AB4q+uHEfhM0WJTPabfTfsL3TeRJvcEdKuiXs/pqj4bpwHAVVkqGGNkd
	EB3MITnPWXJn6DjCiuXROSIB7pGqtaac7pq2e8ZHeTGSG9hdtHTn3bsRyKwS/jThars=
X-Gm-Gg: AZFdTZd/F52Y3W/qFbHf8cN1idaKOyHsZjyTq0A3cqF68zGAtHNjDvxwxhrVNbd6Unh
	qjYvEZ+SI7EFwp+bBMmCMz4ofba5KXz1IZaY9fh7JsrnsgMLsyOWg2VKB5+T/qL2dJ0zKxSMreE
	j2qHrXhX8l5gUoaDWAO/xa4Shq+qAzOo1Ix5AoUV4tpQ44VR0taekAoHYwSTmio6KKPH84Gfc1R
	ExdJ7RmYnz+sHLHecq3bvM8sy/1OBd40yDOG/kLZhTrHHrtOBlj2ba0THV20zWEiIkvuUlq81nr
	XVHEQIhxbPYVqSkZqkLJXuX0QUp8wHz3RzO8emKMn3DqQoRpi/hN+P8Lo9XM3GFpfdPJWhiTaT3
	wLOlH5eY+jBQ+fEQo0FMn91+kuz6+LZtfwz016exrCFINSOEeIQ8k2yGSD+bAnEbS+jh3Wmgthe
	HsNx78P+st2o3w0w9grNNG+u39f0hIBhKDvDAPYRLdH7Wq4M6AQJk1z3IRHq51EOyt7Sy+HrPuU
	v/ZREIkVA6phoTdpcX+PhiNl5wsL/Eox0/PQon6hLYKCkpvioFokhVzFSzMT4/KK1aLIUhOXSc6
	Cc+h5/lxSDdvtuOOrfgZj6CoEfZySOjpyzIhzctOGgUS0WEaQppi+m5+mjlOB+/EQgM3C/nS5bk
	S5PTBUvLNFUPXeDhgMNMLjVmMFoTAGxl7gvFs3kk=
X-Received: by 2002:a05:6402:4518:b0:6c6:2dec:7017 with SMTP id 4fb4d7f45d1cf-6d2ff20be1emr7236061a12.14.1798273156790;
        Sat, 26 Dec 2026 00:19:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:02 +0000
Subject: [PATCH 04/15] scsi: ufs: core: export MCQ IAG register helpers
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
Message-Id: <20261226-blazer-ufs-v1-4-b40144510d55@linaro.org>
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

ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr() are kept
private to ufshcd-core and ufshci.h does not define the UFSHCI 4.0
CQxCFG register (offset 0x34) or its IAG assignment fields, forcing
modular host drivers that wire per-queue interrupt aggregation groups
to duplicate those definitions and MMIO helpers.

Define REG_CQCFG, CQCFG_IAG_MASK, and CQCFG_IAGVLD in ufshci.h, move
the ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr()
declarations to ufshcd.h alongside the CQIS helpers, and export both
functions.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c     | 2 ++
 drivers/ufs/core/ufshcd-priv.h | 2 --
 include/ufs/ufshcd.h           | 2 ++
 include/ufs/ufshci.h           | 6 ++++++
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 0cabb07a1259..9cc8664baf42 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -277,11 +277,13 @@ u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i)
 {
 	return readl(mcq_opr_base(hba, OPR_CQIS, i) + REG_MCQIACR);
 }
+EXPORT_SYMBOL_GPL(ufshcd_mcq_read_mcqiacr);
 
 void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i)
 {
 	writel(val, mcq_opr_base(hba, OPR_CQIS, i) + REG_MCQIACR);
 }
+EXPORT_SYMBOL_GPL(ufshcd_mcq_write_mcqiacr);
 
 /*
  * UFSHCI 4.0 MCQ specification doesn't provide a Task Tag or its equivalent in
diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 99f654b79035..f94084f7c118 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -78,8 +78,6 @@ void ufshcd_mcq_compl_all_cqes_lock(struct ufs_hba *hba,
 bool ufshcd_cmd_inflight(struct scsi_cmnd *cmd);
 int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag);
 int ufshcd_mcq_abort(struct scsi_cmnd *cmd);
-u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i);
-void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i);
 int ufshcd_try_to_abort_task(struct ufs_hba *hba, int tag);
 void ufshcd_release_scsi_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd);
 int ufshcd_pause_command_processing(struct ufs_hba *hba, u64 timeout_us);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index c0f99c08e072..41431b4c690e 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -1524,6 +1524,8 @@ void ufshcd_mcq_config_mac(struct ufs_hba *hba, u32 max_active_cmds);
 unsigned int ufshcd_mcq_queue_cfg_addr(struct ufs_hba *hba);
 u32 ufshcd_mcq_read_cqis(struct ufs_hba *hba, int i);
 void ufshcd_mcq_write_cqis(struct ufs_hba *hba, u32 val, int i);
+u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i);
+void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i);
 unsigned long ufshcd_mcq_poll_cqe_lock(struct ufs_hba *hba,
 					 struct ufs_hw_queue *hwq);
 void ufshcd_mcq_make_queues_operational(struct ufs_hba *hba);
diff --git a/include/ufs/ufshci.h b/include/ufs/ufshci.h
index c3537bb544ae..c3d6c3961e61 100644
--- a/include/ufs/ufshci.h
+++ b/include/ufs/ufshci.h
@@ -11,6 +11,7 @@
 #ifndef _UFSHCI_H
 #define _UFSHCI_H
 
+#include <linux/bits.h>
 #include <linux/types.h>
 #include <ufs/ufs.h>
 
@@ -98,8 +99,13 @@ enum {
 	REG_CQUBA		= 0x28,
 	REG_CQDAO		= 0x2C,
 	REG_CQISAO		= 0x30,
+	REG_CQCFG		= 0x34,
 };
 
+/* CQxCFG - Completion Queue Configuration Register */
+#define CQCFG_IAG_MASK		GENMASK(4, 0)
+#define CQCFG_IAGVLD		BIT(8)
+
 /* Operation and Runtime Registers - Submission Queues and Completion Queues */
 enum {
 	REG_SQHP		= 0x0,

-- 
2.98.0.rc2.307.g244b56dba8-goog

