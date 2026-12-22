Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972580;
	b=P0tCCRshNJenB2zr1r4IJgh73IYubh85BK44XQ6wiyM8hNGsp0c40y01ZDiX6NwJBv9K
	 KcIqbE30bAGmjf72FgzF3MIi4KHejE0S+p1q9VvIvCqrfaDLuxeaj2Il3Zk5hL1umc8NQ
	 L4FOjBPRy/2Ao4fhOv0obkoacF/WtXGNyPeYJwThm2Cx18xv53YY4myoCww5RSAXSUVoq
	 aVyq6g2JJkEETPmuYW49Hs1YOb2LPCkDrfxdRJN5rUaUvjBRKPZqAsAiVPotLCHz/qWLv
	 /jeY5/1pa/bJniId5xwAvB3YnMmG27ORV7ad8Ed4xKK8220mdqm2ey4X4TJ4xMPV3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=cR3Mk7nrKJUl7N36XHbGndhpH5lluCKn0cKvHNcQ8Go=;
	b=lwBVRah3vp926V1CSNfsLwLfZUuzt/5/dKFJeY4guAGpDDgnw3q6oqoblNRW1QCP12Oo
	 t68pUrW18jH+TMXx7wtOA1tQqi11DPUaHtQT6/YtZ8Wuat3LU8EsGaKwLH5rZcMtlnOoG
	 yyOAGjTelsPaU45qZBm8hRxeFE9VYqb5c4Y4qcMio1InlnKB7gwYWT6Zx/sklNcX5UaVI
	 hpFjuiwTl3QqzzlQbFublGvR1HkgIF7T17pq0CP5CLSkIO6QpwOhY251FSyQhmNAIKnC3
	 Mc9lY2ClWQpnnf9YNT1ZaF5Q/7ltDRNzn4Q53IqeR7Cs/5sC81wDOJ8ZE5vvrF0KYBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tbOqO7JM;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013F2606A336
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 20:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013F2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tbOqO7JM
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso11331855e9.0
        for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 12:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797972578; x=1798577378; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cR3Mk7nrKJUl7N36XHbGndhpH5lluCKn0cKvHNcQ8Go=;
        b=tbOqO7JMeeCnEwOgl/TXLLAVlt2kWA/iz+EC+F7on+3ug1HD/LKVGoXzi0g0Wjaoeu
         FouIqawJzYel8eatGzcb8tXdmC0XnEBDhxL4+jwMVE8+YQ4sAZi+p4QqGzkerz/CK2sI
         47j4sYOEJ25ssHamMahxpqPYFSBzF/NyfGGyYeYi29O/Bd47b0EgK+jenDXEogYUup/s
         HaeNBRvR00jCdFTZT0vEfOBfJ3AqGq0T8t5RBFLC9pgRMOb5lIzBmbzCfnJd5jLOyU01
         Hdta/HrEBrPPvlGe2vmohRdrGvJ5YAx2O9ZMzfrInibVYDps/lebxxgVKEVGQJ50aS17
         ZVOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972578; x=1798577378;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cR3Mk7nrKJUl7N36XHbGndhpH5lluCKn0cKvHNcQ8Go=;
        b=CQY/LbMYv0Ffx8EC3GoXVcTt+2ySDFH8LbOHJDJKR6f0LtAIkbibQmMWEKVxsf+BkE
         nVm4uqxkXsrK/MRuR7FlhoWj1v8WA4gFZt1rYayBlrIyT66LuDK5X5xHEZsGwNOR45rO
         cM2UUlGEfuquwWTLsDhNVwoe1pW/FFibUuKD66QcWg3gxEZ6RcKQ2qmroWOJOrcOXyi8
         y2V9j5y9xUMM5SI4tyO7PcGJevfjcVa8VmcjvtQgIwwKXrvUClvSdp0FmbRWvSgU1JCA
         gBbfZ00WbAxdQHke7BkS478Ws9BT0UWbTc52s4seAGqIy30ftLe4L6PiNSO2leuv03OU
         Mzvw==
X-Gm-Message-State: AB4q+uFj9YYyqwwGR9+K15sxe1gZV7p4up1Y2dH7jDmA4ujutL1UbT4m
	tY8OVEl3eDLdn0/12eAfPB+skNYoXNez552UyimzpoYw9LDRzp/8K9ifrqjo2niSgEE=
X-Gm-Gg: AZFdTZeIFl7uxn7dqzUqEboa1+MRDquTP07sJsse3i8QxkXhNllcpiJwLUTJZ+vCXBT
	Aq439ehF6JJCQ+D6EaOhk4ZzUdj2/YMU/g05uvPDtf/Ob1ZW7qFYl65DaYKFcHwFkXV+IgEARl5
	w3LuscGJzFcKp8jy8oAHB2B3yzlx/dQKKhRe6dB7hdIPRnMEJ113hL2R3tVyfBN3Z9tZbLOa8+x
	JXgYBJIn00/McX2DW/v0yxODlSzqh/LOqnG4uYTZDiOUTRwXXXendSf5tpm6fEe6WZ7uui/rQJa
	4fiOSGWGPB3cvIyHKpXJkFAYy9nIxUPojPYDwx3GwW/Ekm6Q5sZYpwb6We3zaum4jNR06M6Spvt
	r8Oyj85qHz72LnVknL5Z2UYRIiZPOEcPk7NKLY2Zx7KNwTmBMqFCNh+87BWSJzslewC9c4Ta9yc
	NzwOPttu5/ZP6q+K34x6YuIIkzj+Ln8ER35hZKMJcPaodLgRXrtoGqnYiWPJsgSLRNajo6fHWLq
	J4RRDpexr2bdlEqE6CsrKdQMjKIKT9+pedKVL2KLKM2gM5fCkrFQ+BGvQOFPnCPf0q4anlK9EmR
	6N1GvK7BTQmB/zoAuJpSrKZHB3DwfnGdzTUVb9OoamIf5zAgkkOrQK4=
X-Received: by 2002:a05:600c:4746:b0:4bd:cc5a:d91 with SMTP id 5b1f17b1804b1-4bdcf8ce812mr63716245e9.24.1797972578303;
        Tue, 22 Dec 2026 12:49:38 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18903674f8f.27.2026.12.22.12.49.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:49:37 -0800 (PST)
Message-ID: <3c44c05076b69e6622b2d001ca1c6db96c038abf.camel@linaro.org>
Subject: Re: [PATCH 3/4] phy: phy-google-usb: fix runtime PM enable order
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org,
 vkoul@kernel.org, 	neil.armstrong@linaro.org, olteanv@gmail.com
Date: Tue, 22 Dec 2026 20:50:24 +0000
In-Reply-To: <sashiko-outbox-284920@kernel.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
	 <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
	 <sashiko-outbox-284920@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

On Tue, 2026-12-22 at 20:20 +0000, sashiko-bot@kernel.org wrote:
>=20
> [Severity: Medium]
> Can activating runtime PM here open a use-after-free on gphy and an unmap=
ped
> MMIO access if google_usb_phy_probe() fails after typec_switch_register()=
?
>=20

Thanks for the review.

As noted on patch 2/4, this stems from the same trade-off of registering
both typec_switch and of_phy_provider without framework-level consumer
draining on unregister. Once runtime PM is moved ahead of PHY creation
here, the only remaining steps after typec_switch_register() that can
fail are small GFP_KERNEL allocations in devm_add_action_or_reset() and
devm_of_phy_provider_register().

Cheers,
Andre'
