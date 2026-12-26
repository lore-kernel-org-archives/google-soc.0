Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273177;
	b=GA/mHj1mqBI5P+dsSsCDbHuLlT2nLt1JRTqtiN40IIJ1EpD6/zJw1UfPAjrIugjRohm3
	 QryjeZlBhEaKYP/VCN36vtkVNCHjE1Kr6lBdQV6bQCI+SxQPOeUCOvQoh5jZNEABU26kJ
	 f0FzYKD9x2ci5tqGqxzJVubpCFSvIAN0SIirTOPFSRZoxXFRQ/W4k6RpQznRojrdWQaJt
	 9uoEpZN9YG8A3jLZWd2FRYrOaHQKbGTN643bDovP8pN7AwMX1X3Ie3+fKX7TPhZiQr0gO
	 AvNrjUNBNqc2q0Lc4iBosmGh/jwpj4x53wO73r6hd64fo0/a5XI7s1wVf2DXqsIqs4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
	b=CncFG3l0O+HMyBiAnuAbjrLmSzo55mz5fF71F/zTW0miDrUmpAXGPjd+/rNfysvOaDTj
	 SLF1BoOUYUg3/oiMxGeEmQu7/+h65dkMo5qVR7qJiDKBd044ToY/HjRu3GoDtFsiIjsmN
	 8pUv58hAquJfIe4gQ2/kJHNOV6ung1SzKreDNZpojHMdNO35lysadyU0kYn9Lh8tL+/FU
	 R6OIQ/X9i8hqt8W6waYvzowTgaiFse1aLGRYX5I9EraY+haSd6kGTSFmk2L8FHShfrUBB
	 NqZ/W8/MpG+M8Oo6PwZMQj2MvDSaNv7A/HFMP1K6mtP0tVNwBUPK1VPq7NWc/ILosVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yWCX+uPw;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62160606A31F
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62160606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yWCX+uPw
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so443107a12.0
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273176; x=1798877976; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
        b=yWCX+uPwfsKWAmovz5bNl89j3ddCvEqn+ZR6JgXKL/QfmTPQZit/CiC4e1uzE3p/f8
         7zURGyALhg2GY9w5irp79gclbxgg/FTjUfz7EwDIT1HYfZcgYRdBveCBn9tfWF1NQZP1
         cRFj85dJeLFOjtYJEDOGGI5VQorV7OMl9dlzqP6EHwa2cXbSBQ9DxA2Sj4FAdSmCuvnW
         D0knWU9cATb78teEdP+RiyqC/JhZXbwuJKuUGhFjC1znswoLfrMFDamMTNfP80DSFnQ3
         0B69dUGYkKhiOxvzeS6mhoaJ9YxhyRH06qfGRZknr6Dqt6Hm1XbfQosyI/1SQNLQ7nFY
         LN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273176; x=1798877976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
        b=sBjvHCFsdB98KDGDiurZdU2N0mG+15lpN0j6aX2PBvTGpxBOBiREP8bb+OwSg454e8
         N3kzQibmF9jPsqfQA8u8kWqBf5JfY14FmkqIMuKzV1oR1U8FI3jB7uFMkjb76GLSh4gx
         R+WHMBSGuoAKv6pUL+IvuKVnIk2eMIweuthNC+y1fngm2qVGkGu3saAynuy5vEWJMaQa
         Hll1vZcG9MunlQran2hs+8Uu7wCIgtEYOLPxjUVwIpTWaVkDg8NL5R9Ymi3dTqD4TvoT
         3LfswndaK66+qNYSp6EOA7t3Laje/lRAJO/en/yS3GPh9PFiBSITbQesQR5Va3jeMsQa
         WElA==
X-Forwarded-Encrypted: i=1; AL+hErGSGk9rttquj3LHn7ZYivmLdWs0ZqdvfYEIfcpnda7l2bSbL8KkuqK3QYnpfYZ9dJckjD/p03DPQ6+r@lists.linux.dev
X-Gm-Message-State: AB4q+uGynsw1tDujJz1PbxIz8IwKRBWTPtxCtXvkjJFcAxSKkb+o3d87
	hsTzP/mCpfEOqzU3vZVpQ9nf/9RJIvdD4XlN1igg3h+DP70lt0qrvK2XROAQxSlawro=
X-Gm-Gg: AZFdTZdsxEmHFNdLiqECTQSOkyV9FTr5AncK9vJjUZaH5mY4yXdTg1dcUINOSNTITFa
	JlBqe+JvIf2gVtIXyxt9LaZ1rJBC0MgdI5mzZYXQ1MKEUWJtp2mf0r99NaXj8SjxrQi3QH5PrY9
	ej9+f+34Ozf9r+90MIMv+1djEPeV/Fisrd12KNn1bTxVbjndEkwdvYhJY79j9dWWQu19ErmYw2k
	c3a+ZrdVMb5S+RLeyMsZnjw73DBxs57mLoaDJjYbAvB8MoyJV7ER2BaIAw+0NCuuwdBX/bpQej8
	AT6YFZ3DDK4pmjBYv/NceHwHTw1C4Nc8Yc0DMT7SfH5DO5dCLwbpaaqVcQaU2FsKhX/5nwl5KRi
	9NEA8QEaPaX8AYkfPhkX+BAKCERjW14S7dgTONQ03PJT3vWjFe0/V7GMT6mI/jrLIoJ7NNF5cFu
	R+LsFxe4eEdii2BU/RglCO3jzBtapsU6Dm+7/csiTs2vDE+K9+jqJwe1MLMlWKMbNhjYWlgDTQ8
	x/QCPYocGSN9TEmSwVKlFwSwl05iZ2iU0F3tkxQxQ02yF+p3Rirsqdc8bJ5DsFcibXT/rKMhDyz
	nDAz0AGyAw7Z6qG4iEnQQydtRhEnIpNmJbCRhG3J3fN6zUflkyT17fcCJkHCD/RBeqE66hMl6R0
	HHRkaBIEYhpatgwp3+h9Vs+35RB//4XCDphUxR7o=
X-Received: by 2002:a05:6402:c9f0:b0:6cf:bb9b:a1ad with SMTP id 4fb4d7f45d1cf-6d2fce4bda5mr7962377a12.6.1798273175768;
        Sat, 26 Dec 2026 00:19:35 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:13 +0000
Subject: [PATCH 15/15] scsi: ufs: dwc-google: enable AH8 controller power
 gating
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
Message-Id: <20261226-blazer-ufs-v1-15-b40144510d55@linaro.org>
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

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index f706427fa373..d13d7948ae73 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -413,8 +413,14 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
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
 
 	return 0;

-- 
2.98.0.rc2.307.g244b56dba8-goog

