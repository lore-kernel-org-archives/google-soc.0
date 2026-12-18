Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608814;
	b=u4lDZJgL4vloHcd7kRU25XJQ9X2fVrrWWOmIiQsAm6Mw/FSzo/qpXI0TuKjpF7YByMOS
	 +cRNPspSRagLd4feFTvw3mHkVy/9+mcJeyKSHWKHRP0W4sipmSEMsD9RF2zpnk3nyWBQz
	 2y9myhszlV8wayweTRK4htzFuql33u7wTbYQ3ngcl/0DfNUxlUqdqpD6mFDrTmsE8pJPb
	 164ItVYxDShHr7sPU9Q1RPfBtbn1ijDpmfEkNl6vhqRCVZFxKFHHRcgd4WJ6T5FI/K9Wu
	 v1WeEBx/Bdd5mFWXWJeBvUzKyJfEGM8USsUF2hEF5twb8Q4d6DhmhQRbVr5RobWqotQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
	b=N5//i03fKGC1FcP5LiSrPluNfnIPExZz5l9Bn+hnAkFI6FfTgMgDX3DASVxklaQVLNVA
	 1D8sWyXPKHBZr74OknCyMkCUdqv27PggzAaOKJS/2fHmHrR2o3IxkwCSEZPnlmPyvvvCv
	 EZOxpDCZxvuWtzJIN8ss4YPTmaVwlF41bnTrsw/5shtewu9T+54R6c/yo4R8lDOIJweuo
	 KPgjNNeuKWE6KgilF54ic6CEbZ1w9bf1ZCF8ReRTjQe2+HlCcYoXgRxeMNOTgaisQ7sQy
	 VHfV6caFWqx/dFwrw0lSiIKxVIZFza1XUWzfa/agrUb6AHfP4pve5WaLBYOUHhCiVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tKORSNqq;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78497606A32D
	for <google-soc@lists.linux.dev>; Fri, 18 Dec 2026 15:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78497606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tKORSNqq
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2299310a12.0
        for <google-soc@lists.linux.dev>; Fri, 18 Dec 2026 07:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797608813; x=1798213613; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
        b=tKORSNqqvLflNyV2TDWHAXbdb8N/dG6nX7L7HNAI+4eEgLpSSCwkyQlXVZPrywhozb
         0ILKSQTM+8yve7jo+xNFzyTwi57NsUMsC1bvJJwJ5JMnNmYBYFQtR7Cuy4aPKArLra0h
         e1Ch/lSAAokcXlinAr+0zy0lgDrkXPLlfEhE46IbzAJdCUH7mfc4btRowGr/yKtNw916
         nzJiShpdvAMnjN2qNEMeMtGk2Ra+uycZbH36Ehtmoe+ObtJNvDICa3hPdVa/2D8ih32z
         LYaC4ORN8dr0OZYI06yiP3JniGeShgibtxOp8gq8zADdAvM2QLOct4lwWShtUOAIkyHF
         R4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608813; x=1798213613;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
        b=s8T7+v6KQsntPq9zsDoXO6sXZzK6ynpJz67UEprB5N6owDuJVUPMuRB5su7fLxSKct
         5KjR+Xg89ycG6Mwcqfu+ZqOQG5z8fvSWot3T+ffggOHnSnOCgVFFQCS/JVI7/PbA/w23
         80PCDnOVhRkxn/X8tzXHEYwA7zhJWBOTLC+oZw6OKZs/QnqMXv1DLj7OjDi/cmuhVxIy
         aKxjXVrjoL8YcbMxfkwzr+2/vZF2wpQo65FRWDDHB6FAO9DUY2yMOV60x3aZVRa5O1EL
         fbBqx2gK8CvqyXlLugqL4uh49bKgSDZkb5CCiqiaBSqo+8qYz+IjFhZ/E6o+rqanDtKS
         wsmQ==
