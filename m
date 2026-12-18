Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611795;
	b=yZXNlUieFEzAAXCRfIPRi9zqo/ZJNDD4VYqFdLKb9gwDPlXQElgrg1VnDxq9P4DdDhSw
	 mjNc+5VTsYTbsjtFNPNoxVsuV/L2+phW5CzYtHhGT9xFLtdKlCqbn1PIik8zHa1AGq5YP
	 ARW6EfYeT/XejUrYO3BKVsq8gCTJR+QZ77PTFqNR8AC1SAX/kqDcOfAxrtBYprmjobNbS
	 fOElvvJ2H3gSH1PZ61P0zBCFeFMgu5v+/CayIaPaCr31zT/ny6QxJpw7OGF5OhdGAGIJq
	 3JTem/RABzpV4JHr1HF/yN/Pp25B5w6FXKA9XmArWMtZ/ItkL6sNsX/sPO40fXeWTjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
	b=f+C6IyV3AhhUKhznzL+yFR/7R/UTWJmijHcuUeoOYxGsUcPtivo2JixHIwwRk2NEVcIw
	 /WMTS5vEMIOeM/DkGLBSy7v+ujXu70R1guf3QffoZdrRgqCdgYPqve6Pb02OUopVuvtNO
	 RN+EF+FYVROWSdIlaBwMNTJ/SErSI0yy4rhQoN6MlX9+lNpdWjpOl1I9qTGiBpaTGcnwL
	 VSVLw5ucjv0B439BdK87TsNCQRoa+Snu0dr2kUWZSmLheEPsSmX9B37AyyZ7qc9G0sF7o
	 UZtzJWhjGxvgfBEz7vIpMtt7/J/Tdp+EjGu1FJBwvN0/zcjGPgVP0RNkst8K1yAi43A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Egs+7hLL;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718A7606A684
	for <google-soc@lists.linux.dev>; Fri, 18 Dec 2026 16:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718A7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Egs+7hLL
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2475958a12.2
        for <google-soc@lists.linux.dev>; Fri, 18 Dec 2026 08:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797611794; x=1798216594; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
        b=Egs+7hLLBrzppssbMwBwwkPLxahgNu42bdxQLAVj6S19n31t7bQiv4h3uM9iudou6T
         seifKm7opuDNtXTAXKf7E8eiWfFDC/PUChNo9MCYdR6bXYpLDB/EOxkbR0+pbXXg33vn
         PAprIoEeymI/GmAB81hC9OG+SEW1hg6XZELvI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611794; x=1798216594;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
        b=qu2yYW4QMs24g0hsJqz1Ifz2O6sE+g6mdch1GYGAGl8pIMUDQ3V+N+WoE84quc7tiP
         h3zCXYu9aEJY0rc4NeYQxoNAddhFvRX09k3+9/+CbHrRy2Lr5PApxOiWk8rkKpcn3NZ9
         BHkDXcrT7GlI5onMoOig7ydyHBxx8+DywiwQeu4HLPj/nZZEIsA4tnTL6XhS1KtLHQXr
         gFtQHgouoxYWy8biZ8t2TT8Lcnlr9MNkXkv6yDBDBm8ESwgETGYcbuk+PGEAS/710Y7/
         p1DbgmAcZ4psfzehzbxYnjdyEJoOLLmwhCtqrOLrT5sXbl/Zlcvnjl1MTtEd1mKYdVjh
         6B/Q==
X-Forwarded-Encrypted: i=1; AL+hErH9KvpgO9qJDOqOxOEJHr+aHUdDcajfRSSe4nhrk4DAOSnp5aOxrauuptjsrruwWef+sZCAlmDFPXYW@lists.linux.dev
X-Gm-Message-State: AB4q+uEx0zV17hpCVpvaCygFaCUmJRMFAbA3ryoXHEMbB1xw3WRJxp0k
	MHy63WgKwzSWB3Rvy+h091ABzCXJvtJ3hdDNRTZT1pDCdN/kJTFsfV7cPFIIecLU3yfzfEmS4J2
	BNApj31Ev
X-Gm-Gg: AZFdTZewgainJYY32UuVVEK4b99KRxCd4y36XkhN9ELYSkNfwM0v8fEX0FAt6KbIRs9
	E5hBzo2/myy+HT71qkZThAiN4UgHPkHN3oFIAcDqW0OoXqad6xyh8zDmsS0eCLBxPSYGV5SbyXt
	4FwlZHvKUtcsQfXytz/MgMFuSLVY159ziGk+wGW6sw4Hid0rmcO6WqBYw9VJLi+n0TplPZIkWDX
	2xScNtwKJZsRkanwJsJ0jgI0b74KS13ZdjfLJpl7MoeURmB8VBK8isFJoPou3KJUY62NErCgqYX
	JWOUSNLMveiy3aZ9GN8mA6fU7F2IBI9hJhct5Smu3E4Y6Ua2juKNR2ufGFPMZMYaMOSPnRfbVqY
	foz1CyUBFFWqry+rS51z1KZqso+138sypPL1m2tc2Q4BcWfjwydb/COkvmKdithxj1XKvTG9KPo
	YO0iYGxlC9p7BpWL7sjJaTyTjKL6Kgo5qRC92h9aO6/kk6U3h0Xc7hYXt511c3DIMdNSZzUR1yY
	238vr5bgE6qo8EXTnxGAR3MJKSXvPGvqUlNffIIg3Zg4UApadGXhdGZjAc11wmXIC7VC2qDU1ty
	27EOabZ0h6gsVGqhEPffxDOXgMZTcWLka3/EDqRqEtcGLM2Y6Zub8qEhQM9bZEqyc6Fnsuefpfe
	jS4CwTh90IXuOAg==
X-Received: by 2002:a05:6402:50cf:b0:6ba:128d:24c with SMTP id 4fb4d7f45d1cf-6ccb0239747mr1834699a12.34.1797611793786;
        Fri, 18 Dec 2026 08:36:33 -0800 (PST)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com. [209.85.221.43])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm3378457a12.1.2026.12.18.08.36.31
        for <google-soc@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:36:32 -0800 (PST)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1760079f8f.2
        for <google-soc@lists.linux.dev>; Fri, 18 Dec 2026 08:36:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHPLL+zdjKpsFVnVSeVUP47RtEhw36l8cTPltItISB7gtpAtrIdYQMylz0uTeX0Fw8qRf4b5PIF8H31@lists.linux.dev
X-Received: by 2002:a05:600c:e554:b0:4bd:8835:d13e with SMTP id
 5b1f17b1804b1-4bda5f4d3acmr41274435e9.15.1797611790688; Fri, 18 Dec 2026
 08:36:30 -0800 (PST)
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
In-Reply-To: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Fri, 18 Dec 2026 08:36:18 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WOOWRmgxSyGGJ_BdOm85j2Bxw_+n6Ysg3GqUeiMzv3fA@mail.gmail.com>
X-Gm-Features: Aa3M54rDidljyQ5allNVfW8OEJ2_otKfaEAGtFIq2xc0b9ujq8jrUS8Yc94nQjw
Message-ID: <CAD=FV=WOOWRmgxSyGGJ_BdOm85j2Bxw_+n6Ysg3GqUeiMzv3fA@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Brian Norris <briannorris@chromium.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, google-soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 7:46=E2=80=AFAM Andr=C3=A9 Draszik <andre.draszik@l=
inaro.org> wrote:
>
> A dedicated mailing list for Google Tensor SoC development is now
> available at google-soc@lists.linux.dev, archived at
> https://lore.kernel.org/google-soc.
>
> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> alongside the existing lists.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>
