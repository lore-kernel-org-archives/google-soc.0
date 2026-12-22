Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970131;
	b=oTUGWEyxFnZmlIWHvbQqN+m6Lth9NW1gYa5X0pFuB9Jh6sJRzChGMsBRxhq68MFjd30Z
	 owSNT8uqW3VBOfR7ItNBJ0yCfzHF3I6NXqdKNTUccgvhbt0OyVBa6ScCiCxXvT74oxN0J
	 aubo1OlYsz9UJ8HD5D9BGoSm8f2ydua+ZGyb1hvQT5ULiZCKrAsvUtk12O6HlNEdZ/tzJ
	 SW8U7szTIIefuPGfNzxx5iRmlkiGZnSjorOXiC98mXvOv/4wxMw6B/CYhBi74VF5KezOG
	 DZAxNuIkCBRfmyPLq0Yt64CTCIpkZIO6dui7EGDYFN1TF8tsLRGlYu4itg9mA1cgnBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
	b=qHHwQJl0QshVJdNYmKUxoUtq47yHridYGkCYhnNHtTkNnwgl+C5IBSLvs5MNf9wtx5RZ
	 cJdkwRETrN2vyS6st7KbIhkRWh6Xo12miovmlmBAzvLHH1T3RxV6DHrsbdNRQHc/XAHj6
	 /eCJH8eyl8DBaGydU15IWSEXo6NcROgYI2/DtLX9yoPD3rMp6F74jH7jKSXifKNWWnZDV
	 K7U/Do8wp0+4Nh8OJhGUNeuyHjXqnKtPlumMhx5hNkbBIf/4jjuXuMmSeOtzgOC9IAnlj
	 bD01aNyroP4uKUvDdMZJkCZXFUdw+8hXhj8k+aS34srOuZxg0ZDjCdCUd7Rgwi8YiZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MCBBk0S8;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9239606A31A
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 20:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9239606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MCBBk0S8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c567aacc198so199545866b.3
        for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 12:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970129; x=1798574929; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=MCBBk0S8egmDrek9Kh1tIeKrBYuIiLbFwiEz0aB0AcRqTYGYyPldsPoGJWmrIA9pZG
         0ulV5GPQ49d/Qwm48516L0vkAyQkxWqGS3gVF8zTxnbZpYe6rtzLY6i4n+aOUHN7nY+G
         ayA/EPHSWOu7Qc2T2dDElDm2Qq9YYa1RVX60YKNJT1VYBlGdyUuwtrXmY9duDO/4ZHFR
         Nx5omReZVDIgkJDNWt/+AX6AFeY44FYzsWXTGeTFaNZtjKngpI849x9/OrT8AeEYBzeh
         03Sw9oGXz0qeogcQOB6g9HicIOSjJCZ92eEIovhrWiJZKLPEkK5zhQNIw3BSkYJHCqmA
         Uu1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970129; x=1798574929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWeERBcD2Uiy1Hehh12fSJYvH8hOhc2YT652hew8Vwo=;
        b=m2Z9RRz1ODdg5pdHq84xmnsV5kpuHZGxjHCoZtkhZMFbbjS4yaTDKl6vcJ1N498eXJ
         Hb9m0wpO/RXmXun1k9aTYaOd1phTJFRFVXQzqdIf2TH9IuEAwsZ/esDAyCFfty3L0jYB
         AAxHL7pnRuoJBpGTLYrxkuhFF+Da8V56gohQPBkyR63YJuJFaReTV2T8aMshuKkJm7jr
         in5BUxzMAr7ciXgeHw1PKnIx54MRia8JzFygWfpMKxZre8oxX8yyevPfTj6Usvmcr8j4
         q3KIXFC7O4NmEI+BfNpwQKbpkhIsf1Ef6hLQOOXDR966YviLdcDFiw3NUFJ/WiIq7WK0
         HhYA==
X-Forwarded-Encrypted: i=1; AL+hErGDN+KV9fRN3dp9nB+GV3wel13lTllCIlZ/jwPlTid/4P8nmSdd8EAvUzLVEHaeXGglE5KeqkiiIVrv@lists.linux.dev
X-Gm-Message-State: AB4q+uGjQWLIPxIDdivNCk18jxX5P6Tqf++aGmHM+CpHa8N6sHuzhdIO
	uBK75h2RBhuvmO/w4qNd6u6jaKFZraJVuIaK8hC9prGI662ILrQflZn4bV+3UedJ5r0=
X-Gm-Gg: AZFdTZdZDz3+f7EnmYgQ5fbC0nMD5FMCOYFrBLo8TGh6j7F5g9S2zcW0Z5Yd39HLEOL
	T9XUps61xmheiE2sy9P7JaLWZjHAJe6bePWgqiFsVrg8lWG+ooKfnpjWEMt4nztCl7uGuzScWCv
	OEnak9uXjDn88E5E93jpy5GDR8uTWn/lR57tOf7mpOMZIpNRLzirK8VCtPO/i2TvmjjOnrryCt5
	WALbrixReJAB3cghUrSbBR00cDF3axjuf8EhsVosURoLeXd36OQa1j3HMK3UyRwn81LLyjty7Su
	Dxr3yeDiNXlDV94gWpagxf9i+LmJJooQiYPqnHrTiln53aVtSgcekp+L56iI532YPb8Ex+TLmFb
	hnm//uCI3C4BcEUtskZOWnSDNOE1Bs1NEcbPy17zYdYMxiyjO/p+tQ7JOHGyGqe3p6ZOAVl7Cud
	l48au67OI/oFzMCAeo93be46ddjvZlBtKR/tVNq5r9CIqipXFyKnSzIFNTOaW4j8R9ilyNBB41F
	LhD2PrGWIvwfrSkFB4L5t0zvqGIl+Pz1ypFz4Le2tkr/UtpkgDIsuQyXIOCy3+aIJrZdtpM6Rb0
	mvMkhol1j2t+a2QD21Qe8Xoix0A+v/xEhmxy5G4KdjjEw4l97z3Sp4xRVP0v3/0MTQfhnRJse+/
	ozTH7MjGQwnWhi0TT76K+rzZhMf6mcXS249pz4phPbGSUpQ9azKzlleDakVFT
X-Received: by 2002:a17:907:94c5:b0:c56:af30:98f1 with SMTP id a640c23a62f3a-c59ea7be98cmr241465566b.14.1797970129295;
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:43 +0000
Subject: [PATCH 1/4] phy: phy-google-usb: fix UAF on module unload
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
Message-Id: <20261222-lga-usbphy-rpm-v1-1-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Unloading phy-google-usb can succeed while consumers still hold struct
phy handles, leading to a use-after-free.

This is because neither google_usb2_phy_ops nor google_usb3_phy_ops sets
.owner, while phy_get() and of_phy_get() rely on
try_module_get(phy->ops->owner) to pin the driver, which doesn't happen
in this case.

Set .owner to THIS_MODULE in both phy_ops tables.

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..b820b1e34ad9 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
 static const struct phy_ops google_usb2_phy_ops = {
 	.init		= google_usb2_phy_init,
 	.exit		= google_usb2_phy_exit,
+	.owner		= THIS_MODULE,
 };
 
 static int google_usb3_phy_init(struct phy *_phy)
@@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
 	.init		= google_usb3_phy_init,
 	.exit		= google_usb3_phy_exit,
 	.power_on	= google_usb3_phy_power_on,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *google_usb_phy_xlate(struct device *dev,

-- 
2.98.0.rc2.307.g244b56dba8-goog

