Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273165;
	b=E/4ZD8apaaPYTVjvau1cWDOudi8izCf7HcqncWBWF/n52O+rVvaUaUdqVPGqZYkJZzRR
	 DAjue6jLxuzWQBPBw1t0B8cZEggRhnWktQBfQ5Z48HJ2ncJ4fu2NqYggl4hJvIEnc60eC
	 C/WuVaJnIFgI0NzRY/w34gDuBr7iqyQjEh+nAoFVy+hGSHMDXCY6yk7obFaTfJgg0vwo6
	 1/MZfrIF2URtbun72csdtDb/4TAEW2Yq2QOWAH8IaNuBXNyh5KVEzNFGc6t8GVtHCTP7U
	 cAMbw0rpYeWe3qeyiyzalxernjBkHn0zwAviq9ZI0W7D9Z1QNquBZlm/XpQpbqolcDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Mz7qF0QVE9uGDz3EgBXehbj4GKaeUF/uXMdu7m4eabw=;
	b=CUxZpJ+ruPYU404Ghwt93InbdaS8GRA1lT0nqYtnyr8FUmlAfoStFHiHsEMntdXsVTMI
	 L0FzH/kFdnmeXFnMQ6C6IIA/RiI5t99oLKf4NXqybjvFlvwUngQG3BTa0VnEqfEVwJI9K
	 Pv4TcHXGVGwPEqkJXmGRHASNaNn0uj/0HPhzXsgL23qRJwAcZjCDgcwhW9mKS5+wwdMJW
	 6TUCLhacUBhldk0i9JIffftj3+k3dSN6t7gHgn9wg1Azfqwj2zl4sp9fTbHvv2OM6QXRN
	 tkmxvYkUcCh2OA92mDb37OyOgRWi3Gn8K5o0c6gbl2gA5EKMfSmaykExndYl8y+JcKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qP44Kpvf;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D9B606A31A
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qP44Kpvf
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so5101947a12.1
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273164; x=1798877964; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mz7qF0QVE9uGDz3EgBXehbj4GKaeUF/uXMdu7m4eabw=;
        b=qP44Kpvfl/qN2xnr2oSA38f1UnUSmSP4iUiYJplikefHAhz3ndpJmI3wpXt3E8BCyx
         Jtgl6Ptrsm6gL9xKdVzV5Mhlb3ArJkeB8V6WzmmFkL/NnaB75zsvIekCyPAyZYwZVYYc
         +Atzo1fUW3TIPFWiVc7Dz9twzHmF175OG7TzXcHMStelQNbR4P1g0d2lbrsJoRcE6wKx
         MYksYzlpPJrxkT/PL5pkr86Rt1aseRrLkk7ow3+DRjKXVOpXdnAHBoi7xoj8avjotLi4
         iEjK1tA6EFQg0TdE4afZ3R25CrduCtiMwyHlzy18U0X1IX0JjkMyjndOhrJ1olsiirMl
         fM/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273164; x=1798877964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mz7qF0QVE9uGDz3EgBXehbj4GKaeUF/uXMdu7m4eabw=;
        b=U72iy9xwa19IyTb3AI8wcBRAItV1A8HGfKibmG+UUJvup/ajsMU0A6vJhdpVkRwRbe
         QxjW868EnvqYJvcvqmr97yXZCeUGy5a6wq1aXHnHtPclnCZaOAMZt7PHoGhKXFDosRKm
         ip+NO0HV7NeoF9FqEaKxYWEY0TZB2tqF/9Vf/NbuT91j7zKlYGDVTd2grht+VKb3OMa8
         4LpviQYpCc326ecAGkUn0hQHd2zEUlwDWdeROAADam3tRc1o3VCWDxCnaYYe9YtX9WY4
         akJcNO5cuBbQwOSDntcdU03iY+f6RVvJ1rNhKI1X7BbLku+XX11JdZ1XCJAnm7XJ6QKQ
         25MQ==
X-Forwarded-Encrypted: i=1; AL+hErG8XetzwkIwz7Q3+CV7oWhwyRK8rETdvz1xtFWNm8JyxiruhtgwsGWvetfz9GFkTRuxJ61x16aID7pS@lists.linux.dev
X-Gm-Message-State: AB4q+uHLA1+ijeUqrKQ2tw59YSM1Hbuzid0rbjVcsnQmJ81GlqLvY5ZH
	1KnUzY89VnbneIk49dhlXYEFEL7EA4aCRRvjYakRfpGGKD/7AZXLpdOMXV5+5brKkE4=
X-Gm-Gg: AZFdTZcyJvvRjVIyZn0LvmLSZ17yri4Az2d9ys38oHTm+ufw+oSKX9Hp+ErhZWZQicN
	cgq8dGzftGx+OZho9RUqySJ9vhip6lrrMscHTIU6/aMN2ES/JnQ9hIBgChlnUmiwfOaycDdfDK0
	ASVm7/YLjhnS+1T5DdN0R5coBjY8ANaJpnDuV7q+zD1LhfVTliED1vh5XY/u/zUOc+mg+IHu6qz
	22/KYlInikKXh2wO+qrLNJGm+b1gaU0kQQ8UKCOSza1u/cqFPPf5Q0LaErud+Y3/GY4NgItWHgQ
	0Fle5kRCAmS+qelv+Pp4UU5qtnnvc4jv5fuMCMQVgrVMnbsKvSSalhH9yZuAZ6RPxrAV1mtL5mR
	bwBRL9m7Kvtp7gdVJBJIgVQnwpFRVv5wLQcZ+dwPHWEeq84uiHaY33ADXgbYVIXjxgQPB0D2iLJ
	FkOz+2cgleuOyNYU+uV12YBBLo/Gw8QH335icUP6X1pRwXrWh9jNHI13zE3ombF0we3ZFLOUAJN
	FWMfg+AW7/1wc695MeVdARSebIlZXrxiOXmAycKNxiOIEEhxvSMTtnTt9lf6gKb+04g3YGXeK5r
	1dgGmLrZeXzJHPimyYRNqXF3imDrvg/2OJxEaD8Fsuz3asqCGOqL0ubrpA8syBMdWarXIKD7wV3
	/bBcc8SxfMf1cYFj8Wf5GF83TVeMMQeYDPuh10K4=
