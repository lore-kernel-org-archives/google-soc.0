Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273156;
	b=t3JrQSc326Z+yN/yByOKdhSeMwj7Cu3ENYI8pqtUkKB30Lrfn4WMTgcM9tU0MFJQfdNs
	 mBUB33wWk2mSxQAKeudRnH2EpNsFCeNtuvyG+9rocDjP/RP6TV9hixJkCtlJF9OW+6ZyN
	 hnuEi33uIu55N7l6t2UGW4Zv2sJsXTUE9Ty0jXmmBvsQBSsmSMnK6UoC2ExYUhERPSMvv
	 9pAxHUJVP38V532wBICSHiCoxV+PYaGf1kae2bM8Hse+S5jE6DZFXieHlIPaJ0QHG/N/I
	 d/eMhmY/vVWYs6uHhsgcGmJfJMVJqryzlqrdOoSJkPp+ZYEPeDa6RE140DQV93Ybsqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
	b=CTHUuLNbpjHvyyECm9R/QZLHK467GVomRrI2HeIHk+ZwHOMjmp0fwrq2hJoo5HVy61t7
	 8+fD0a2Q4tHoos74C3lh7BorA5+EIAr+hczq0Nfs/WEhvR9w+gd9NhG+gNXkVyT/6Vz4z
	 niQgDuxLYMbLt57bd/7tP5hAI0uUq93HW5bo5kGYBbsVzhhWAyiDkMlxQ09jY7nvYMW3f
	 oriIbnd4xJj8cAnB79lTTCqTY/2LrLjsUKHMP7KNwLHvp8ECrghMGv3yFQftuSGZGMPc6
	 k88IT404sKcV5fZ00JqDLXzxg//YooefVN16W/evNP4SF6nXsXj8I2rP+gy8gW7POxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xUI4R55R;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7A8606A324
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7A8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xUI4R55R
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4550629a12.2
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273155; x=1798877955; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
        b=xUI4R55RcLiSUFMsPWai7U10GEc7vUohAauyC0hpINReKhvBb1WCwDj3me5g+2aydy
         mdGA+RhMMEZHFcV5PD+dR5GQiaMtHiBmXAxXk/vUTPFx4iOoT7uwAtAd849mqnkl9N8k
         6LOKWnPp8/1YKOeOzQ09gdoxN4cq8BuE/AyRSUUtn6MctTF2zmKxaYafAHXCcDspW53p
         EUtOVJi005yv3tIEECGyA/1izQF2zEZOV23/xdtsRyB0JKmA69M6w6R3+Fwhh4QKc1Fu
         MpEuR+9EtxBxCdaQFp4LSLqfHiR5Diu2uevlD8JonPMPHGbc6Ee299MCoNG30XpFyYfV
         YUXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273155; x=1798877955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
        b=z8sG3aIQr57EaSaE+JTYhrnKx0njs2+6W/V6hoS6LSfhDkDn+OT4zCh9FN6MHeuA7m
         Cs0FStb8wXX6TT3bPY9T0BCxxJVsjCWGhSCKXKnUrz6X/Jn/GjDhTRbgtkXktn8T9pA8
         COpr5SQhQemikQC/qArOH6rNy0h9DdbZYGKadahYoEOH++sqmh5QzgYWyesNb2V3KPiP
         UCQ416+Rh2lXvjCGm8Dp3vJpvpGJJaD8oGmM9HKdkwbrx1f6Xia+GaaEGCGHRCGo9hMw
         /rAt+H1+qvFeQZ9/m5fkCX3lCQY7T0HsgE5Cw6j3Ro+kt9F+srrg6iRzFnT/BRrZ0wLx
         Kwaw==
X-Forwarded-Encrypted: i=1; AL+hErEEDvSiK/ZulpTBnvsAwTB6ZBjlptA4ATz4cwkhkLoycUv2XVMf5PQhBDHEO+80o1s3up+0xorHLTOG@lists.linux.dev
X-Gm-Message-State: AB4q+uEHdDlliJUxIYN42xlixuayv1rXgHPuWm5AsMdhFzIpf6v3Gi/W
	LttxlhGNkiC9AsQLWw3K9KToJcWyNC4s49fE+hXIeSyW0GHe82M10m7fYC2ki0eIaXM=
X-Gm-Gg: AZFdTZcNpHCsKMOsFV0zY/qJ9KwyWJ+8SCylXRkXXyfRGAZswT/oi2W8rrjJeHHLepK
	b/9/9eKtDQ72mQ6E2HpAw6gXd8gWQYz9ZSnYxkUc+GggnIIQA8pmZtx1UzdMDAhh2hyqpw5MibR
	xEkqXK07IODdTf+TdYTFlHRsyqfBGn1/HQKFMGtFU8YyOeJ0DOUfhuOPwJhBPgoxwViUcFfC8xx
	KOEA6Vnymnk/EIixwtYGATTWHye7fR1jeuGeYUsilVsiynK601v5GmIgpzOOOfVzlqYd5Vkfd18
	vBX1HjV63eLJh9h1e3F0NXoQFNsZEay8VOg113MEbeEi73bUfIygV/Ld6JBn5ZLp1Y7zC4Cjmnp
	I9YtTG5TgtiYBt2Zp/byJzfgW7Zdip2vVRsD4WZ80M8RyXOZDMGk9BQ/oCVAOwQV/W618OA2jOV
	FJME0XxQ+8Flz/sBeo7STKfHOkJJtZO+mxxTT5SoC+Dayp44wwgXVOVMIv9MDQiMe7ZNmw2fOiR
	5CHB/7KA2WwmNrXzWsacvhnptq3BFxx66HbLAicNC8u+/W/QnpHtjW5rHvWd14mK7MrbGVKDtcr
	ugiloZj27nziSAYLwlSia0Dlm2dxCa/TLi9GxuliStnTvtyKTniPFYwF/gJ9Wm+8y4V3ZHXetK/
	Z+yTD0Zt/G6WRwAXnoIlRnJuC9tqWuGhPPL2P8Sc=
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id 4fb4d7f45d1cf-6d378fb1ed3mr5560664a12.2.1798273154965;
        Sat, 26 Dec 2026 00:19:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:13 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:01 +0000
Subject: [PATCH 03/15] scsi: ufs: core: mask MCQ IAG interrupt with quirk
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
Message-Id: <20261226-blazer-ufs-v1-3-b40144510d55@linaro.org>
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

ufshcd_mcq_make_queues_operational() masks only MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, leaving MCQ_IAG_EVENT_STATUS
enabled on the legacy UFSHCI interrupt line.

Commit 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events") added
MCQ_IAG_EVENT_STATUS to UFSHCD_ENABLE_MCQ_INTRS without updating the
UFSHCD_QUIRK_MCQ_BROKEN_INTR mask. Because ufshcd_config_mcq() calls
ufshcd_mcq_make_queues_operational() after vops->config_esi(), hosts
that route completions to dedicated per-queue wired IAG interrupts have
IAGES re-enabled on the main interrupt line, causing duplicate handling
on both lines.

Mask MCQ_IAG_EVENT_STATUS alongside MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, and update the quirk comment.

Fixes: 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 include/ufs/ufshcd.h       | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 5d3b30a30b6d..0cabb07a1259 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -384,7 +384,7 @@ void ufshcd_mcq_make_queues_operational(struct ufs_hba *hba)
 	/* Enable required interrupts */
 	intrs = UFSHCD_ENABLE_MCQ_INTRS;
 	if (hba->quirks & UFSHCD_QUIRK_MCQ_BROKEN_INTR)
-		intrs &= ~MCQ_CQ_EVENT_STATUS;
+		intrs &= ~(MCQ_CQ_EVENT_STATUS | MCQ_IAG_EVENT_STATUS);
 	ufshcd_enable_intr(hba, intrs);
 
 	for (i = 0; i < hba->nr_hw_queues; i++) {
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index fda437491eaa..c0f99c08e072 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -764,8 +764,9 @@ enum ufshcd_quirks {
 
 	/*
 	 * Some host raises interrupt (per queue) in addition to
-	 * CQES (traditional) when ESI is disabled.
-	 * Enable this quirk will disable CQES and use per queue interrupt.
+	 * CQES/IAGES (traditional) when ESI is disabled.
+	 * Enabling this quirk disables CQES and IAGES and uses per-queue
+	 * interrupts.
 	 */
 	UFSHCD_QUIRK_MCQ_BROKEN_INTR			= 1 << 20,
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

