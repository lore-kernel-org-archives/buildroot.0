Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5CD606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VwW2F0FG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hrsYaCur
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 349A040D2C;
	Thu, 24 Dec 2026 08:06:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a3khVU87TYut; Thu, 24 Dec 2026 08:06:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1DD4640D41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798099601;
	b=L1DDWbRcjNlhnMiNiG+ekkpOXfkHer9CvvUhdjnZMinKfBXdSfEhRqSVG1ZkBdR1CEqI
	 FQTuFCXbEEZk389K16NgBr9MKqgvh8zm+fINsTVEez1VuY11zJJZ4s4Gp0M52tih2rlw0
	 R1scGWs0Brkn2T7CpbZnWsbHTBMQScex/H2MMJM6RgDp7J8iN2aABTb3kcMSDKIrpuajM
	 LYZy6FG/7dY9hZdqXZJgS/peSvYwyshkTuT1+17or36YzcpHH90ShMAXaqDGajFq7QxFK
	 YdHXKD8ryilYkGihW0b9nQJoZJE0VdMNc5kf3pMuzWl1yEzaf8wBDbon8el2tbOsQfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798099601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vt0nvayIoc8tyzLBB9LhwuocrXezIdTdsVuedEg++cw=;
	b=CjnBXKWFnIMiHomqM2R7DIfHZLatJ+mVF+HyQpGcmhAn1u/6jSqpgAyr5Qblo3LcRNDJ
	 PANQxkZ9GoYyo/s1l8yPTFVhchvvtdab1CFtZ61sS2dj0285AtcIrIKGXcOU/v+C6RnpM
	 3Qqx68OHLgm0cazue9LECTfkUcUucuTcVFdmNF0C2IokmZe63jm5PCc7NTrn3U4OJYBfM
	 YM7Fk7Ty9JSLtKzcUDJyWt6kDsjDHEF4aNcnQ2p9XUOd0R5o97kaviU9MNyPouWjYAA4W
	 ItLDF93d5bechN18aBKnXq6pNLmh4KwBnrMfXofAXPhvI7qZ1tH9b4m4xU5K8mQqHMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798099601;
	bh=Vt0nvayIoc8tyzLBB9LhwuocrXezIdTdsVuedEg++cw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VwW2F0FG5PRQsf+TxGpd3c+R1udJ71vyAIHP7RuIOXHYXWPoXWQ/r2WgIcVPp8IOV
	 twKPhba8fm67mCPgRjgiyDoD3otonO5RO19OPCWYMZF7j3bWJVt/6nZXJq8ffln9WX
	 YA4bgoD4TQrRZBvvuhfrgUyK/CjHNyGQWr7q5UGbQ4r3toWvLjRSHxjUjDq1+OyzkZ
	 Uuo9GliWjWhEiv3LApQqVDxQmrwBWdAhsl53wxM1xNtaBWu18gPlQcZYp4zh5R1vrS
	 iQFVAxIxoFKDTel8B4Qjs17ZliBiu+QWYhLXwgrdC4GHFGHlhluvOlRzN07M/RVHrO
	 sXodd5Ky7GOYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1DD4640D41;
	Thu, 24 Dec 2026 08:06:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 86CDB3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 69D23401F3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oapBTvpwGMBF for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:06:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 44E024008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=hrsYaCur
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 44E024008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:33 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdqIxFYmT6VShgdqJxmZ8v; Thu, 24 Dec 2026 09:06:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798099591; bh=mho+u4li/epFqoj2hgTIDgEtYhWtMj2/WOh8vyrC6l8=;
 h=From:To:Subject:Date:MIME-Version;
 b=hrsYaCuror4BqdliQPVupSoXnPgH6lP3IA6roWUWfxZedQWW8q5FfT8lptLiI1uUu
 W+4La067l1N+8ohpmXOPSyH/CClJn8eWWRZP2Xxt/L8ciFVxowaHBDTv6ysx6BUP8n
 bWZJpttmXn995ryeb3IYbeKTzrISTr5N1bvdtRl5I+Ir/YhhNdbPq3O08zqzwD+ZRA
 K8rEOOKpjNkhXkl3BVv5Y0ussmggS0/PMQpkxftMfVzlPnrximVWSvejBP3hihrMpF
 Ql+aqls67kziWbA+ydv+9md20J17akYsdc6PzhEQCqUEmsfPaDo8l/jTFY2uV1Gdag
 5R0xidrIrKozw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 09:06:26 +0100
Message-ID: <20261224080630.1883925-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224080630.1883925-1-giulio.benetti@benettiengineering.com>
References: <20261224080630.1883925-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK/DxJ60DZ2OzYBHClSxt3IUd+T6HBJKQ9y2r9o7VUWoW1zy0fBLzkGP9ALTZqeDjKYm3kshH76p+Hg5ozp3cm1V61XsfhrNhZYFkWFVdtIdY/x1JkeP
 Y9sjkVdAHUU/FlXJkNFA6LcLzCwSdQQIA21jtUy0alPGVMrMi2hHLCr9JNMuBTT3uT1v/v99EcQmk2ODjmGOHhw+UGPj/KeUu5irTELD5IuLhyrwLVNaShxH
 7k3mMitORyfrI0YRnp0ViSmY5oeR+AQulcHYISeK74Q=
Subject: [Buildroot] [PATCH 1/3] package/mali-driver: disable panfrost in
 the kernel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The panfrost driver of the mainline kernel supports the same Midgard and
Bifrost GPUs as mali-driver, and both match the same device tree
compatible strings, such as "arm,mali-bifrost". The arm64 defconfig and
the arm multi_v7_defconfig enable panfrost as a module, so either driver
can be probed first. If it is panfrost, the GPU is no longer available
to mali_kbase and the proprietary libraries can't work.

So disable CONFIG_DRM_PANFROST in the kernel configuration.

Fixes: f3ecd9ea4a40 ("package/mali-driver: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/mali-driver/mali-driver.mk | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/package/mali-driver/mali-driver.mk b/package/mali-driver/mali-driver.mk
index 9fde901bbd..2f85b35f66 100644
--- a/package/mali-driver/mali-driver.mk
+++ b/package/mali-driver/mali-driver.mk
@@ -11,5 +11,10 @@ MALI_DRIVER_LICENSE = GPL-2.0
 MALI_DRIVER_LICENSE_FILES = LICENSE
 MALI_DRIVER_MODULE_SUBDIRS = r8p0/drivers/gpu/arm/midgard
 
+# Panfrost drives the same GPUs
+define MALI_DRIVER_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_DISABLE_OPT,CONFIG_DRM_PANFROST)
+endef
+
 $(eval $(kernel-module))
 $(eval $(generic-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
