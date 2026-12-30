Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627400;
	b=pSVfrcdCX32Q+iM6dWM46JBY4aZPdOtO1iBn186CRbulPcYdVPHk3pZbiokMLj/IPKBf
	 TAVHzWzhJtLRFX9vAH9Sf82G4x9XpY3sroJ0HpHHwWv9nte7JPUs8e824qhfRP9kU94kC
	 1ffX86ML0NXaLRPRDQzn6yzy/Qm4SQQu/bGFJq4F1GmL4IJYcR0sXe53fFzilPF4ovqZy
	 gFn5O0OCvcrqfUeAdFhoTnN9vSNKyimT7QhapHjfZWnrcA6eYDZDjoB9IOJ3slcero4Vi
	 DKvtjY8E3nrzmtstHLUPeXVa2gl20yDAwPj6lcxkB+uDPZ56lXzYfFnfZ9YvBizfUFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
	b=RToV4cF4Bie01MLoKpsO5TI1hpFFDQHLtshTcw2svR717LYPzL86zqTOQl9KpqyA/upk
	 naJwmGzavfdG/X/W6+D93ihgtmCBCEw0v6WV6sIabmlvzHo8+4fSKDivbfy+QAaq01fQI
	 Dla4GAQC3w7Zfu0z14WRRbdPpN7YuJCav8UYxkE9Ixgc2I9y73QTdbB15jdeqsceNmu3Q
	 kmr8AtqRvcFXdz+9Oot3qfGsng4fs5+vejDd1e7na4OBBQv+2wEO44nf+ZdWtQJ2GWrio
	 r2PSd+JOwHfV2WQ5+oQRWjrl67aS6noX+PDAytp2iSxmzObrag5XHSMArsNFI9Pxv9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gbHylNmG;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD00E606A692
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD00E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gbHylNmG
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a81651150so156019766b.1
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627398; x=1799232198; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
        b=gbHylNmGzkls13mYBsAKi1BUVGASinmWMWwVyAtXFhzj+QtBzkGdTsHg0zJD5LfEEu
         qv5xSjRntWuw8YT2p76qLbgQGgs+8gKP0/X+cQG9RIy/d/ziw4QDYJTlxEihoLWPQ+nG
         efbCONcuyi06BKAsqwMeH8/SRlaMMy2jA125hlsPmoa+16vcLWrjTu4WFLtkRZ00lpvR
         AWwrqPt2L1Sndh0F3F2N3bMlo1yTDi2rgTyiWNkrPjf2TDThTjR3MRP+ITw9QFeJjb29
         rxrwEjuQWBuaiNBmHLLQ2TIHSRtosoDgmCqzMk4sal/atPo+ytAO/6tXRdicLJN2tu85
         NqNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627398; x=1799232198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
        b=WBd5fzFYOEo2+vQKb8Wb8W+OMgXIfpu/s8IVFZNKwBxKpzIrwJ1tSDirpUX5Kh6Y4r
         m41pC9HnZsvr0ZjWEGlcfJR8st+HI5/tT0gafB2O8KneBkQxP9sQk3aAPMTAMSUQtRH/
         Sog3LaaAQ7E/0RxblUtcpT5pQjsttgmuTKG+TMnrzdEcE55o5/zRvadxfymtXHiBgnTH
         6r1uekXt9p6PydcQc/QhcdomlaxfGujDiBLvT4nt/VUS2dIWzjYMCOaUChZwXJ3t5/dv
         dsMxMRxFirGYULzOLzKGjtsqQ8R7lPsf2T7fvzn5tH0u+pBkvP8kmUuTh6A+5roQNtPf
         /sgw==
