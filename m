Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273164;
	b=q3Q3r+lFvHlcxsnOIyC9nKb3aNIN/AKxTsB8oBGQ4yJ6TI1aoK0TqyJvVynTVsSL7hcG
	 ksAtW1U2EraRs6irZ/MAs1eYXaK7Bdn3rcyy8HIyXiugMVYMKvDpvNtVZXzVLzefSvPuj
	 6jdCeyvzUOuqr4AvQKj4sEWOGTJ/lTJa7oyEqdiVCx4/FHeq2rwYwGjZkuOmAUtPB4REv
	 YaxldH1c40Narh60lj/Rz2XyIBd6fte+K1n0vD2UdTkPbXIk+p3YiBm6yMw9mh5v4Knum
	 uGnEcMX3XDn3CjWnHvr1MBdtxjAhDKIBJ/R4VVl4qvXbQ72vIrx2MT8u8aNwFrSMdNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pUUJrYNkIJOJ8TJUN+f7kOYVnwiiIJ5yNiUZ6tkObUk=;
	b=36Rv/gt5Q646qeLc6TA6SPSb3ItHlJqcaLgJBBl4G/Qfy8coVIbvbpI18QB7bWqdYjt7
	 Y5pwUwdmHVkIm5wJicUgzL7dtNQ6rtHCmulr8Wy+zJU/uBkejijEYnCNGeR11TkLA7rOA
	 e/+4jfE63Als29wKxI080UmGpdmVpS2peSEsuzYOXCIQ9COrCyB7xSVwsxLhXuGVE8RSJ
	 QQ4lh5ROIqBNDtOLP3NboNQQ8hH72JOQcGj4lJcbhdZROvu63W+KiCQ/K3E6V/5X95/Rc
	 JzkGVqiWBeKQwKwytfNzsV7lsul3ykXXZqF3biHIh80HaMDwZzt0juXvjo7uPsumo3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IVUdveOC;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C8A606A32C
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C8A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IVUdveOC
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4784555a12.2
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273162; x=1798877962; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUUJrYNkIJOJ8TJUN+f7kOYVnwiiIJ5yNiUZ6tkObUk=;
        b=IVUdveOCEowjmYoptlnf68tKjVGPIPZi5RDS1u/1lZpkBYS0zUrf7xwI+cQFeY3trI
         NplC4QfRCTM+L9B8VUd0VNNh9D15o8nzwZna49V6H+YX2L5FoFXm2tL45W1RexbRsz0t
         5AzTzkSEqVvgvc4FuQhDjRL+zA7jb4HvlX004XOn5O+Mx8xWWz5uD+g3X0ivgGYeIR1K
         u5xhn3OQ3CR3NPKJLxh+ABWrn40cM4UE2jnzZH3CebIzyQtW/9PKJzIdbA15yib7V7uc
         gQzFBLV10XfmPyaH0WEkWwy5ijA5sQbmByHAaZ5ziYhc5goryPgUjL78dJhxgzJ7M1z4
         8t6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273162; x=1798877962;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUUJrYNkIJOJ8TJUN+f7kOYVnwiiIJ5yNiUZ6tkObUk=;
        b=meZBc4k7iSIMk6Ij0Ql0vue0zzCV1D5Go+/Al7ycuGrXdtGciQQAXBed6OghUpNTQO
         zS2hrTcmPIJIzG6etn9tmT9kWILACCU0JqzlIaBL1sC8/mvuVni21jy8mfd2qqT2gGWZ
         x5x7iDRp00Y4L2R1Ye2Xf2Tp92W+7weRQN0qI8l3+XACKhJbQPQurYjFsLvKF8IujfSm
         NubgYGvbAsuLZuUkDkBM5hFvg/PEhdD/IXUBuSP/vB3CNR6+3J9RUz31PyTb92AbAyVv
         nJYEwms0qejApWADcq88AWKCyyToI+ihWi3IDWH+k/50Mjh+34oMdD5EfnWYA8Ugrtti
         624g==
X-Forwarded-Encrypted: i=1; AL+hErHeB3K/Or6c8RclNxw+Kx3C5cn6PfBquc2bsuSGCE+jtWXPcY5cEu89SwILLgWaMBbRVzjSIzLw1sm5@lists.linux.dev
X-Gm-Message-State: AB4q+uHj0zqpzUcaXeu7r2pOXuKCUiKITmRMWnXp/DOwL9VQrc0GQwih
	JtQYgxiMDytohi7UG9C+TCPDiWoGfU2sbre335BwsFTqEypPC8cr5adNPebWNR88YQLfGTXz7A4
	AkV06OOc=