X-Received: by 2002:a05:6402:c88c:b0:6b7:834c:ebaf with SMTP id 4fb4d7f45d1cf-6d264cd53demr6338976a12.12.1798273163901;
        Sat, 26 Dec 2026 00:19:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:06 +0000
Subject: [PATCH 08/15] scsi: ufs: core: add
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
Message-Id: <20261226-blazer-ufs-v1-8-b40144510d55@linaro.org>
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

Add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT. With the quirk set, disable
Auto-Hibern8 and read a local UniPro attribute before stopping a
submission queue in ufshcd_mcq_sq_cleanup() and
ufshcd_mcq_sqe_search() so the controller exits Hibern8 to process the
UIC command, then re-enable Auto-Hibern8 once the queue restarts.
Propagate link wake-up failures so callers do not touch SQ runtime
registers while still in Hibern8.

Use hba->ahit_mutex and hba->ahit_disable_depth so nested disablers
work, sysfs idle-timer updates take effect afterwards, and
ufshcd_configure_auto_hibern8() cannot re-enable Auto-Hibern8 while an
abort holds it off. Track hba->ahit_skip_restore so probe-time aborts
before ufshcd_configure_auto_hibern8() do not arm Auto-Hibern8 early,
while a concurrent __ufshcd_configure_auto_hibern8() clears the flag.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 79 +++++++++++++++++++++++++++++++++++++++++++++-
 drivers/ufs/core/ufshcd.c  | 33 +++++++++++++------
 include/ufs/ufshcd.h       | 28 +++++++++++++---
 3 files changed, 126 insertions(+), 14 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 9cc8664baf42..c5269e4a2772 100644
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
@@ -597,7 +659,11 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 
 	id = hwq->id;
 
-	guard(mutex)(&hwq->sq_mutex);
+	mutex_lock(&hwq->sq_mutex);
+
+	err = ufshcd_mcq_ah8_disable(hba);
+	if (err)
+		goto unlock;
 
 	/* stop the SQ fetching before working on it */
 	err = ufshcd_mcq_sq_stop(hba, hwq);
@@ -647,6 +713,10 @@ int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag)
 	if (ufshcd_mcq_sq_start(hba, hwq))
 		err = -ETIMEDOUT;
 
+	ufshcd_mcq_ah8_enable(hba);
+unlock:
+	mutex_unlock(&hwq->sq_mutex);
+
 	return err;
 }
 
@@ -696,6 +766,12 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 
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
@@ -723,6 +799,7 @@ static int ufshcd_mcq_sqe_search(struct ufs_hba *hba,
 
 out:
 	ufshcd_mcq_sq_start(hba, hwq);
+	ufshcd_mcq_ah8_enable(hba);
 	mutex_unlock(&hwq->sq_mutex);
 	return ret;
 }
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index fdf81a921e00..fe1719826a3d 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -4786,12 +4786,29 @@ int ufshcd_uic_hibern8_exit(struct ufs_hba *hba)
 }
 EXPORT_SYMBOL_GPL(ufshcd_uic_hibern8_exit);
 
+static void __ufshcd_configure_auto_hibern8(struct ufs_hba *hba)
+{
+	lockdep_assert_held(&hba->ahit_mutex);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	if (hba->ahit_disable_depth) {
+		hba->ahit_skip_restore = false;
+		return;
+	}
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
@@ -4807,16 +4824,14 @@ void ufshcd_auto_hibern8_update(struct ufs_hba *hba, u32 ahit)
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
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index e10f671811cd..c0eb33845360 100644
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
@@ -1001,6 +1011,9 @@ enum ufshcd_mcq_opr {
  * @pm_lvl_min: minimum supported power management level.
  * @pm_op_in_progress: whether or not a PM operation is in progress.
  * @ahit: value of Auto-Hibernate Idle Timer register.
+ * @ahit_mutex: serializes AHIT access across core, sysfs, and host drivers.
+ * @ahit_disable_depth: nesting count of paths that have AHIT forced off.
+ * @ahit_skip_restore: AHIT was disabled in hardware when first forced off.
  * @outstanding_tasks: Bits representing outstanding task requests
  * @outstanding_lock: Protects @outstanding_reqs.
  * @outstanding_reqs: Bits representing outstanding transfer requests
@@ -1158,14 +1171,21 @@ struct ufs_hba {
 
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
+	 * Set when the first disabler observed AHIT disabled in hardware so
+	 * releasing the last disable does not arm AHIT early. Cleared by
+	 * __ufshcd_configure_auto_hibern8(). Guarded by ahit_mutex.
+	 */
+	bool ahit_skip_restore;
 
 	unsigned long outstanding_tasks;
 	spinlock_t outstanding_lock;

-- 
2.98.0.rc2.307.g244b56dba8-goog