X-Forwarded-Encrypted: i=1; AL+hErH5qiiTf8Y4EJ69r6m3BbT7xK4qVeEns9R/urFjV5YiDICdYAdOEnQPMNMGTcvVZCWa/zu/5FTIhr82@lists.linux.dev
X-Gm-Message-State: AB4q+uFvUbNyfZUHCEP4ThQ0vIn2EK9Rln/zj+s3rw35OzhQF2s/AGLT
	J6Oc6cLFO4Z8j4AeonVPJeEzEBO6CGai3DvX64sNr+JMyfMX3uQ40vTZRawsCdE1wdA=
X-Gm-Gg: AZFdTZdiFJoPPF/KneCNvmuQXr+H4Y4+5tvH9W1KPPlI8oNSwZN3KDgAGtYUe8kVqjC
	q3PGSebc5Kl3XQ2dBp3mApq5T7U/K0FdtopFgZGddS5Id08AB1Ejelu3dotQu71TBcEPq+Wz3YQ
	NRqazTZHsQY/64ikeXVx4eUH5rt1eEaU4tmBOHF0TaJVaxeLnKgbTvzHuIK+7SII1+yuro+ldUJ
	tOpAiA+sOeedaMvkHouQ06vN38GWlnJ77TEA8l6XvTse0xw3doQfTEZuBCjN58cpJP1vhJqTdbb
	oT3haP7g9W5DmnfOshVAVPe/GbebalLBPv7VjalA9kF99P1ShpSl9kdIl7zQnjAtKletyLYRe/S
	MaoqEHt3a4uh0H4yqC6BhGVI37Iefur5/8plZJtXynvAIiOnXtQK/yG9iRkQi6+u63WCbYNTTdO
	zsJwl5v5QMUGQFnvHNzYFI3zTNtDf5en0x2362NsKxT33hAR5BqYw6cmlfqO4LbGUZI3IXK3S1O
	4BYCDGnTnP8W1wRtRbryq2KPbhsy4jIorxNdx/AHQlNlmIIntm/cTmeoqnXS5mylSF6cOcZy0jB
	Pj0VZ3HTwjOz799m3jyhTXU83g9yrdNDVlm0UEcUjkbdJTOg5QWHdogqsH+/CNJ0y9thXHLosUu
	BXvVMXHkrJbNaiUSyoJlVv3VcEAyhXBwx5yutgrGE
X-Received: by 2002:a17:907:3e9a:b0:c59:e0a0:54dd with SMTP id a640c23a62f3a-c59ea5e30cfmr1574136366b.7.1798627398359;
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:12 +0000
Subject: [PATCH v2 07/15] scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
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
Message-Id: <20261230-blazer-ufs-v2-7-e7a333deffb9@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Bart Van Assche <bvanassche@google.com>
X-Mailer: b4 0.15.2

From: Bart Van Assche <bvanassche@google.com>

When Auto-Hibern8 is enabled on affected controllers such as the Google
Tensor G5 UFS host controller, interrupting the sequence of UIC command
register writes can break the UIC (DME) command.

Add UFSHCD_QUIRK_AH8_BREAKS_DME and extract the four register writes in
ufshcd_dispatch_uic_cmd() into ufshcd_write_uic_cmd(), running them
inside scoped_guard(irqsave) when the quirk is set. Move
ufshcd_add_uic_command_trace() ahead of the register writes for all
hosts so tracing stays outside the interrupt-disabled section.

Signed-off-by: Bart Van Assche <bvanassche@google.com>
Co-developed-by: André Draszik <andre.draszik@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 29 +++++++++++++++++++++--------
 include/ufs/ufshcd.h      |  7 +++++++
 2 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 8a145c14a08e..cb4c114ae8b0 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -16,10 +16,12 @@
 #include <linux/bitfield.h>
 #include <linux/blk-pm.h>
 #include <linux/blkdev.h>
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/hex.h>
 #include <linux/interrupt.h>
+#include <linux/irqflags.h>
 #include <linux/module.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -2594,6 +2596,19 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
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
@@ -2609,16 +2624,14 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, struct uic_command *uic_cmd)
 
 	hba->active_uic_cmd = uic_cmd;
 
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

