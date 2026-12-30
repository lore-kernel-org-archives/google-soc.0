Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627401;
	b=bno2GdG+fZyRnPISLfMA7Dji+NZopv+H+rKn0V597EJw00HIO4keJiQ20hpp8He2RMgt
	 FaOLD/cQ9n8cKIIvftyjiUXDHiykWogEojC4DUYpOLXOtO0Nqm4+1tMKSz0WGsTbncypx
	 KWtQO0yI8vqAbRi7XCQlWfbIlD+B7qWZ6z9S0Jk2+RqcNHXOkyocsejeHaCQRdJ9iaK7n
	 G4kymtaYOyCwayBdzvtxwEiva1C9zOro6XlvJzINSoZ7jDRaOfJDQF6hb1gBuG7GcVN6F
	 btbOjGIgm3cJddGFjlcts2TdSOifwJ9NAAy5Mf2w8O3nPUmsnI1c6Y2uMBBPingL+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6raYZ9ijf5bgjAtsua60xQ+9YK9xtSF0oNxe3Iw/ZfU=;
	b=F9U/hYQRgGHskqCyhZ7SqffNDgTsL5lI8x/HrGjZpZzQe9Ot5n2kpR6NNEUROWg4OPTy
	 6A/ow9c37qdk99HINOHs5jKjZu6XBUmdDxVLqe/JMEHG8/nRfe3fPefRYXrZCxejqZlYX
	 s+xka98ul7XG0OKmwtrZu1nVigRLiXXwOjExkNL7cYA5N8hmXYJq0fCt6hQ/NgogEBu32
	 3kvyNjXKjq0qUsEDtOj5R4W2LYBX52b9EH2fLxm7HfhdUnqgGHVgrI1tqqOhO0nu3GnK+
	 WZTbSre3UN2Rr4FCQnbvN6QlHFO1BzBOBa1+jFRKojWfiRlNvFvSOgawyU/aNDEBBaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WtfvP5tA;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803CD606A6A4
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803CD606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WtfvP5tA
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c599178442fso1034260566b.2
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627399; x=1799232199; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6raYZ9ijf5bgjAtsua60xQ+9YK9xtSF0oNxe3Iw/ZfU=;
        b=WtfvP5tA1PP05wwmAvR7rUr0do4UgI+lVkQGG7v+UlHKB9b2NAnlCSUlHjxnnFWjfM
         i5L1jAfqFIHqOLz+HjqTV2J96rs1bheDZwlOksoYX9hoWeFuBQ6+zLDt1klV8+N0tdh+
         YD70QbWGCc1Jo70lRMyPq+5mFUWcU8kT4YtM3ib6HVE6B0J68PPdtTf0pLC0AlrhPWlQ
         0RYYI3qZMywVHQ7FG+85Pujl1QAN16PRMrG4YIZlZ3j9mIHKr3TiaODUQT0reQ0qHqtE
         qPRYhA5RJvMOFBxDQihWKZbSOmuy3GQNdJ7Turw+xBBoCWeXAf2D0+ELXMamIGjpRTW7
         /ZFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627399; x=1799232199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6raYZ9ijf5bgjAtsua60xQ+9YK9xtSF0oNxe3Iw/ZfU=;
        b=lgE2aY8urmFkuOqNuw4AHnls5ma3ujfUSGCqNw4p75XCT3nBJYIQgNRGjNVZbPBhQF
         hCUDocSEKnsjMBjJgrLSHVzEGTSWj3oxWbdb+yVOfZf2f3ulkeLCNnpFmVsJfZVOoSQ0
         wDoNpMuYsM1SGRPu2fCLsV5W9tyfqftxmslk3qD8Evr0H5an3GnI46L2dvCRRfM8UYl+
         Dqb3Tgi1b4xx7RKM4L8T7l8nLf6lDK1G5C8y09hzv1IOUd22BhTnS0u6ZdNZVBU3ra44
         +zXkaDso85jAXbTAiMyQTh6bQg2tK6sNEvjPjrm8vwArwdOP+xx8IdsGkWc4ivYiDqb7
         5jlQ==