X-Gm-Gg: AZFdTZddRj3mPmKP82DCFLbVbSE0G4x3s+sRf1m2n+COpFimDW1svDR3Rl4/CZR71Cj
	zkh6uEE8NJ6ZWS+KLNVdC4fLOOC3OItsbPGac2ttZlNIIrLQwrt+8m70u1biN6x8a0jD9rEZvMv
	eC4SD2B/gcJNwFR2ZZGYKQVBAi1NJjI3T2gneAGT3GE9npiD+LkzhyuSPM33PuLVdJhOqYpmtXN
	wV/qiA3BeiLDC0awJHrJelHEYWyyX4jtzCHFRBYImk5JPGoVMLz1SQanHT3WCrPz85K2SvcOZRu
	a7KqcBLlCM3dpS5zsKdjR5xFYOx3v7Mi9dL3CGJiPloA33oFEBzRCp8D/kz8xKFqwKOyZcy6Bfr
	Lc493u6+cWdzuCLOcA5YiFf1HIuXUQZWKUW6Vg8Pm5ehK14HcYy8Lt9OZKL0E41d5HghC5+dp/0
	62hZgio+PJkjjd1mNNOjW6eqbrbOfpO3t3r2Ok7KUyVsBzQlwdDxBjyB/dg2xqJIe/KOfUfNqlR
	3Z38uV7fc6JcBiCWHOFY/nU22OHDPRitbV9Je+1ed0YxESn3CCrYKfRMMsi4FpbNsNIt4OheqhF
	u92OmYH3KrN1lC3NZXpxpMllZkWqGEXrJssWX7kFQwPlYdAFXUQfvRvNJb9YIFgFT1InyKr2n54
	9M6EQWI0pawAYAxSnqr4omAM0MR4lbuJhUfopfVQ=
X-Received: by 2002:a05:6402:5c9:b0:6d0:2a4c:e56a with SMTP id 4fb4d7f45d1cf-6d2ffabbd2amr7391237a12.26.1798273162125;
        Sat, 26 Dec 2026 00:19:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:05 +0000
Subject: [PATCH 07/15] scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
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
Message-Id: <20261226-blazer-ufs-v1-7-b40144510d55@linaro.org>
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

When Auto-Hibern8 is enabled on affected controllers such as the Google
Tensor G5 UFS host controller, interrupting the sequence of UIC command
register writes can break the UIC (DME) command.

Add UFSHCD_QUIRK_AH8_BREAKS_DME and extract the four register writes in
ufshcd_dispatch_uic_cmd() into ufshcd_write_uic_cmd(), running them
inside scoped_guard(irqsave) when the quirk is set. Move
ufshcd_add_uic_command_trace() ahead of the register writes for all
hosts so tracing stays outside the interrupt-disabled section.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 28 ++++++++++++++++++++--------
 include/ufs/ufshcd.h      |  7 +++++++
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 0278d1f4de5a..fdf81a921e00 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -21,6 +21,7 @@
 #include <linux/delay.h>
 #include <linux/hex.h>
 #include <linux/interrupt.h>
+#include <linux/irqflags.h>
 #include <linux/module.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -2595,6 +2596,19 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
 	return (ufshcd_readl(hba, REG_CONTROLLER_STATUS) >> 8) & 0x7;
 }
 
+static void ufshcd_write_uic_cmd(struct ufs_hba *hba,
+				 const struct uic_command *uic_cmd)
+{
+	/* Write Args */
+	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);
+	ufshcd_writel(hba, uic_cmd->argument2, REG_UIC_COMMAND_ARG_2);
+	ufshcd_writel(hba, uic_cmd->argument3, REG_UIC_COMMAND_ARG_3);
+
+	/* Write UIC Cmd */
+	ufshcd_writel(hba, uic_cmd->command & COMMAND_OPCODE_MASK,
+		      REG_UIC_COMMAND);
+}
+
 /**
  * ufshcd_dispatch_uic_cmd - Dispatch an UIC command to the Unipro layer
  * @hba: per adapter instance
@@ -2612,16 +2626,14 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, struct uic_command *uic_cmd)
 		hba->active_uic_cmd = uic_cmd;
 	}
 
-	/* Write Args */
-	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);
-	ufshcd_writel(hba, uic_cmd->argument2, REG_UIC_COMMAND_ARG_2);
-	ufshcd_writel(hba, uic_cmd->argument3, REG_UIC_COMMAND_ARG_3);
-
 	ufshcd_add_uic_command_trace(hba, uic_cmd, UFS_CMD_SEND);
 
-	/* Write UIC Cmd */
-	ufshcd_writel(hba, uic_cmd->command & COMMAND_OPCODE_MASK,
-		      REG_UIC_COMMAND);
+	if (hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_DME) {
+		scoped_guard(irqsave)
+			ufshcd_write_uic_cmd(hba, uic_cmd);
+	} else {
+		ufshcd_write_uic_cmd(hba, uic_cmd);
+	}
 }
 
 /**
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 63b79ebd1ea1..e10f671811cd 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -836,6 +836,13 @@ enum ufshcd_quirks {
 	 * be zero.
 	 */
 	UFSHCD_QUIRK_SET_IID_TO_ONE			= BIT_ULL(29),
+
+	/*
+	 * With Auto-Hibern8 enabled, the controller can break a UIC (DME)
+	 * command unless the UIC command registers are written without
+	 * interruption, so write them with local interrupts disabled.
+	 */
+	UFSHCD_QUIRK_AH8_BREAKS_DME			= BIT_ULL(30),
 };
 
 enum ufshcd_caps {

-- 
2.98.0.rc2.307.g244b56dba8-goog

