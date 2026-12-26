Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302871;
	b=JNclAqqK+/qeLvTOkmV05P386ccIkCGRypDVSJFoAmg26SdYYIejifQ2HH+zOCqbiisI
	 JHPzWLJj7acQgBoSbgETbOefnPnBuC+qrmo5a3QH7cqKYYjqTWn0rNbbMGRj7Uf53MVzb
	 qvhdIuaUsNzrvpimoCAeNT6r0Z1oa+WaVS9/yVvEhOu4M2izXXcyYaEhImwOC0Rr0mO4Q
	 61BLWfsz5LxnDeylespAOkIlGMQphgwVcgrcQDAVk9x1WkCb0y4TtWuZt9TOQcWiielB2
	 W0FckCnHGNXdZB+4uOopikChLcJD6E/+UyptfjEUHOiVLMNAbch9Y8a6nH9cmVhVj9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2J56bHooeypMUtE0QOoUaRmVfNonNUR+0r/KsHU94sk=;
	b=op6mzFXUVqxZVCcIZ9edqIsPyVbPWYZ/vZnsWGAtRzr6xaKc0GL3BiS7ITQu6xWD0h2J
	 rsis3m1QH3DaNH1gj3sN9JC6cfwt2EldxLTo4xFTeshrM0pTS+0F6ex5NABia4Q0WjZge
	 l17JZYyfStim9cPpIoUfQDOwEDfl5eiovjqxeDbban5NcCmPuy6girnYhL/vKKvOO3CVd
	 TfiuS4AIt1+q0FJlzo8FXV6DYFCYPlvTf/hpiPK12OZKXCPtYKcOYpynj6q+czhLbAYvl
	 q51Hk/xP3QE6N452R/frSui+1Dhpcb49hU+hNFYkyeJW4p/H+M3GyDMWi5YdqtNYwYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=w+DYcr4v;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBF9606A31F
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 16:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=w+DYcr4v
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jxSqP4Hk6zlfpMf;
	Sat, 26 Dec 2026 16:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798302861; x=1800894862; bh=2J56bHooeypMUtE0QOoUaRmV
	fNonNUR+0r/KsHU94sk=; b=w+DYcr4vpVQaNZZE7IXW8rpmH12FTleqgJL2VvA7
	DGTccQn1vOsNOn4ij3cDWYsZTvjKCCsT5R8GeiMRu39do35PLQ/VfyBXX8VwAyS1
	S2FtgqPE74fgz7dEVU8IAbXJmt5ezSQsVblFbzhUJsfjkTsVzF9OeGHZ5L7Fhfq3
	zzjWECoUYyZLB5tZ81oFNFX6Qbm3Y9lUIA6Yn2jBZqQC68ZqGykMKQqaOIkLWLwp
	yTQwastKiClkU7U7X1s/935BL/5Y5VAFyoMmNS9ixlnTQQ0OAd1ApvFbuaSUcunF
	Lr3UH5O4qoUqCB6hIVpL5ueMO27M1rPeiJFqZ47QL26AJQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Tr-7-uj2DDlw; Sat, 26 Dec 2026 16:34:21 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jxSqK1HBSzlfq9x;
	Sat, 26 Dec 2026 16:34:21 +0000 (UTC)
Message-ID: <f607f976-5e98-4707-a8f9-a78ece7c6ce5@acm.org>
Date: Sat, 26 Dec 2026 08:34:20 -0800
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
Subject: Re: [PATCH 11/15] scsi: ufs: dwc-google: add Tensor G5 glue driver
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
 <20261226-blazer-ufs-v1-11-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-11-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 08:19:09AM +0000, Andr=C3=A9 Draszik wrote:
 > +static int
 > +ufs_dwc_google_negotiate_pwr_mode(struct ufs_hba *hba,
 > +				  const struct ufs_pa_layer_attr *dev_max_params,
 > +				  struct ufs_pa_layer_attr *dev_req_params)
 > +{
 > +	struct ufs_host_params host_params;
 > +
 > +	ufshcd_init_host_params(&host_params);
 > +	host_params.hs_tx_gear =3D UFS_HS_G5;
 > +	host_params.hs_rx_gear =3D UFS_HS_G5;
 > +
 > +	return ufshcd_negotiate_pwr_params(&host_params, dev_max_params,
 > +					   dev_req_params);
 > +}

google,lga-ufs.yaml inherits lanes-per-direction, limit-hs-gear, and
limit-gear-rate from ufs-common.yaml, and ufshcd_pltfrm_init() already
parses lanes-per-direction into hba->lanes_per_direction.

Should this copy hba->lanes_per_direction into host_params.tx_lanes /
rx_lanes and call ufshcd_parse_gear_limits(hba, &host_params) so those
DT properties are honored?

Thanks,

Bart.
