Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613571;
	b=FGKaD54WW7wCjKjZhV1kaX0Y8+2UoekffifyuKJbf3zbr/juQLfYcSe+T//aJxHYhEXv
	 XToAC2A1w4u6WuVny/DjPOgSfmHWquOxQ32AWrroMRpRlGKxkB67fp5kBR1+zrtXFhzmN
	 7hHck8dU1XXEV9tOoYw5fpweSIT6TLwKcbnJPiu62SotPxgza5dDTVh+x2NfnWEeIMoOq
	 WCLGEiYkauypJiDxfhnKOuaFHl4WAFvvfkKDRW43Nrplq2G9Tih6wDtuJe99NPYz8KP39
	 vVZbxJt6GOVOhQ9DxK1lAJwf6raO+WRTWheOxrO7bWwhfNosYUGEiiy89vKQ3KTxoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
	b=cJJZPOfW3tACp1A7vssd+mYHN8ZMkf0y+02GyHa1SJwOKNMQuDLYGv3cJVuCdyjN+oVe
	 RWtVWy/RGTu6742zcMfcw72UAtmWR3yOtbSmPe5WFrtxrDMeCn7hjRjK6O8HoWcnBmv1a
	 hioftFCbWPP5C2+9wAoJL7wUSaVWewVk0P9JijarFP4j0GgZnHxz9UMr2Eh9d4FYJM9Qv
	 YZYHjXPfOPUJBWKvO1LcFcvFceNDuBhYJuLoImS5vmv1tgptPh75o8+WhYNrbi1DsD2kW
	 SxKmlpQ5i1x/Nxqwz+O66qSKiIxeehF9sePgew/J6/yvR3PotKV2Evzlgaxv4ipOFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dKp7B6Oq;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F75606A32D
	for <google-soc@lists.linux.dev>; Fri, 18 Dec 2026 17:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dKp7B6Oq
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b7839816d1so2992341c88.1
        for <google-soc@lists.linux.dev>; Fri, 18 Dec 2026 09:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797613569; x=1798218369; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
        b=dKp7B6OqqklBpFWYpFXgD1Ptn6oGe861ZwRfC33+0++aagceGiLwgzlinsBoNh4nNX
         k/s3TkRoyMiqogld8qSr3vrKAQugHPAwxJaYBLG2tNU7f7ZAbHJbLgAteCB4/uAJDeEQ
         yNspYHhYo++A724TzmAFj3D9N2LoBDKpbIZJA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613569; x=1798218369;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJh9jPBYlV/kgku2zZOJJGQX6mKQWPTQUk0/WZTWVF8=;
        b=GnCwqeSQ7e3fzShVmqXq8HFMo9+qey+GTMi4EBGH+Qki4rkKcO0tbzF0O+HUI+Lgsw
         6bSuHS7hBgAkF79UDE9MClknEmPIb7bDQlaJ05iW2bEypZ/KfsAB3Tbl4B5/4PtmO12M
         c7LuxvelbXVP2drL+FWlQ/3ZKpglFtOy29y5YZMRGbppX64ohmDVot5pp1JVO5rCcBAU
         oheaz3CxvyHsvr9+Y4HnxNcv+qtFwUTDrM83DIthz0o6CZff4ohuTX1xpwp4lQoE6k+G
         ucQrYrluV/PegEA7CCIuxcW2TsIko32EKdplODe853ChOEg6eNZrTBuGtjDahkWMB3zq
         2Kyw==
X-Forwarded-Encrypted: i=1; AL+hErHSaD5asHTtYwtm4+sDIvz5aoT5pUi+gyV2Blo5Ozvy7fsmI1T38+jjzCsGr5T+u4SuMaR/Zr25qn22@lists.linux.dev
X-Gm-Message-State: AB4q+uEK9/4+bb+gp5T9U6e/8s4ay6/hoY4c9LxFiii7ia0jqwskHXjZ
	5rjjMFyMWCWrChm34YfxzIT6tuQTAuIvWLPOZoWZjwle4ZvmTXyWDjiZQnS6RYGOGg==
