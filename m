Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273160;
	b=xwdUxLZKMA+p9gE688U4AzdnkxcCjkfjxVoA9fynFsCjZaQtkQAPUX5jiuaNkVqebZwB
	 V+DUNaY3PO8hVwR6ySrzD1Eg06DA7uo/LHT3KVIkfZc2D1BDR9dOeW1exIKDMjmoGM/RY
	 +NJt/rk9rs3imTx03nuiloesuGVgH1TNaVW/ORwx7x68r8U0Gn4nVRaZ4Lg6ANOa0M+Sm
	 rt3yIiZVZFRMZWPnY3WTbnKWe1XcJgeZQt+xHN8Sj1kw85KLfdqVVmaYgec0/YW7iIPYi
	 zlvD8Icm+ei/1WBLeQ72Q2uuQotF4OpH18OuZKE72LhMhTUwJfOjTHU/6iacmfvYlBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=chpAaw6n1nusJ3MaLSMGg2HZpKJkbExqdnHT9INaq4Q=;
	b=eBTGQogAlk6D/LULuYCcg0B7zaPQvPBpxUiD5WzWcHgx5FuKLqBrc0GM0T6D1hUxtet6
	 +LYILOJB6HkNm3Dsmmc6wQxv5ApSqJeFfJOltpqnXgFWTa0aE2esjVusZQuLKnF1bvzUl
	 cmRg13qifD8O9gbD/8ZnBdmHMt++JALwU2fqfINU37JHyCmv2jvqggcIgIibAsPKckt7q
	 WvAitK6Fd10tcsaM//ioiSRXj5fa15X8PEUnJmDIa35fJA707WAnPGb8BeoNv+odRA733
	 ibrPWKzbeUmVKeqoOK27PkZrgxamu3ioIDO3cEs/UkFSysrBnVXB5VAdKRD1/EKSviA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f4gL3IrK;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2810F606A32D
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2810F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f4gL3IrK
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so5510701a12.2
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273158; x=1798877958; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chpAaw6n1nusJ3MaLSMGg2HZpKJkbExqdnHT9INaq4Q=;
        b=f4gL3IrKM2vKLxC/ygX39y5OOK4aZZlaNZ6zqLgVb1UgcA0FFuomFXwEkVewOPnBPB
         L7A2pT1wflrUi1s5CgXBG0/icqR81eCEIpYphbfPCjQOOdFBOzGkOSMoZLD/xMm/j456
         WhMuwnV52KTisNfNVH0lT+550sYsE8TCmuVXtLbABf3nAR4EgkHNkTYYpyRtQn9jVN16
         sLAVpxhDYQP5ncRU7lA+1dFhJpzeIH3+4zP5MJeqQIj5P6LD0tKc+Jf5eKsE8ek+Z6Rz
         aEtLf2Vk3+Vt+W8mcILnr5YxjKWkvXUlC7jPfyhcrnA1faPnv8ARB731jO668is1O5JH
         d1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273158; x=1798877958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chpAaw6n1nusJ3MaLSMGg2HZpKJkbExqdnHT9INaq4Q=;
        b=Mb0G+24omH6aisa1Yqz1FTvswcr3sMd7kitHVQ+jSe9/gACcxZ6Hc0uH3PD+p4RjKT
         qtcW/DWNlKYa2nJCakUoDIHInv9GryGamRi98qcImw6+ygkfRyaruuN+0u5NemAckdJ/
         OxuEfp1SQBX2c1fK14O9+YlfuOEWFCojgisKvZ6X/zRWw6/9yr3B0Wdjl6PQSpi6FwR4
         EJxszHJWe0w9QqHDqPPwGrjDhGgfFSNXanXxXVyrYXctT3b2V3XFMI1PW9KccbiO+3N+
         Man5uSWK4YsSavM/QbE9oWzUApiQ/H1FwSZrX8uxO3zXhqtypV2oS4JFMQDDucS5Zi5k
         PcqQ==
