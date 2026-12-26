Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273169;
	b=17J2JXULZUj1sr+1mNkfoZEzz0mYJaYMdqY7zfhR40bu0d//3HdpIQyWpzcChts6ifNQ
	 ANhdOh5Fl0th7sRvU1dWEJ3Bc9JswLdidMAx87jU+JvghRxC/9mh1LKXMW7X314eBfoOU
	 pY6I20YCraQFLyqkTV0X4erOI7NLY3ILlc7FxA7CCFGT1UAbl7QVje60R0kuDd2d7mFPS
	 Zh+dioWoSO9xgD0L3reba4iOQab7Zf12dnMwL2QXzhX8dckwjCouenHql999zUQSDbtiB
	 6FldtQyJG+bmA516ODu/PNzdzrPCpWdiJ78HFoTc6JEt7pzXS1E/wefqdSTZlhrD/Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
	b=Hll72B4SYiB985Ekpv2W5JdSne5LhznXi0SRcUU2hm7TEaaFdwlHLSHWNK3C69iDy2rP
	 BkPclpZHihjgMwodteGfFVkkbUNE0K2skm+P7pXA/g7JECx190F91VRxCBnmMB82oVpU9
	 4Raxu1HIKerdqDy5Lqu8zs2JFMmffgheibIec/feMIWFdQsqGsnX3RxY8Kr5XfExBr/9E
	 27JV2nv5kJ1V5gDjs0rhJv8JZqphXKyWvl2wrcJXRNWzIf4BenpLN/CLYWUWK9kFxXC44
	 te3t9EFo/Y2zKjJBjEKkJd8rS1wcJ56uYm/xjsjbovUbKqtl+YTQaOwoLOGCtbC1s0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ITcAnJA8;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AC0606A323
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AC0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ITcAnJA8
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so5510780a12.2
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273167; x=1798877967; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=ITcAnJA89n1FQfxDOQ/52d2vrPviWjJBj5IJodvZmZg7tNVgOAXGXP71qd2oWqr6Ds
         n03SigMibc2smnE/RbDuYELNMjGsoYeV1nvw8Pv68XOorWmaM8ViLSlkLhlNYd/8fTa2
         kycqNE/qEgBvH52FxCkTRly+RUFAwvPcxzCW8NOth5ANnRAFvuqKmPGl7XT7Oit8h4/Z
         CtP5+w3vU0o1iUT0OEG6BYKU5vDxqXnM4exfNQNWgfSFur/wLE86cuhwYuSePtcVk4Da
         eccdygxGlUC6XFKKpR/N2y/qAheBynD/hZVvTXyShpqIttUuDzFv0OJ7TuXBIKiGD0um
         FOqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273167; x=1798877967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=RafCUCOSwlTiPDIudRBSPAgQsbVPSFS5kCiRgU7BxAjf3DkmfrmNStIWXn+qQ+1Lzn
         JseVDrUVPXjuqXH9tXQl0I0Ud9AB0qEYcsmi44t+bDW/+zybh496SWIlTrItQjBW8F/s
         NYJ4JgsdSu5TJFWbQpHJFox8lFNChfs1VdraGcP2SxZ43eqrlakRlAyKJVqqNCK+ZErp
         64PWOPyffbqhagGDfK6RPQNXF+HXoY3qTMOW718wUn7U/W3NymPJwFNRuFuArrDJPucE
         CUZiAjRxgxTe3n+7IzpgJw+UVJPNV2fRt6+9QYg4ODp05//Gf6eyNervzGAwX6v531UM
         dbjQ==
X-Forwarded-Encrypted: i=1; AL+hErHaejneSLahder2gQPdbY4WjrN+TSFSD70UWrnGcZKQIWQiak2P6VZpWHPPz65cwmyGSYpllgbO/Zm5@lists.linux.dev
X-Gm-Message-State: AB4q+uEjQvwV9w/oe4etyBkfS9rWK9QR427ezcqINMYV96gE+QNXa7Lm
	NSHeG2KVasl0VuvzBDol6FqXLNRVzFNCBJL9mw7+YLc/YOLzSATQUEiFSNy7HGeHREs=
X-Gm-Gg: AZFdTZfRLmv39RHTSsH0QQko4EXPAG+YoCNhdRI8hHWZIhSDssnEhMmSr9No8nKndYq
	lBL+v3DGuNW3yQ5KXl1AA10RHwU+UTRPGiir3K65xiPWXR9uB7r1rBgT9Bti0WtNvMs1GDZ6r6P
	IUS9UZ6Ut6+oK3Nyd5qx/hhpvpjdaBGHIHaVlP3NovB+AzsYTazrSyE6r6HaL6P4cd6Qg3I6Cc5
	nk4iMqe9+YOr9mjPQdpqEu2JYC/sn24g0/pxPpmckQWLZSAuv0xnaaAZVMMr2q4A5uEpVL5d6Zy
	/c2ZTJHoblaaqgE9x5js7KtLjfZMGDZ4hSfEQXRZuuFiG7JwCg+0rNEErddSGXqyVusO4dEeOar
	iM3fGi2Rr1rMOeC9JEgikjeS8+BziBbQl4v9ve2IQIKBPxbk+s6W9jF+7tCDmtykpehEVucf4Qt
	/lQZ01ho9KNtbTkUTxw4+WrC7xbvcnuE2JyJy56xpDP+lgQetozCjoGEkaq2AqmcM3mRmh4QBR5
	TOev2qy80k+28ugFvYkl0OZgcJClkzKLbqdoP4mf7CZvv8jL4+lmIIbv+aRUIiQbdC72AtNiYc2
	CljEokenyhA8E1a3MsCVPBHZKb2k1j4e1CTuhJaMb/dqskFlSo2eolVRpFj+m+uEjLFbs3PMzE8
	5a4Tm8+ikTPEM2Y7xgzW4Ykm9Re67ajBK2Sa5bZAV8xwLkvZ85vxXn6TuCl9z
X-Received: by 2002:a05:6402:280d:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6d2fcc61975mr7333518a12.5.1798273167413;
        Sat, 26 Dec 2026 00:19:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:08 +0000
Subject: [PATCH 10/15] scsi: ufs: dwc: export CPort connection setup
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
Message-Id: <20261226-blazer-ufs-v1-10-b40144510d55@linaro.org>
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

