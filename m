Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627398;
	b=or5G538TwoN3GBPRyXTDb35IlBJAJyJlqOsC7dF49drjNFyYNFSRZNbGo1AHcXYJR7HG
	 wj7yWhd8JEkGZIhkWd16UjDsgWoUsIsmHcvrEx/0tDNCywTQ77xgM+7ZqX7I0QETj3rfQ
	 L0ej0mFgJw43LNvOmN4T3ebfsQ5kpoeFZq6NGnKXfirSHkqVD1MYHNJdqRK+eTJokNXFf
	 k9FIutobT6xv1zKB7iVpYQEJc6yVUOKH69qfYnuclAcviVgfhWUcibcf3ZmPDDbS65acz
	 Lree7oXXRnS1JRua/gExqcK+xpWN3/xxrsUSlzG/8LuBNMM783omT29oo70Lge9r8jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
	b=ox6hbEDalf2VSaohjcc3FlmfGMYQQ5E2VgRq9eqrs/huRZdjM9Ldi98Ix04vNWL8Y2HP
	 dHC9lob87M6crVW0eWK75tWJjtE1ISeRKMGu4Q0K/lVOSn87SSzmeMHCjw7YZmM7xmObT
	 9PpP45FSga5XZzAfSCZp4fWjmoYcXGz3KO5qlHnwBVLhvWAT/LNZJEHmCt+BCrxdSab9p
	 4MWcPh3TmrxSfGx/dSaf3Tfm0FXbwddqxL/VDBSa7Sj01JUGc4K1CWPez1ReC0C/pGm7O
	 2PcYUKEW2/b8aiHqT07CwJcnK3x79wXZezes0WQ8480Z0MhJZvv+l0Ci4NmKxwjdpdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LS6nG79r;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093C6606A69C
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093C6606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LS6nG79r
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so897396766b.0
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627396; x=1799232196; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
        b=LS6nG79rB85b4S7NNizDEE2WIc6tyMm7dWm1U3ylDGZA/XV0/WY4xVBWHqrcc4maVZ
         Jz6uGCpAiLfwOULVR7+xYbHHXNzjH5a8iB8s8gaoEV0fNfwQqPZ0LRWEuJjvs4K+zdCN
         Rtil226xUWIit1EUtXb4LFEbLg6auAr10i+FstXBZZRuJlSBpmbRh8lpZiZJldbT3C1r
         vRwqITJJqoF/UVL1gSNFmWp4YdX+p2vTBjikRUcbqhMTl0z5iTQWqxTPGDwJ21EYjbEO
         UtAmliR0MjPy8bWa4r0eCL6h+ph9Qc+i7N87HQGWLjZ0FNKOsvKvFYjKwGBsNGPxSQm7
         3J9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627396; x=1799232196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
        b=F4MmiVGjcuMbXtQeRku/eI0YCOLq66lPowPHUm6cPbY1PMM4X4IO3GIqfFpzMj0OMi
         rmbheyxGRDJ5C9S9fQ3FVjoob95l760YRQySCwuHvPB395URIh0pMe2K1EsIXPf921js
         qUF7DcYws7rCDEtQktIFjA62L8cBfjKz93XoTIQRoRQm1F152xta4/SEE14Xz6Ed+ZOk
         uMz/nF3yQtpXgmn34pRaVqddJXRGVpTux9HlCSEje0pRKvrnRl1Jnp3imYpzvPYHGjIK
         oi2HeSiQ8sw4OC8FrXLQjrpuhGxEYxC63iXNWVjbPcCwlltfnk7Pohv7ifx1bi6YvnM7
         3UxQ==
X-Forwarded-Encrypted: i=1; AL+hErEoTuogwBUt5/rVXs6ZJklqqg2zYX8kie3PD4ipXni5Dp3n8n+oOIg9u4JRjzNz4lOSyVzo9hGNnQJD@lists.linux.dev
X-Gm-Message-State: AB4q+uE4aU61wGM+WSzF8zumK9aLwY27GWnXW114T70MjcZiwmQKvYq/
	eE181DsPrwSEqw+CLhI7cMaIxBdRfFkdjMYgUKys6FG/wqls/HWsBvFi8XyMLm4Yi2M=
X-Gm-Gg: AZFdTZe8Wv4+zKK866luRSF/ItaD1ktK/ZfPUCE/0UGmnzjXtxhiHVeya9ftC2eMlPE
	Msx0cVf3OEvAF4UOsYsvjOYq6z7tAc4eAPBKwpQ2vcTb4uHTqjBhhG9TrTHyYP2eRzG7C808LcG
	M+sDbMdIw9pPcF9HLg7SB9NJ7Pgs7UI5SOjukmCeb2YFjJa9b1ESVsBtiP0RcFW9eP18boUkhww
	o3aGdcJcDp9nglxEIPccDiZerxhkXV6E9fVOIorZQv8zfv66BSSGKfkXDpWqG5h7Pyhx7pve2zh
	m0qiTuWaqLi+/1NUyQjj7nMUP3qC0Xcxzdc+w6EEEYpT2oZPKQf5JJDlPSvqYVCqq/F5PmrkjRB
	XkTIRkpRmCtMUW1+lGMQuReja2GagPGdr+QZjmfQaKwQvGCGH/3Rr+G3VxRUqa8/uAshficZcwP
	ypD0uboVlpM2VUemhPen2/jWh0J7cDiTaLllO2ldXEdo3UHX55iAWwFWqiLgS4KzJWxtenUR0Xl
	Yu9Xoqn6Sx5zmBriJTS2wWMFTpBegDv5eabJpunqQ3b8gjVHXlyLwhh0cErluEW0RSKruc0oru1
	wZKyI5Zv/Ny4JEE9hH0LHuH5jQUUfUgPsk7LfIejluaLrHuU1OtAXnUQ9Dk0fW0uE7HN/BbhWHy
	93SfraMoRs7jT9utUpz2jvJrV6l3DAmB+TNx9wcBK
X-Received: by 2002:a17:907:940f:b0:c58:f229:4522 with SMTP id a640c23a62f3a-c59ea81d0e7mr1553972866b.35.1798627396431;
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:08 +0000
Subject: [PATCH v2 03/15] scsi: ufs: core: mask MCQ IAG interrupt with
 quirk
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
Message-Id: <20261230-blazer-ufs-v2-3-e7a333deffb9@linaro.org>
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
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 include/ufs/ufshcd.h       | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 2b3de774474b..fe203a948bd2 100644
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