X-Forwarded-Encrypted: i=1; AL+hErH5eUWCmhQgxeIMm4Ce46pGFy374Bcge50vLFNxBzflmwZnTN9bpslnNsZ+ydPU94EluY+Yw6wzABxn@lists.linux.dev
X-Gm-Message-State: AB4q+uF2PqZvlEP1NZBtmx5ZTo+sdybBL9VsXz3G+AjxllZKtkh9qn+T
	4YyspHaW+indSM7Tjsg3NlHeSK9SiyIPwS5AAcRdDvyEZF4qqt2Pwd0tJhpspaS+UA4=
X-Gm-Gg: AZFdTZfPNnBpKNSH+rtoCqG4LTYwb/gD/nrQlVZnTzs0LyIJwSZ6mto/Z6IrrNUgB/1
	YJv3CxMA3u+CkbDfVv/ICmnx93gDdHmSYoZg+lyaS54KOMbIJuSMO0qzQyYKoBGVbzcpEn+OceM
	x/dD8KX2+eyFP/sqS+MnYkgy0QtIu8m7xT2oiy7rUGqJ3IvCw1j0AkyWkKH9jsL4TDVYpdLJlmD
	wHCPNRCGAAUaSbuzu2ztHm6tAkyscJ7VJ2BlFNtWiWLg/2ukxKM6W2izL/Nkt1II6Q5NFgM+5Mw
	pok9kAClz+s0wPeRXUXtFia8uzvzn9hbNPJYKjJrYwovl/iozRAGu+YVW3k7ghYw4qyGuJaA8rK
	Hexsx9iQEh3h2+QwinCdEoGR4zag75j/Dw8+Pyib4wFBOxd8bKbvzFUmOtFZt12WwJgVKuzTAYv
	1boLa/o1a4ongPkEseIAbL8bbDJRC4Mmrr/grTGajvO++ojk6SqyEiosUw48oylwD2kB71Dlgff
	kSfq5C8LshHGKrApciCK3voT6A2gv/kis1gkfvccopsnR7OJx6jD9bxkY+93nGGaQtDX9hJH0//
	zlj0dreP31qvt1awEbfa7VsU4Y0lLn4j7z8nMulK9cqz/x4jnix5Yy0ON8n2RBVDSh45TgMRhQa
	q3IUgudJ8NQBElmXnF1FYKd3oHZl6nu2cMRRn4M4=
X-Received: by 2002:a17:907:3f09:b0:c55:8a3a:6410 with SMTP id a640c23a62f3a-c59ea804366mr1292126866b.12.1798627398854;
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:13 +0000
Subject: [PATCH v2 08/15] scsi: ufs: core: add
 UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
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
Message-Id: <20261230-blazer-ufs-v2-8-e7a333deffb9@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Konstantin Vyshetsky <vkon@google.com>
X-Mailer: b4 0.15.2

On some controllers, aborting a command in a submission queue does not
work while the link is in Auto-Hibern8:

 * A submission queue cleanup does not complete while the controller
   idles in Hibern8, so ufshcd_mcq_sq_cleanup() times out.
 * According to the controller vendor's errata, the controller loses the
   contents of the submission queue runtime registers (SQRTC, SQCTI and
   SQRTS) in Hibern8 with power gating. It may then not execute the
   cleanup, or SQRTS may report a wrong result.

The controller only enters Auto-Hibern8 without outstanding commands,
so this affects the abort of a command that the controller has
completed in the meantime. Disabling Auto-Hibern8 is not enough, as
that does not bring the link out of Hibern8.

Add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT, modeled on Konstantin Vyshetsky's
out-of-tree workaround. With the quirk set, disable Auto-Hibern8 and
read a local UniPro attribute before stopping a submission queue in
ufshcd_mcq_sq_cleanup() and ufshcd_mcq_sqe_search() so the controller
exits Hibern8 to process the UIC command, then re-enable Auto-Hibern8
once the queue restarts. Propagate link wake-up failures so callers do
not touch SQ runtime registers while still in Hibern8.

