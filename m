Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627404;
	b=LSx3K96eD0148NGB/0CM4b4HaPxK1+IRZwM5LlLZZVhcSjahpfbUStssPhm7N3vhFHHG
	 eswfG6H1xCJsa4V4K9VIxwyjIZM5KByTHBJQXi6yUhr0Ro1+meGgv9coFQGi8Cj6p1ckO
	 opI+hbUe0vxNazjAjJjXIDH1rBnFMYh/10g8rngZr8W7dDF21fV2sWjAIUAM+dzBb5bQ7
	 GBJkvOVH1PN66AYMkar66n1MADBSdVtcwQqQX1vi0PesIGp/Q9ANMCWTpKJpTzQUM/+Vv
	 01ULytDFzrQRilzTaBFRodQsqlIcZSgO9+7hhAS8n/3kZUZObS/iMA4EIZh9Tju06Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
	b=Q7kWL8fEP3gG8N+xB5YVYNxQJAXOf9kBhmZWNEI/fDGATkdyBWt40U5qhUT72H/Hg5sf
	 8cahTBoOz+L0T5FC/4LRV+0PesUKjIucF9lnaAznLecG+9b3Vhes2wrmALFWVSvTjJbyX
	 ucACe/VWlUrlLxruHtBiM/hdt9ZlcfD8ZSgkMSgR7OxDIzriAdnqQrYwuuTJhbuuU5zRG
	 CiUz0PBv9pJm303vbkdu4feGXsmzZBCh/e/uh6k5omLdXZnzn0kE/y/iqWfjgnHm7l30o
	 f457cvTiu8nn3UbFLA3y93qWjQTytQfpWL9clPJ/T+EEY/uLRwD9b++x0QaAX/QGRcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIIAnfY2;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D958E606A68D
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D958E606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIIAnfY2
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d28f75d62so897405366b.0
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627402; x=1799232202; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
        b=lIIAnfY2b+dJ3CQyQ4cDzfAH12NijVt6Fkg4hOHdAGOduleaBsUUPWLuR7KWR21S2q
         T1OJ0LkDlqKTDOx1aeXrTsfAIa1Of77wK5+KhyY7ULaEaUt9YNKsEdK6k2O7f4lWaREY
         pouQ1y8hQ31xXnt0JM6OX7+CQJ6Zvl8iDfb0HBdwVrqfgs+lV+dNmFF5hRDkBN85Q/UT
         7rP3cfNVCVKTC2ZGDoSRFVNqH9cjycmz1gPhK1uAuZO8OR2RscsoSAw9Bm8sB8L04ttT
         5GuwcvfA0oSWwIpQBZTk1zvVW4QgSp9QhlvC5r8LzubJhQ1tR5cv+q9kTWShmSxNX/BO
         YLFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627402; x=1799232202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
        b=sRBJ1B9+w7Qn24vX8iShkCp22PVYk/mzNjjxLqFbrSacE1Arptk1SVWt+YzbHGPptm
         blKLDI4dXC/LqTa3RsjmlKL7FnG1/g9EM/rkwOGAWXr/Ka5y10KwU+sFS03Br/JO/siV
         ZMRqvm4Mk6g8GmzeEuIouXAg1af55h3UcWQyMWwf6tvDATqrRgX1Fyr0pY5AX3o1wV+t
         3uYe5YAO+ldFdveJoPREPQmQtYWLyS5sNdBI4EPdg3/wqCoF6KuCJDHoBU4uNBKnxbiX
         lVhxsyUhFTHfMpHuWZ2Zz9za/828RgilQetWcqslZbC4ZR8JWwbd0xs1vh3htcMBfUy8
         wtnQ==