X-Gm-Gg: AZFdTZcaDS2xU7ktd7IeTLyPznbwaTwpoIfg2eZkpYv3DDmaJVlTAeAoc57oMg6HDgO
	NfyRFm7VZPpEX/ufH3Ty9I99A5pRr/GQjdmUBSuTkWWHjBt+ZQQ2Lo6DNMEGcwRKAzesjsIwn0/
	E/DDKMi2cN2mON6W3enBIp9T1TXZOdEt/vfA1a2xwC7XIBP9qH/+Y4b+Zp7wAV3wF60u4bZTMUF
	zJNdcx7Mcv1MSZf3g9+tayobDSAZcAanwF02WBf2HGXE4qA/GEjfc0usTBhKsrepuZ+kn/DNODC
	/d6YzClyYxWhSV8+0ePBMRmAos4XwkTLypykoF5zv5eCJU33rEsf39lNbE7FWUQCy5LmjsZyRzP
	dUXtu4+hp8u2ZHyDyH32pthVzpEBT193YtN9ZNQu19Ax32hSh5u1mbv5NmOUbe4+dEYst0BKyDq
	MHYQ3ZA+2xLDDZ02yrmY4mnk4S07WZyJdoodjRQOigzzy50rROY0GsXAJyu4/HYW2C8XpcD/UAj
	egumDr65VQo5/oRdzFDJJk/Ga9mJwhzBbhZ/4cFqSChKraTsK2zD2GpxPlRNMcak6HdpxobHK8v
	ZLgbhh2ZH9bk1FORoBGCW2kSvmZ8cKkGcYUEZYvGOa4R5GQ09sHDcX+184Lkgge9QyTWeyFw0p1
	iH+OaPtsSAdY/hQ==
X-Received: by 2002:a05:7023:c9d0:10b0:1bb:8e57:ef0d with SMTP id a92af1059eb24-1bc0a40ceb9mr6027305c88.8.1797613568977;
        Fri, 18 Dec 2026 09:06:08 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:e8a:679b:13ee:ac57])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b7841bdb5csm27383161c88.9.2026.12.18.09.06.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:06:08 -0800 (PST)
Date: Fri, 18 Dec 2026 09:06:06 -0800
From: Brian Norris <briannorris@chromium.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
Message-ID: <ayVn_tMn2vUQ8Z0C@google.com>
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>

On Fri, Dec 18, 2026 at 03:46:45PM +0000, André Draszik wrote:
> A dedicated mailing list for Google Tensor SoC development is now
> available at google-soc@lists.linux.dev, archived at
> https://lore.kernel.org/google-soc.
> 
> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> alongside the existing lists.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 08f70fe7acaa..409e4e1b0fe7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
>  M:	Peter Griffin <peter.griffin@linaro.org>
>  R:	André Draszik <andre.draszik@linaro.org>
>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
> +L:	google-soc@lists.linux.dev
>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>  L:	linux-samsung-soc@vger.kernel.org

Since we'll have two soc lists (Samsung and Google), does that mean it
doesn't really matter if Google SoC stuff all goes to both, even though
there's a pretty distinct line between "Tensor built on Samsung designs"
and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
etc)?

As a developer of "Google SoC" stuff, I don't care -- I probably want to
see both. But I wonder if a developer/maintainer of "Samsung SoC" stuff
would think differently about the non-Samsung-Tensor work.

Or maybe I'm thinking too hard. Information overload is the default, and
everyone always has to apply their own filtering (manual or automated)
regardless.

If we did care though, I suppose we'd want to split the MAINTAINERS
entries.

Brian

>  S:	Maintained
> 
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-google-soc-list-dd95a929a40f
> 
> Best regards,
> --  
> André Draszik <andre.draszik@linaro.org>
> 