Use hba->ahit_mutex and hba->ahit_disable_depth so nested disablers
work, sysfs idle-timer updates take effect afterwards, and
ufshcd_configure_auto_hibern8() cannot re-enable Auto-Hibern8 while an
abort holds it off. Hold hba->ahit_mutex across disabling the controller
and waiting for HCE to clear in ufshcd_hba_stop(), setting
hba->ahit_skip_restore before unlocking so probe-time aborts or an
in-flight abort finishing across a host reset cannot re-arm
Auto-Hibern8 before ufshcd_configure_auto_hibern8() clears the flag.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Cc: Konstantin Vyshetsky <vkon@google.com>
---
 drivers/ufs/core/ufs-mcq.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/core/ufshcd.c  | 43 ++++++++++++++++++--------
 include/ufs/ufshcd.h       | 32 ++++++++++++++++---
 3 files changed, 134 insertions(+), 17 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 7b9cf420a6b9..4ab4fd1de9ae 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -15,7 +15,11 @@
 #include <linux/delay.h>
 #include <scsi/scsi_cmnd.h>
 #include <linux/bitfield.h>
+#include <linux/cleanup.h>
+#include <linux/compiler.h>
 #include <linux/iopoll.h>
+#include <linux/mutex.h>
+#include <ufs/unipro.h>
 
 #define MAX_QUEUE_SUP GENMASK(7, 0)
 #define QCFGPTR GENMASK(23, 16)
@@ -567,6 +571,64 @@ static enum utp_ocs ufshcd_mcq_poll_ocs(struct ufs_hba *hba,
 	return lrbp->utr_descriptor_ptr->header.ocs;
 }
 
+static void ufshcd_mcq_ah8_enable(struct ufs_hba *hba)
+{
+	if (!(hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT) ||
+	    !ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	guard(mutex)(&hba->ahit_mutex);
+	if (!--hba->ahit_disable_depth) {
+		bool skip = hba->ahit_skip_restore;
+
+		hba->ahit_skip_restore = false;
+		if (!skip && ufshcd_is_link_active(hba))
+			ufshcd_writel(hba, READ_ONCE(hba->ahit),
+				      REG_AUTO_HIBERNATE_IDLE_TIMER);
+	}
+}
+
+/*
+ * On affected controllers, aborting a command in a submission queue does not
+ * work while the link is in Auto-Hibern8. Disable Auto-Hibern8 and bring the
+ * link out of Hibern8.
+ */
+static int ufshcd_mcq_ah8_disable(struct ufs_hba *hba)
+{
+	int ret;
+
+	if (!(hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT) ||
+	    !ufshcd_is_auto_hibern8_supported(hba))
+		return 0;
+
+	scoped_guard(mutex, &hba->ahit_mutex) {
+		if (!ufshcd_is_link_active(hba))
+			return -EIO;
+		if (!hba->ahit_disable_depth++) {
+			u32 ahit = ufshcd_readl(hba,
+						REG_AUTO_HIBERNATE_IDLE_TIMER);
+
+			hba->ahit_skip_restore =
+				!FIELD_GET(UFSHCI_AHIBERN8_TIMER_MASK, ahit);
+			if (!hba->ahit_skip_restore)
+				ufshcd_writel(hba, 0,
+					      REG_AUTO_HIBERNATE_IDLE_TIMER);
+		}
+	}
+
+	/*
+	 * Disabling Auto-Hibern8 does not bring the link out of Hibern8, but
+	 * the controller does that to process a UIC command.
+	 */
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_TACTIVATE), NULL);
+	if (ret) {
+		ufshcd_mcq_ah8_enable(hba);
+		return ret < 0 ? ret : -EIO;
+	}
+
+	return 0;
+}
+
 /**
  * ufshcd_mcq_sq_cleanup - Clean up submission queue resources
  * associated with the pending command.
@@ -599,10 +661,15 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 
 	guard(mutex)(&hwq->sq_mutex);
 
+	err = ufshcd_mcq_ah8_disable(hba);
+	if (err)
+		return err;
+
 	/* stop the SQ fetching before working on it */
 	err = ufshcd_mcq_sq_stop(hba, hwq);
 	if (err) {
 		ufshcd_mcq_sq_start(hba, hwq);
+		ufshcd_mcq_ah8_enable(hba);
 		return err;
 	}
 
