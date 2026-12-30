Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627402;
	b=ftIS9Z736SEEI4oQQLAefAtBtqAzfSA8V+zpmx4HpcfwltZum/I3s0QPynMXpW7l42cW
	 /IEOj3B77xY0Is+83j4GhVwTc4nMzFOW1mSMD77wgmzDA0SlOIjQ8zzEHJb8/GvcmJbs0
	 AjCTmwqjLsDvQtfANpo/CWyNWliFA3O3O7egjnkJtmZdoRoWXGDJhSbzOPz12n8iyGLBv
	 W60texKXLefE5PN8bjwFpL80uGdsWoJGPihEpYpl0+F0DMt3y/EsFyorzLY54GsDqhoBs
	 /nfSjWMAZEzsUVnhwO3ZtB8LHkvX6QGA/Gn2PI1i/DLQVKsBx8bAw1gMWzmnM5PaGng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
	b=O7f2tUb7B8aHGWxcRDpvJhTzf+tn1gQ6JHz20NSJapKljNsSkedMeSoXXKZG91pqb2qE
	 2HMCBw/oaM1vjurMP/MNXN8Qk7Qo3Rx+7iN6bxBzi+UYm2CrI1rHVx3iewVqiHVmdVSqC
	 NQRSYLkW79oDAxIcC9OyCc5AgdofQg76LGAP7f04ZP/TosivSV44IuPvKHAvUyeDBe2yu
	 vCN275KF732icqjX8uu3rvjJh+rqIzQ3qh0WNgmUJufjr3CPaor1H54c+qcY7N/xH1kkT
	 MYs5EJhecKGx4z5sfb/Qoj+3Wg4PbKutEnmms0eTc5E3UYeYvlKzJeTa3bTIUxPzI5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BVsoopab;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658BF606A69F
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658BF606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BVsoopab
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5a82078eb6so153398666b.2
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627400; x=1799232200; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=BVsoopab4JRKWgmSmYagRpvMEs0VgjqwFT9gjEIShAsV/rz3mE1CjbZoLCpri2HLQ0
         Uc6whYpXoBkp5zr/LDfQmQuMOvaOfa+T4bGivNZZ+jwGsf2fUBhwHsgIydjcCG8yUZJU
         nn97Kt9ZgMd1icBx9Y7ueSZrekoLkYSgddFYk5Lm1U5MF9dzkq4zeBf/BTYMHrXJsJ12
         wxPo+bz0jTu42ECQo/wf2dXcS13ptOg/mmovIZEgNn+rEaUiA9/apI9BVBGHcRw7913Y
         aXo0bMxKI7RKjHidKVecytYSlSqMCcWqJU2Y9IOqBfYILIifpuQSjBXABz0n2+te0qRa
         8+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627400; x=1799232200;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=AsnTvuMIB2/B+hhVNWz4cohWEMcrMjiAd7WwQwTa2mBD+xQ/5KoOSRCQLvxVYs+5Yd
         r2Wfn9zMoEm5eAKUjiHD/MjRFkeamEv64oXGBJJyjCa+iIeB1CB1/WIRftx/NSZssUQI
         3dFBT/aMmf5ttHwWYzOqlUo4XQWtVpMsApzzSHoAv20fU/6YgH6uSbQDh0zZSruJF82I
         iE/nn9Ql1xLMCdt2s5J96grrKj7t5UpGYfnC9B7ocFBIqVhvSPINk68jV9RsBxusodn2
         72+4vgWU45KzzBgPi1Geypc/it1B7Ou237JUE8uB5zSE+uJ3OVGac2GK43J9W1hhDp23
         nngw==
X-Forwarded-Encrypted: i=1; AL+hErGVDuy5xOdEaWNqaUHjZ9PcM3G2iI3cv3kK5cS95wFOF1jyTsKSTX4LbsrWh8jcWze6LoflEIBTut+E@lists.linux.dev
X-Gm-Message-State: AB4q+uEv/4iXok1H9i1o9bMqnpRk7QE6NGSRUrzlAKyFotaeLc1oOZjX
	JhYA2JhM+ZGANtzbw2DS5YL4kRE6eVpJXFVYOQHulVsgi4V710N/GAhhb6huVdQCj64=
X-Gm-Gg: AZFdTZckjuPdbMm52qkpaUsq/dO7KQiPnvlEROaXdcGEqtDt5TF2M8wYjhv0X6ztD1c
	QEfgSi7tR8r7bkfiaQ4H2mo5qREAPrRYOeBVO2ViuFHCftTugMbTIa7BohYz3yCs5bRDY+WpyBb
	DnH4iXxEA5rgSHuqNCxoSqBPZlWUgD3SS4vH0jPlxVxUfKnmRyH92GXsY0jKxgxxNBA6X0yj/kt
	EGSeQZM8gGr+O6Qx3zkbgRt79OZzR9frQkrqBHPc6YBNPRxJp9JjfR4S9899H2daO2TVlDm/40A
	kmiky76Inyu3YyKqEZp9/5GGJ/xlUQL5UylFSgY7Ji18Z9brpNUF3AcBRZfKIoas8Hmk8dx5xwk
	8167LpgW5dP1c2s4d17mJ/2CWhDY3AVCl/O6JnhmDJfcCgZMl10rfd4MEQHQjtB9UjKsxpdwXcM
	FRJYOGX0zLXr14kzr0NbT8ME+ShVPKvDpA71cBHU+CFl+qCUnP43GaX3Vzvhrg53v3ra4eV+qGl
	iKujzJPS31LY5CruW4HBsjZcOng9KD179xxh8mrL0p1Pz7i5qCC9HFZuO+YwWHZt/6VoFTzMFHc
	ntcx3jG9iA6MwTjZH2aTi4GjMqZDyAtfBM8SI7e14gP3mAh2QKSgt21u2XISxfkO6CBFSEATDL5
	EDzSKi5CozoRyj0bHduEbLUrEr9zhS066/ZC2ZiY=