X-Forwarded-Encrypted: i=1; AL+hErEc9Aw5TkZX5mRIoKbMv1Yr/Pkhg/IXEhuHCKOlJVUQKxVaw64iRNyfqoqwdIPjczbyQTVlHUCHhhfF@lists.linux.dev
X-Gm-Message-State: AB4q+uHdzG2z5RXOXIpxzY6t3zpK10Si6H3Rdck0UzxU04ax2bV4Rh2D
	DCLaoXkj+iUm86MIAab4lcMVvgzMl4yhvZ4FbXni0x0fdlYWGUZ8E6MGYkdPnTut3EY=
X-Gm-Gg: AZFdTZdjf+jswA6S00SWtoX4rmK91UmNnXoV2cKNU7fM46/VOkUt/9mqWOGJ47T+BG2
	qOXlHeyeW8PdG1ABbtSQcH8b7H6uQG7WB00Mm9QpVDXlfJPNfrdHWwdvDBIx/9oNkfqsK3Wir9k
	n+Ms2w8NB1n/qUe1GiBnvR5kmOW3ol7MktJojOEyVX0AT1IVdKAH2y+H75vpHRx+a4LiNUIdoPN
	BNv4V+7qV5C4u6Y4ME/TJVNEDJR0ANR7jO+F9pQdbnTq9Emqt+WQE48PeNzDRx9CiuoE9ZpZmy9
	LQj0uFCVGDS8NqDekE/r9jIv1JqZAhM+hXylgEFFBpLUXzHPx6xbcYOBKndnn1khHFXIms0n2uB
	WQFK1tKUJmRumenEtxfAFR8M6WG/jUDlqh4XFTMBsYYwf4jPRWVLHVLWXgq5FXDldN0e+RsMNyd
	VVKUl0f0ZfTyay6cPROqSaUgNxaTovLyFE2owIMkGPUrnTPqQCmoXN+Bm21OMwIZJ+gRCrs2bRu
	zEMB88cpYsyPWRb+oxmrRBMBmo0/xCyBN31i6kk8cTFaVGGGsPRm6bOq8Ik3VyPk7rRSeyc6s2U
	oDbDYD7tzKaRNjEvFbC1ydigq/DVVaAOMW8Ia4mHbjo9IOfGJ+Yt38AbN/v9t9EpZXjrtcclh29
	NEe/0ei6XpwhMpTMGQPCaLfEMXSA38TRT/S9sOV4=
X-Received: by 2002:a05:6402:c4c5:20b0:6c3:5e28:16c0 with SMTP id 4fb4d7f45d1cf-6d2fcc6199cmr4814659a12.1.1798273158566;
        Sat, 26 Dec 2026 00:19:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:03 +0000
Subject: [PATCH 05/15] scsi: ufs: core: allow more host quirks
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
Message-Id: <20261226-blazer-ufs-v1-5-b40144510d55@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.15.2

enum ufshcd_quirks currently uses 27 of the 32 bits in
struct ufs_hba::quirks (reaching bit 28, with only bits 14, 17, and
29-31 free), so adding three more host quirks reaches bit 31 and leaves
only two unused bits.

Convert enum ufshcd_quirks entries from 1 << N to BIT_ULL(N), widen
struct ufs_hba::quirks along with the quirk masks in ufs-exynos and
ufs-qcom to u64, and update the dev_err() format string in
ufshcd_print_host_state() to match.

Making this core change now avoids having to widen the bitmask once the
remaining two bits are used as well.

Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-samsung-soc@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c     |  2 +-
 drivers/ufs/host/ufs-exynos.h |  2 +-
 drivers/ufs/host/ufs-qcom.h   |  2 +-
 include/ufs/ufshcd.h          | 57 ++++++++++++++++++++++---------------------
 4 files changed, 32 insertions(+), 31 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 76bfd0e8f3a0..81bdc7f66f57 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -694,7 +694,7 @@ static void ufshcd_print_host_state(struct ufs_hba *hba)
 		hba->eh_flags, hba->req_abort_count);
 	dev_err(hba->dev, "hba->ufs_version=0x%x, Host capabilities=0x%x, caps=0x%x\n",
 		hba->ufs_version, hba->capabilities, hba->caps);