@@ -648,6 +715,8 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 	if (ufshcd_mcq_sq_start(hba, hwq))
 		err = -ETIMEDOUT;
 
+	ufshcd_mcq_ah8_enable(hba);
+
 	return err;
 }
 
@@ -697,6 +766,12 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 
 	mutex_lock(&hwq->sq_mutex);
 
+	ret = ufshcd_mcq_ah8_disable(hba);
+	if (ret) {
+		mutex_unlock(&hwq->sq_mutex);
+		return ret;
+	}
+
 	ret = ufshcd_mcq_sq_stop(hba, hwq);
 	if (ret)
 		goto out;
@@ -725,6 +800,7 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 out:
 	if (ufshcd_mcq_sq_start(hba, hwq) && !ret)
 		ret = -ETIMEDOUT;
+	ufshcd_mcq_ah8_enable(hba);
 	mutex_unlock(&hwq->sq_mutex);
 	return ret;
 }
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index cb4c114ae8b0..6779a5c99295 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -4784,12 +4784,28 @@ int ufshcd_uic_hibern8_exit(struct ufs_hba *hba)
 }
 EXPORT_SYMBOL_GPL(ufshcd_uic_hibern8_exit);
 
+static void __ufshcd_configure_auto_hibern8(struct ufs_hba *hba)
+{
+	lockdep_assert_held(&hba->ahit_mutex);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	hba->ahit_skip_restore = false;
+	if (hba->ahit_disable_depth)
+		return;
+
+	ufshcd_writel(hba, READ_ONCE(hba->ahit),
+		      REG_AUTO_HIBERNATE_IDLE_TIMER);
+}
+
 static void ufshcd_configure_auto_hibern8(struct ufs_hba *hba)
 {
 	if (!ufshcd_is_auto_hibern8_supported(hba))
 		return;
 
-	ufshcd_writel(hba, hba->ahit, REG_AUTO_HIBERNATE_IDLE_TIMER);
+	guard(mutex)(&hba->ahit_mutex);
+	__ufshcd_configure_auto_hibern8(hba);
 }
 
 void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
@@ -4805,16 +4821,14 @@ void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
 			return;
 		ufshcd_hold(hba);
 		/*
-		 * Serialize with the host driver's AHIT control. Skip the
-		 * register write while the driver has AHIT forced off; the
-		 * driver programs hba->ahit back when it re-enables it.
+		 * Serialize with core and host-driver AHIT control. Skip the
+		 * register write while any path has AHIT forced off, as the
+		 * last disabler programs hba->ahit back when it re-enables it.
 		 * Mutex is taken here (not across the rpm calls above) so it
-		 * never blocks a resume that the driver's path may need.
+		 * never blocks a resume that a disabler path may need.
 		 */
-		mutex_lock(&hba->ahit_mutex);
-		if (!hba->ahit_disable_depth)
-			ufshcd_configure_auto_hibern8(hba);
-		mutex_unlock(&hba->ahit_mutex);
+		scoped_guard(mutex, &hba->ahit_mutex)
+			__ufshcd_configure_auto_hibern8(hba);
 		ufshcd_release(hba);
 		ufshcd_rpm_put_sync(hba);
 	}
@@ -5200,10 +5214,13 @@ void ufshcd_hba_stop(struct ufs_hba *hba)
 	int err;
 
 	ufshcd_disable_irq(hba);
