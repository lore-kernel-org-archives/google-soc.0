Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302945;
	b=oC5NwyWDhcupRKyNtuCC2HFPIWtjCpynWO0RCl4N04RyIEeFPq2cU1nCKxDRZEP3N0XD
	 fVjfSGIV96wlkNmzuT1ZWa63P42Fdm1DF0wplBOzyeevtePXX4Bw6G9BiPPxsu5885zbX
	 7oiIvEFBSj21CODnuyTeJnTkfIyx0kordb2D4ss/rgZBgCmlvMczhBGHlsurBjyhdfM2P
	 YevW1pzHskDfZ7iT5b+i2LT0puYyGrs7UcWjUqqurh0hrMTVd9+lleWEvoTvEFzSL/ATS
	 HRonbdA9lZHcU4Uh6cvdwOMumo7aZwaw8PrTqPWLcsNcWP0yl2wVvseh3XQ9JYsQ9fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FnSE0iyp44EjVaKkji+ndQfiZVFtP3AKtmg4GE0Y+rI=;
	b=vBTC5469vRd7NLoGIno7F0ffzHwA/GiLpr4S8aqTaECEmckfhFL1l8EQNbHU5MkQavko
	 GcC4kkZkxr4I3pjP7fkHpX4BUNyMfZRIsFSlXd18aJbV1v8iGVMBOfoFoFiBXPKn77qTU
	 YcAqy5Mkl6JuEPvqG4D+4EpkInTX5efP+Tl7Mfdja3ovGch2a7m6sfP34sJerHzWhaB6f
	 JOV600TgY5+gWiZbJlSG4pfDNTxD5qoBh2ijyI/vzz3O1PuDjdaEySQnJb1G7PQz4dmvN
	 yecDct3ENfYh3FuEy/RQUx6fG9jCHWqTgxMPpLqfzmwSnjId7hnzHBNN9io+txaoktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hisrSgLE;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34B9606A31A
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 16:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D34B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hisrSgLE
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jxSrw1nRSz1XM30r;
	Sat, 26 Dec 2026 16:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798302941; x=1800894942; bh=FnSE0iyp44EjVaKkji+ndQfi
	ZVFtP3AKtmg4GE0Y+rI=; b=hisrSgLErqVonw85bl9+xLZMdqWPRbhiTRm8uOlQ
	cD7jbJyz0b7VpAhAVe63gUkFb3vlBZ+keXiTPzV1b5mXnmXJzRFlF0l+zZ4hFj0o
	qZb8uPj2Xkkk8fJ9tKjy3oRFaYSPJrbZQHT1wAzXbSM+SXsQioqZYk8TsaBt3bub
	36oDhA77zplrwjYyfp7hVcezjrvd4uMo7kfzeXMpyiqhTbvjXjYXDu35LJ9TB4rg
	Wukw3IE9LIH8xg5T+M09RsIzQvtltG9GVA9XGdBTGMWS92Oyyuhv0HyJqFLn4Y9b
	D6lirnPo+cn+iaS9bzoMqSg7hM5A/jezrNWmSnYxBNcuhg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id y5d-KqT1ytWL; Sat, 26 Dec 2026 16:35:41 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jxSrr1jNHz1XM30n;
	Sat, 26 Dec 2026 16:35:40 +0000 (UTC)
Message-ID: <aa107a0b-0eef-4ebf-9238-c9e7d835eeb1@acm.org>
Date: Sat, 26 Dec 2026 08:35:39 -0800
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/15] scsi: ufs: dwc-google: enable AH8 controller power
 gating
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-15-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-15-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 12/26/26 12:19 AM, Andr=C3=A9 Draszik wrote:
> Enable host controller power gating during Auto-Hibern8 on Tensor G5 by
> setting LP_AH8_POWER_GATING_EN in REG_BUSTHRTL.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