X-Forwarded-Encrypted: i=1; AL+hErGcc8TOwbrUeKvkURi4C46xbFbTknsurDxe73TsicFhz8v/aKsCrAog0F0MlvYn7Q9z+Eeiqf4nHjoP@lists.linux.dev
X-Gm-Message-State: AB4q+uF/Lrm/h7V3z4jUbJT3XfWrqGavUR8uKxDBVng7Oz2X/MVRThox
	aeim1CEQDROBUH8oGJyGxblSKEkNDAudUs78j3huV3vUAdq/SC4hNh5pYl+mN+aYtfE=
X-Gm-Gg: AZFdTZffCrkXnFE3rxx4tgyi6hQW5hWVCUgGcQvHlcO5a/+kSu/6i8wTAGZSOsFduLx
	7SL4V1ET21i5oR3ACggebHISeqLhaUA9f6ncL7LcdKgwRYIhB28LceHvXlJGuR8tjsNaeStJptj
	xrsKrE3eeT1ups0fzi6dylf8KPmRoehvZfAheeiQOTQrZYoFVrs7wUZUvj+BPFOsnwyf68tCcAV
	nArtuaJG6fkMrf0KuYEXNE3uhzeEaq1jYxOGDxoMnjt5KIf6oAvl3ZGBfM6ifGroq7I8ChEtxHl
	W6uP6FdXI5X3Q49puHUDJZLHb3NS2J+K8Dxwgr19aZdSvq1uPjNyQojWwHmidPDV/gS1/0L8s/b
	Fq4Xc6SKRw3ua8xJ5lNA/AgwvbGkY++qdNU/ujtfkp2xnWohtRwLw2/KX5908h5XE0I3DOTeUl0
	7aKyRbvFAvqZI3FeZNbCP975IDGTn18Bb8pv+ayHfLHGLjsnKMavJNWSFGaK1UBgtMr3DXMY2wm
	dn37kxpuAuJrHZICxRtlL3VFqRO0reML2Ad38QoXmWVbPRt7dnRrq0C+BVAhJXSXKZ9s4RugI2Y
	l15JSE5J/i99daoelocobu8eunhfOKnzmJOSxFbdMUTqnCHFPEQhOwYS0glVSOjFKCa3Vpaf+jE
	GJXBaPQGgKhkegaQ1l80Iyiy/geLywczNGDV2UJo=
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr1582266966b.13.1798627402204;
        Wed, 30 Dec 2026 02:43:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:20 +0000
Subject: [PATCH v2 15/15] scsi: ufs: dwc-google: enable AH8 controller
 power gating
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
Message-Id: <20261230-blazer-ufs-v2-15-e7a333deffb9@linaro.org>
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

Enable host controller power gating during Auto-Hibern8 on Tensor G5 by
setting LP_AH8_POWER_GATING_EN in REG_BUSTHRTL.

Because controller power gating in Hibern8 loses submission queue
runtime state, Auto-Hibern8 must stay disabled while stopping a
submission queue to abort a command. UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
is already set.

Keep LP_POWER_GATING_EN cleared, as controller power gating during
software-initiated Hibern8 can cause controller register reads to time
out on the interconnect.

Keep M-PHY power gating (MPHY_CBULPH8) cleared as well. M-PHY power
gating discards bootloader CDR gain settings and this driver does not
redo M-PHY initialization yet, so enabling it can stall subsequent power
mode changes on host reset or error recovery.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index bba31304ff62..c91279a1b07f 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -432,8 +432,14 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	if (ret)
 		return ret;
 
+	/*
+	 * Power gate the controller in Auto-Hibern8 only. Power gating during
+	 * software-initiated Hibern8 can cause controller register reads to
+	 * time out on the interconnect.
+	 */
 	val = ufshcd_readl(hba, REG_BUSTHRTL);
-	val &= ~(LP_AH8_POWER_GATING_EN | LP_POWER_GATING_EN);
+	val |= LP_AH8_POWER_GATING_EN;
+	val &= ~LP_POWER_GATING_EN;
 	ufshcd_writel(hba, val, REG_BUSTHRTL);
 
 	/*

-- 
2.98.0.rc2.307.g244b56dba8-goog