-	ufshcd_writel(hba, CONTROLLER_DISABLE,  REG_CONTROLLER_ENABLE);
-	err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
-					CONTROLLER_ENABLE, CONTROLLER_DISABLE,
-					10, 1);
+	scoped_guard(mutex, &hba->ahit_mutex) {
+		ufshcd_writel(hba, CONTROLLER_DISABLE, REG_CONTROLLER_ENABLE);
+		err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
+					       CONTROLLER_ENABLE,
+					       CONTROLLER_DISABLE, 10, 1);
+		hba->ahit_skip_restore = true;
+	}
 	ufshcd_enable_irq(hba);
 	if (err)
 		dev_err(hba->dev, "%s: Controller disable failed\n", __func__);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index e10f671811cd..2dd315bb00f6 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -843,6 +843,16 @@ enum ufshcd_quirks {
 	 * interruption, so write them with local interrupts disabled.
 	 */
 	UFSHCD_QUIRK_AH8_BREAKS_DME			= BIT_ULL(30),
+
+	/*
+	 * Aborting a command in a submission queue does not work while the
+	 * link is in Auto-Hibern8: a submission queue cleanup does not
+	 * complete while the controller idles in Hibern8, and the submission
+	 * queue runtime registers (SQRTC, SQCTI, SQRTS) can lose their
+	 * contents in Hibern8 with power gating. Disable Auto-Hibern8 and
+	 * bring the link out of Hibern8 while a submission queue is stopped.
+	 */
+	UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT		= BIT_ULL(31),
 };
 
 enum ufshcd_caps {
@@ -1001,6 +1011,11 @@ enum ufshcd_mcq_opr {
  * @pm_lvl_min: minimum supported power management level.
  * @pm_op_in_progress: whether or not a PM operation is in progress.
  * @ahit: value of Auto-Hibernate Idle Timer register.
+ * @ahit_mutex: serializes AHIT access across core, sysfs, and host drivers.
+ * @ahit_disable_depth: nesting count of paths that have AHIT forced off.
+ * @ahit_skip_restore: skip restoring AHIT when the last disabler exits,
+ *	set when AHIT was disabled in hardware or in ufshcd_hba_stop(), and
+ *	cleared by __ufshcd_configure_auto_hibern8() or the last disabler.
  * @outstanding_tasks: Bits representing outstanding task requests
  * @outstanding_lock: Protects @outstanding_reqs.
  * @outstanding_reqs: Bits representing outstanding transfer requests
@@ -1158,14 +1173,23 @@ struct ufs_hba {
 
 	/* Auto-Hibernate Idle Timer register value */
 	u32 ahit;
-	/* Serializes AHIT register access between sysfs and the host driver */
+	/* Serializes AHIT access across core, sysfs, and host drivers */
 	struct mutex ahit_mutex;
 	/*
-	 * Nesting count of host-driver paths that have AHIT forced off.
-	 * Non-zero blocks sysfs AHIT writes; AHIT is reprogrammed only when
-	 * the last disabler drops it back to zero. Guarded by ahit_mutex.
+	 * Nesting count of paths that have AHIT forced off. Non-zero blocks
+	 * AHIT writes from sysfs and ufshcd_configure_auto_hibern8(). AHIT is
+	 * reprogrammed only when the last disabler drops it back to zero.
+	 * Guarded by ahit_mutex.
 	 */
 	int ahit_disable_depth;
+	/*
+	 * Set when the first disabler observed AHIT disabled in hardware or
+	 * when ufshcd_hba_stop() disables the controller, so releasing the
+	 * last disable does not arm AHIT early. Cleared by
+	 * __ufshcd_configure_auto_hibern8() or when the last disabler exits.
+	 * Guarded by ahit_mutex.
+	 */
+	bool ahit_skip_restore;
 
 	unsigned long outstanding_tasks;
 	spinlock_t outstanding_lock;

-- 
2.98.0.rc2.307.g244b56dba8-goog