-	dev_err(hba->dev, "quirks=0x%x, dev. quirks=0x%x\n", hba->quirks,
+	dev_err(hba->dev, "quirks=0x%llx, dev. quirks=0x%x\n", hba->quirks,
 		hba->dev_quirks);
 	if (sdev_ufs)
 		dev_err(hba->dev, "UFS dev info: %.8s %.16s rev %.4s\n",
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index abe7e472759e..2e2c2b435c52 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -179,7 +179,7 @@ struct exynos_ufs_uic_attr {
 struct exynos_ufs_drv_data {
 	const struct ufs_hba_variant_ops *vops;
 	struct exynos_ufs_uic_attr *uic_attr;
-	unsigned int quirks;
+	u64 quirks;
 	unsigned int opts;
 	u32 iocc_mask;
 	/* SoC's specific operations */
diff --git a/drivers/ufs/host/ufs-qcom.h b/drivers/ufs/host/ufs-qcom.h
index d2647695abe3..b8e663c2a4cd 100644
--- a/drivers/ufs/host/ufs-qcom.h
+++ b/drivers/ufs/host/ufs-qcom.h
@@ -368,7 +368,7 @@ struct ufs_qcom_host {
 };
 
 struct ufs_qcom_drvdata {
-	enum ufshcd_quirks quirks;
+	u64 quirks;
 	bool no_phy_retention;
 	const struct ufs_hba_variant_ops *vops;
 };
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 41431b4c690e..b5327dc1d021 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -13,6 +13,7 @@
 #define _UFSHCD_H
 
 #include <linux/bitfield.h>
+#include <linux/bits.h>
 #include <linux/blk-crypto-profile.h>
 #include <linux/blk-mq.h>
 #include <linux/devfreq.h>
@@ -653,13 +654,13 @@ enum ufshcd_pmc_policy {
 
 enum ufshcd_quirks {
 	/* Interrupt aggregation support is broken */
-	UFSHCD_QUIRK_BROKEN_INTR_AGGR			= 1 << 0,
+	UFSHCD_QUIRK_BROKEN_INTR_AGGR			= BIT_ULL(0),
 
 	/*
 	 * delay before each dme command is required as the unipro
 	 * layer has shown instabilities
 	 */
-	UFSHCD_QUIRK_DELAY_BEFORE_DME_CMDS		= 1 << 1,
+	UFSHCD_QUIRK_DELAY_BEFORE_DME_CMDS		= BIT_ULL(1),
 
 	/*
 	 * If UFS host controller is having issue in processing LCC (Line
@@ -668,21 +669,21 @@ enum ufshcd_quirks {
 	 * the LCC transmission on UFS device (by clearing TX_LCC_ENABLE
 	 * attribute of device to 0).
 	 */
-	UFSHCD_QUIRK_BROKEN_LCC				= 1 << 2,
+	UFSHCD_QUIRK_BROKEN_LCC				= BIT_ULL(2),
 
 	/*
 	 * The attribute PA_RXHSUNTERMCAP specifies whether or not the
 	 * inbound Link supports unterminated line in HS mode. Setting this
 	 * attribute to 1 fixes moving to HS gear.
 	 */
-	UFSHCD_QUIRK_BROKEN_PA_RXHSUNTERMCAP		= 1 << 3,
+	UFSHCD_QUIRK_BROKEN_PA_RXHSUNTERMCAP		= BIT_ULL(3),
 
 	/*
 	 * This quirk needs to be enabled if the host controller only allows
 	 * accessing the peer dme attributes in AUTO mode (FAST AUTO or
 	 * SLOW AUTO).
 	 */
-	UFSHCD_QUIRK_DME_PEER_ACCESS_AUTO_MODE		= 1 << 4,
+	UFSHCD_QUIRK_DME_PEER_ACCESS_AUTO_MODE		= BIT_ULL(4),
 
 	/*
 	 * This quirk needs to be enabled if the host controller doesn't
@@ -690,77 +691,77 @@ enum ufshcd_quirks {
 	 * is enabled, standard UFS host driver will call the vendor specific
 	 * ops (get_ufs_hci_version) to get the correct version.
 	 */
-	UFSHCD_QUIRK_BROKEN_UFS_HCI_VERSION		= 1 << 5,
+	UFSHCD_QUIRK_BROKEN_UFS_HCI_VERSION		= BIT_ULL(5),
 
 	/*
 	 * Clear handling for transfer/task request list is just opposite.
 	 */
-	UFSHCI_QUIRK_BROKEN_REQ_LIST_CLR		= 1 << 6,
+	UFSHCI_QUIRK_BROKEN_REQ_LIST_CLR		= BIT_ULL(6),
 
 	/*
 	 * This quirk needs to be enabled if host controller doesn't allow
 	 * that the interrupt aggregation timer and counter are reset by s/w.
 	 */
-	UFSHCI_QUIRK_SKIP_RESET_INTR_AGGR		= 1 << 7,
+	UFSHCI_QUIRK_SKIP_RESET_INTR_AGGR		= BIT_ULL(7),
 
 	/*
 	 * This quirks needs to be enabled if host controller cannot be
 	 * enabled via HCE register.
 	 */
-	UFSHCI_QUIRK_BROKEN_HCE				= 1 << 8,
+	UFSHCI_QUIRK_BROKEN_HCE				= BIT_ULL(8),
 
 	/*
 	 * This quirk needs to be enabled if the host controller regards
 	 * resolution of the values of PRDTO and PRDTL in UTRD as byte.
 	 */
-	UFSHCD_QUIRK_PRDT_BYTE_GRAN			= 1 << 9,
+	UFSHCD_QUIRK_PRDT_BYTE_GRAN			= BIT_ULL(9),
 
 	/*
 	 * This quirk needs to be enabled if the host controller reports
 	 * OCS FATAL ERROR with device error through sense data
 	 */
-	UFSHCD_QUIRK_BROKEN_OCS_FATAL_ERROR		= 1 << 10,
+	UFSHCD_QUIRK_BROKEN_OCS_FATAL_ERROR		= BIT_ULL(10),
 
 	/*
 	 * This quirk needs to be enabled if the host controller has
 	 * auto-hibernate capability but it doesn't work.
 	 */
-	UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8		= 1 << 11,
+	UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8		= BIT_ULL(11),
 
 	/*
 	 * This quirk needs to disable manual flush for write booster
 	 */
-	UFSHCI_QUIRK_SKIP_MANUAL_WB_FLUSH_CTRL		= 1 << 12,
+	UFSHCI_QUIRK_SKIP_MANUAL_WB_FLUSH_CTRL		= BIT_ULL(12),
 
 	/*
 	 * This quirk needs to disable unipro timeout values
 	 * before power mode change
 	 */
-	UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING = 1 << 13,
+	UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING	= BIT_ULL(13),
 
 	/*
 	 * This quirk needs to be enabled if the host controller does not
 	 * support UIC command
 	 */
-	UFSHCD_QUIRK_BROKEN_UIC_CMD			= 1 << 15,
+	UFSHCD_QUIRK_BROKEN_UIC_CMD			= BIT_ULL(15),
 
 	/*
 	 * This quirk needs to be enabled if the host controller cannot
 	 * support physical host configuration.
 	 */
-	UFSHCD_QUIRK_SKIP_PH_CONFIGURATION		= 1 << 16,
+	UFSHCD_QUIRK_SKIP_PH_CONFIGURATION		= BIT_ULL(16),
 
 	/*
 	 * This quirk needs to be enabled if the host controller has
 	 * auto-hibernate capability but it's FASTAUTO only.
 	 */
-	UFSHCD_QUIRK_HIBERN_FASTAUTO			= 1 << 18,
+	UFSHCD_QUIRK_HIBERN_FASTAUTO			= BIT_ULL(18),
 
 	/*
 	 * This quirk needs to be enabled if the host controller needs
 	 * to reinit the device after switching to maximum gear.
 	 */
-	UFSHCD_QUIRK_REINIT_AFTER_MAX_GEAR_SWITCH       = 1 << 19,
+	UFSHCD_QUIRK_REINIT_AFTER_MAX_GEAR_SWITCH	= BIT_ULL(19),
 
 	/*
 	 * Some host raises interrupt (per queue) in addition to
@@ -768,13 +769,13 @@ enum ufshcd_quirks {
 	 * Enabling this quirk disables CQES and IAGES and uses per-queue
 	 * interrupts.
 	 */
-	UFSHCD_QUIRK_MCQ_BROKEN_INTR			= 1 << 20,
+	UFSHCD_QUIRK_MCQ_BROKEN_INTR			= BIT_ULL(20),
 
 	/*
 	 * Some host does not implement SQ Run Time Command (SQRTC) register
 	 * thus need this quirk to skip related flow.
 	 */
-	UFSHCD_QUIRK_MCQ_BROKEN_RTC			= 1 << 21,
+	UFSHCD_QUIRK_MCQ_BROKEN_RTC			= BIT_ULL(21),
 
 	/*
 	 * This quirk needs to be enabled if the host controller supports inline
@@ -783,14 +784,14 @@ enum ufshcd_quirks {
 	 * enabled, the standard code won't initialize the blk_crypto_profile;
 	 * ufs_hba_variant_ops::init() must do it instead.
 	 */
-	UFSHCD_QUIRK_CUSTOM_CRYPTO_PROFILE		= 1 << 22,
+	UFSHCD_QUIRK_CUSTOM_CRYPTO_PROFILE		= BIT_ULL(22),
 
 	/*
 	 * This quirk needs to be enabled if the host controller supports inline
 	 * encryption but does not support the CRYPTO_GENERAL_ENABLE bit, i.e.
 	 * host controller initialization fails if that bit is set.
 	 */
-	UFSHCD_QUIRK_BROKEN_CRYPTO_ENABLE		= 1 << 23,
+	UFSHCD_QUIRK_BROKEN_CRYPTO_ENABLE		= BIT_ULL(23),
 
 	/*
 	 * This quirk needs to be enabled if the host controller driver copies
@@ -798,7 +799,7 @@ enum ufshcd_quirks {
 	 * and therefore the PRDT should be zeroized after each request (as per
 	 * the standard best practice for managing keys).
 	 */
-	UFSHCD_QUIRK_KEYS_IN_PRDT			= 1 << 24,
+	UFSHCD_QUIRK_KEYS_IN_PRDT			= BIT_ULL(24),
 
 	/*
 	 * This quirk indicates that the controller reports the value 1 (not
@@ -806,27 +807,27 @@ enum ufshcd_quirks {
 	 * Controller Capabilities register although it supports the legacy
 	 * single doorbell mode.
 	 */
-	UFSHCD_QUIRK_BROKEN_LSDBS_CAP			= 1 << 25,
+	UFSHCD_QUIRK_BROKEN_LSDBS_CAP			= BIT_ULL(25),
 
 	/*
 	 * This quirk indicates that DME_LINKSTARTUP should not be issued a 2nd
 	 * time (refer link_startup_again) after the 1st time was successful,
 	 * because it causes link startup to become unreliable.
 	 */
-	UFSHCD_QUIRK_PERFORM_LINK_STARTUP_ONCE		= 1 << 26,
+	UFSHCD_QUIRK_PERFORM_LINK_STARTUP_ONCE		= BIT_ULL(26),
 
 	/*
 	 * On some platforms, the VCC regulator has a slow ramp-up time. Add a
 	 * delay after enabling VCC to ensure it's stable.
 	 */
-	UFSHCD_QUIRK_VCC_ON_DELAY			= 1 << 27,
+	UFSHCD_QUIRK_VCC_ON_DELAY			= BIT_ULL(27),
 
 	/*
 	 * This quirk indicates that Host supports TX Equalization Training
 	 * (EQTR) using Adapt L0L1L2L3 length which is larger than what is
 	 * allowed by M-PHY spec ver 6.0.
 	 */
-	UFSHCD_QUIRK_EXTENDED_TX_EQTR_ADAPT_LENGTH_L0L1L2L3	= 1 << 28,
+	UFSHCD_QUIRK_EXTENDED_TX_EQTR_ADAPT_LENGTH_L0L1L2L3	= BIT_ULL(28),
 };
 
 enum ufshcd_caps {
@@ -1171,7 +1172,7 @@ struct ufs_hba {
 	bool is_irq_enabled;
 	enum ufs_ref_clk_freq dev_ref_clk_freq;
 
-	unsigned int quirks;	/* Deviations from standard UFSHCI spec. */
+	u64 quirks;	/* Deviations from standard UFSHCI spec. */
 
 	/* Device deviations from standard UFS device spec. */
 	unsigned int dev_quirks;

-- 
2.98.0.rc2.307.g244b56dba8-goog