X-Received: by 2002:a17:907:3f28:b0:c59:6a25:f94 with SMTP id a640c23a62f3a-c59ea7f8814mr1590206566b.13.1798627399834;
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:15 +0000
Subject: [PATCH v2 10/15] scsi: ufs: dwc: export CPort connection setup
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
Message-Id: <20261230-blazer-ufs-v2-10-e7a333deffb9@linaro.org>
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

ufshcd_dwc_connection_setup() is currently static, so external glue
drivers can only reach it through ufshcd_dwc_link_startup_notify().
ufshcd_dwc_connection_setup() also hardcodes an invalid host N_DeviceID
(0) while setting the device's T_PeerDeviceID to 1, the device's own
N_DeviceID.

The upcoming Google Tensor G5 UFS glue driver runs the DesignWare UFS
4.0 host controller with a valid host N_DeviceID (0) and the device's
T_PeerDeviceID set to the host's ID (0). Without direct access to
ufshcd_dwc_connection_setup(), that driver would have to duplicate the
CPort attribute setup.

Export ufshcd_dwc_connection_setup() and parameterize local
N_DEVICEID_VALID and peer T_PEERDEVICEID. Update the existing caller to
keep programming the same attributes as before.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufshcd-dwc.c | 54 +++++++++++++++++++++++++------------------
 drivers/ufs/host/ufshcd-dwc.h |  1 +
 2 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index fa6ef641e4c1..26c66da3a076 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -125,9 +125,29 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 	return 1;
 }
 
+static int ufshcd_dwc_setup_cport(struct ufs_hba *hba, u8 peer,
+				  u32 dev_id, u32 dev_id_valid, u32 peer_dev_id)
+{
+	const struct ufshcd_dme_attr_val attrs[] = {
+		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, peer },
+		{ UIC_ARG_MIB(N_DEVICEID), dev_id, peer },
+		{ UIC_ARG_MIB(N_DEVICEID_VALID), dev_id_valid, peer },
+		{ UIC_ARG_MIB(T_PEERDEVICEID), peer_dev_id, peer },
+		{ UIC_ARG_MIB(T_PEERCPORTID), 0, peer },
+		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, peer },
+		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, peer },
+		{ UIC_ARG_MIB(T_CPORTMODE), 1, peer },
+		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, peer },
+	};
+
+	return ufshcd_dwc_dme_set_attrs(hba, attrs, ARRAY_SIZE(attrs));
+}
+
 /**
  * ufshcd_dwc_connection_setup() - configure unipro attributes.
  * @hba: pointer to drivers private data
+ * @host_id_valid: mark local N_DeviceID valid and set peer T_PeerDeviceID to
+ *                 the host's N_DeviceID (0) instead of the device's (1)
  *
  * This function configures both the local side (host) and the peer side
  * (device) unipro attributes to establish the connection to application/
@@ -138,31 +158,19 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
  *
  * Return: 0 on success non-zero value on failure.
  */
-static int ufshcd_dwc_connection_setup(struct ufs_hba *hba)
+int ufshcd_dwc_connection_setup(struct ufs_hba *hba, bool host_id_valid)
 {
-	static const struct ufshcd_dme_attr_val setup_attrs[] = {
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(N_DEVICEID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(N_DEVICEID_VALID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_PEERDEVICEID), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_PEERCPORTID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CPORTMODE), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, DME_PEER },
-		{ UIC_ARG_MIB(N_DEVICEID), 1, DME_PEER },
-		{ UIC_ARG_MIB(N_DEVICEID_VALID), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_PEERDEVICEID), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_PEERCPORTID), 0, DME_PEER },
-		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, DME_PEER },
-		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, DME_PEER },
-		{ UIC_ARG_MIB(T_CPORTMODE), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, DME_PEER }
-	};
+	int ret;
+
+	ret = ufshcd_dwc_setup_cport(hba, DME_LOCAL,
+				     0, host_id_valid ? 1 : 0, 1);
+	if (ret)
+		return ret;
 
-	return ufshcd_dwc_dme_set_attrs(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
+	return ufshcd_dwc_setup_cport(hba, DME_PEER,
+				      1, 1, host_id_valid ? 0 : 1);
 }
+EXPORT_SYMBOL_GPL(ufshcd_dwc_connection_setup);
 
 /**
  * ufshcd_dwc_link_startup_notify() - program clock divider.
@@ -191,7 +199,7 @@ int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 			goto out;
 		}
 
-		err = ufshcd_dwc_connection_setup(hba);
+		err = ufshcd_dwc_connection_setup(hba, false);
 		if (err)
 			dev_err(hba->dev, "Connection setup failed (%d)\n",
 									err);
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 708206814900..7d45660d051c 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -82,6 +82,7 @@ struct ufs_dwc_phy_pair_data {
 	u32 value;
 };
 
+int ufshcd_dwc_connection_setup(struct ufs_hba *hba, bool host_id_valid);
 int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 					enum ufs_notify_change_status status);
 int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog

