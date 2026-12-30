Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627398;
	b=BiJXtcrNdI0v9DYj4Vsdxn7ifEWP9UH920vNi6poxvWvi8UBzJeZFDMp4E7+7rXvLIow
	 yFXz9laAZ0dWVr89HIk9vSrerRAZtiXCOW5oy0mJGA3FMEdvJcShyK7l2P0Djydc8I8Qm
	 LBicSOJO4GuT0QsAU1928QCC+ZG/+1kUU9eRdgP5bm5dLzJTzqx8vyEs5k0TurccATU65
	 LzNCIRAAFoVnTAKVgRr6eVDU8LK5DZRS45DLq43nuTqQVWUpcbiJso5w7k884pxhdyb4u
	 2hBt26xfIvwMSb9l9/G6tn4u2jtHK8sW8vO20TEnyUwdTFPYjYA99QTuJXwQhzAm8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pItdh4OlgKkZr+DNXtpwwdI7u35EjNbdw/mXL/ox+UM=;
	b=E4qyxody2ZP/Yy+t1ONjhiaa7ftb7U/NypODXAZIZskCyWAacvZkNab/mjPgKyP/sTAm
	 YpA/8LI+aGM0RAgv2KV2h3u45HbH+RVPPpVnZxMUzmYBbT684/agvAZqKTzqOp7efHWHB
	 ddKlVqDOWHdE0QRzqVa1pdzociAUJbVw/lL4/EHhsiI7KEr/RbjcUpqij6GzdKHqj13GQ
	 VwWZkaqpOtFdE4lEwkUcynQnJ3ANTnDYoLctacJqbRZFkK0/SAyRAm8MvjjY9emZ7W1BE
	 /9j4JGR7RfeokxAgrfLXRYPxn8y3MIM/K7vWRUCfveVlgLPPDpQIN3DBK+o+P0E/DyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XrzrpNCW;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CBAE606A6A5
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CBAE606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XrzrpNCW
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598e3634b5so1211108166b.1
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627397; x=1799232197; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pItdh4OlgKkZr+DNXtpwwdI7u35EjNbdw/mXL/ox+UM=;
        b=XrzrpNCWy3E5pEdmiarDXt35qDbDWSi4bJX6L6lMmYsMjuHe102Cd5IiWktMK/Wgv9
         TBedfVBFLeOViF7shXNrZ79qHwHQGI1URN4LCLEgYriQkVuX0oOFny028vGhCBkxg7IY
         UAY9Q3H2Jpl13lkge2849TUWqmAtQjuxR7358xBWut0Z9coprVcN4uHMndLoSUfcKQ5y
         hK4eFXK/KQG5OdJxnjzmxTEjUWOBAEVGoXeV/CVCCyq84B0utUrb3yiumytBILjpH43W
         q9eB/E00m0zTlncv2YRouTxro9CRw51efgyDTc6KI/BiAFZt+1qNUTKzBYSbMh3kMaRa
         klew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627397; x=1799232197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pItdh4OlgKkZr+DNXtpwwdI7u35EjNbdw/mXL/ox+UM=;
        b=DiBlqINZGm0I2wNQwpwi85OeHwM2a0chtyysNxBUtsi8/m6ax46SM1MeF201ycsXnY
         GBTL+mOvRnrb91Fk0J8hWStgANMY/4PIEqJtdvwQU2LhcnMvaS41lkc+Q9K1JPG2/ASt
         HT6DybwCABHbnDVjtpqWWrVLk7vU2fFkEVSEmvP35AlF3Q2+gJOotV/T8TLPVGmct055
         WB5dwZFMykYvy/9ExOyvHHWoImOGapAba3etSLon7Chy99/S2j4XM8Px94sqMUbZz+7q
         YYdfzs23qdeJEojDoJClzLISkOgvTVWCiVD2Tvkx0SPNI5DTNASt5Y5wBzEGGOQ1SJ6l
         seXw==
X-Forwarded-Encrypted: i=1; AL+hErHetE0yuHCD1PS0LPFftdRyzWJiWl9a5X0szFVGpVrQwxmo5eRqfN9ALtmA894H76NvOrtV/d5G/MZD@lists.linux.dev
X-Gm-Message-State: AB4q+uHd5uFNC+fWh7nmgzLwEBoCtSRB1FEH8IW0rJJJ6iYbAt81M0XT
	IVveEV2H4JFRDLBPr1eJ4uZhGjd0CqVTBIUjGCTOIR/RqAEABhWX+W2N1Pwm6Ao4YbM=
X-Gm-Gg: AZFdTZfIu7Ov6p2Qh3L8EzZtWtRO4V4h9TN3U1qcBt90hdKcmCAnoNhkbDLx3Fj3UAX
	4c20pehRtRt1Pqd3w10cOy1nG1xnEiG9YwIm9xaB7SrrQm9WVSFWdHCYyqGlIPE445hcFm8yR0z
	Dpxv2bTM28YWFyzTZEvJHUgr/I/liUkYrHcQ1cDnl86fIGIOeZAD/hEbZSfw8wdeUh/2UQl16ai
	3iAsHmtGJp5PRak0cTtunKGNVDj4OrVXCNUdFkEmlK2qXatiB2220EB88h8lI2xtpiG8Sy04H/1
	H4JNInnYMwvxWnnx5PBJo1iqaGCfSdF7Clq+cbZAPojgjG+2kgEUNXpjZql7PVJg8ifHPaTw0r+
	3m2RJTRIg4D6VQxKnGsnJs0CY3T8BIRf2ax7o+Fjp5EGEQ6ZXa9Vr4RCQS45akdIUXbbUzHuJK6
	XnVvHACtvPWS+D11R5KrbJou6EJsdsnjKzjwnVB8YdAP1lo2NwUBli+0KcGv9J/bSu0BevwPt+6
	6emEh9l/lwyy87D+Mm38LWd2fBP3YqcCqiBmZwgS+7QLmpPI4RhfDSJKJyq3AltaHnznU4ZYg0Q
	G4XB0T/myErAqhXD0sK2NeaPKNdmSSc8uNjsvS9TSIupeJAghxFXOoi5Zpiud4Lw0zCGujzt/7Z
	9VS0Ga7qFcof6UP5T+a/AFPnRLHYvpX5e7YI3owI=
X-Received: by 2002:a17:907:c613:10b0:c5a:965e:915a with SMTP id a640c23a62f3a-c5a965e92admr14458566b.40.1798627396899;
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:09 +0000
Subject: [PATCH v2 04/15] scsi: ufs: core: export MCQ IAG register helpers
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
Message-Id: <20261230-blazer-ufs-v2-4-e7a333deffb9@linaro.org>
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

ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr() are kept
private to ufshcd-core and ufshci.h does not define the UFSHCI 4.0
CQxCFG register (offset 0x34) or its IAG assignment fields, forcing
modular host drivers that wire per-queue interrupt aggregation groups
to duplicate those definitions and MMIO helpers.

Define REG_CQCFG, CQCFG_IAG_MASK, and CQCFG_IAGVLD in ufshci.h, move
the ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr()
declarations to ufshcd.h alongside the CQIS helpers, and export both
functions.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c     | 2 ++
 drivers/ufs/core/ufshcd-priv.h | 2 --
 include/ufs/ufshcd.h           | 2 ++
 include/ufs/ufshci.h           | 6 ++++++
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index fe203a948bd2..7b9cf420a6b9 100644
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