X-Forwarded-Encrypted: i=1; AL+hErFwvss21UOljlYZj4BxScvPWZ6tXkElaYB/dm74b+SVZG0at6ugZchdXneOCPeia7Qjv2dtrn/7Ejii@lists.linux.dev
X-Gm-Message-State: AB4q+uGCMCAkxwuYwjokQ23hTfsWv2kbpDoVwN/JiZURHtbtCbZa9iL+
	pWE+L+Yzd1II5wwZdatbUCuatK50mKfA0XGe0BEZM/H8XHTuL0Jtdel26xE9P4W9o84=
X-Gm-Gg: AZFdTZeQ5c3hp3cN7jNA3Qo0OkUvo4Rd7noQEvC/wGquBhngO1pkyxltbqxRugALfk2
	+ccM2XoryG7ExdbItD6WCjzy6joZU0Gq+OkBroLOWZqme3kNDQLv2H7ycKP3W3fmqIbHCi42wNy
	zxyI9ONxV0KsDXOOUThqA6dWH9a4aZeOjSAPOTCKcdpm7xrBzIqlb9+yLWjUtv+Uyc8JVzlPQbM
	dAOs/9gAqFSj/AdlP89jGQC4umEWS/jlZ/tcdhz9wbqLDnoIfH7OElILaGMjFTINooSkZ33WQd1
	ZGkQ+8yI1vYzIbos1SwfBXw8xrfDdRE27N1tZiGP8z5r+UbyRBkSkRiZntZk6FloN+BVYJMNcv7
	uiwdf8jsQECIEng+Mf3raJqAYfffH9Jt4DkgvV6+WoUk+gT8+w2a0JHtrlXD0P816xBP3uQQ+Gg
	WLZNcPy7eQBd6akEmzJOeZxvF9R6tIbZdn+VHVHFdw+trx2VutZMjgYVq1fw8TrNX/Wmu/9eE2p
	bB2aCiu8yYVbGzxuslV8cq7RaXt0Gb3nys9BQXXdM5Y6n5Zi3vKNcv/SqQyWTR3W5GldFB3dhO8
	T6yPVYoEA446Vl7UZxb5PAuNcH1tEUDlsU2Almp3JFt8tMbiLKgdj1J3a70sdyL/OTYdVXSF6Kt
	3+N9aYYv77QjjGCRUaj5XE4A9XvGVK263rJHQ5DY=
X-Received: by 2002:a05:6402:c50a:20b0:6c2:a9a0:a69d with SMTP id 4fb4d7f45d1cf-6ccaf58f7e4mr1342657a12.19.1797608812822;
        Fri, 18 Dec 2026 07:46:52 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4a3a7e36sm1812766a12.8.2026.12.18.07.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:46:51 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 15:46:45 +0000
Subject: [PATCH] MAINTAINERS: add google-soc mailing list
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
Message-Id: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
X-B4-Tracking: v=1; b=H4sIAGRVJWsC/yXMQQqDMBBA0avIrDtgQivGq0gXaTLGETGSiSKId
 29sl2/x/wlCiUmgq05ItLNwXArUowI32iUQsi8GXetGadViiDHMhBIdziwZvTcva7Sxz3qAUq2
 JBj5+x/79t2yfiVy+N3BdX0+gZd5zAAAA
X-Change-ID: 20261218-google-soc-list-dd95a929a40f
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Brian Norris <briannorris@chromium.org>, 
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

A dedicated mailing list for Google Tensor SoC development is now
available at google-soc@lists.linux.dev, archived at
https://lore.kernel.org/google-soc.

Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
alongside the existing lists.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 08f70fe7acaa..409e4e1b0fe7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
 M:	Peter Griffin <peter.griffin@linaro.org>
 R:	André Draszik <andre.draszik@linaro.org>
 R:	Tudor Ambarus <tudor.ambarus@linaro.org>
+L:	google-soc@lists.linux.dev
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-google-soc-list-dd95a929a40f

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

