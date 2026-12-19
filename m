Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E83B606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iVzIkjuL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HQy8bBy3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 08B084121F;
	Sat, 19 Dec 2026 10:28:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fUwOU-OIdizR; Sat, 19 Dec 2026 10:28:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A22340D93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676119;
	b=OV8gk0qM3M5rnF8dSm4NQoNEwgXy36N/FiV77WNL5qfD0oAfx7YdIgYkUf288TewmUFq
	 yO/XLvIhyDY8rpg+DJin9VZQX7JEkz7zGlCLEmPGD2C1CJ0+yJ/qQ0nRCYtN3ikt14cV0
	 OgM5yW2MmPMf3n7hRrPncV49A1huo7YZWJavQdoxZHYrOjP8N4kcyVmQFDrALEXM4WfKw
	 2VMNGHPZVuZPcf6cgmNmx2zLAuUFsbVVCHasEZiZ0zgzV/IiV1Fsre25xcw1RjuH1KHxY
	 ir8si7/teyR8sDyYPT5uqJe8YKaDw1ZcV9Wq3tpQMu80naZ3CLmZYzYZnVM2/7aMS2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=P94NXs0LivytcqcmVN2aeVJGp0Sslo4yEv5yr7c9S6g=;
	b=HcaNVN3pxr+/1A72JlphWyAhJ3Vd8uFom51j8QCQooZIabIrXcDYwFBmBKxReeIbmgOo
	 JLgt7bpZHbCo/6fHt6Vw9ZTKPWgEh5iwRhAm84CbndGVvxp/+wGP9Lske+X5Zd60U4Ogo
	 nKUhf2Vu44wGwnialCsksUdqGDIs368HnddBHqXiWhE9Y34Si9Js0R+UZdbf36dkP0LdK
	 q8RTs586hHlNuqCtMaQBlarBQmkoAzex6bvT6pl6UEDnMIF/TLXPiQ2eXSCQu8AYak7U8
	 Lr3jMOFNT29AVGa38IPKltMZwpXI68LuBJm2bdPO0TVaI7ep2r4SI54hZm3eyhczw5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HQy8bBy3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676119;
	bh=P94NXs0LivytcqcmVN2aeVJGp0Sslo4yEv5yr7c9S6g=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iVzIkjuLZi0kCO24FFoibuZgSsYl4crav92XtYo0Lt3/yqs0Datn/FVKWKSLBGUyx
	 IOgtoVUXUfp3EEnxIT2k8M9bdBITnj0Ci0mBWPktVzqoJppoof/svknpmabWVBDtap
	 WEip2Qdg+1nDt0jDNCp9zWGcATLNTQKGS0YVMMXZ2yVWSjub4XEIHJb0xXPXPc/6hz
	 e4BARwhtce4MOBqwqJx2NRV3ZbtTl1ZiIhVCAWFRoxYwOtXGboJxTJBvNC3QlLT9bZ
	 V4tihhX0b5xQ+M1Re1Q/5yB+FWl+tMDplnnbWjaClE5Sl7vHXl7SDE0mGaQ3qRlzUG
	 LLp51OPt/Lt6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A22340D93;
	Sat, 19 Dec 2026 10:28:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D735EE4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BD53D40CCA
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id quYFAgeHevcz for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6095D40B5C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HQy8bBy3
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6095D40B5C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfkxMse7; Sat, 19 Dec 2026 11:28:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676097; bh=cT91Bt5KcMNTISTgsgFDaufT0H4qSzIhpDGpsjPnSuM=;
 h=From:To:Subject:Date:MIME-Version;
 b=HQy8bBy3o7TdYwfE+PdubkparFUpPoUunX8phHXFsjE+L+aNCYX7RfXH9mAQ/txs+
 SdNHIzdeCwrvxaEtd9lDU45s+zx5tJcOyqUfhsCPvXGCYe3OwNimD+4MCKJ+wPi4oZ
 8qd/taLVnxDxunz6KY+2kXU51vdROcLwzSnxzkIL76yqVkCDP//hPyLKkOihRmNBPG
 y0QHuENeaGQ2uc6xUxL4Sp6AHAK03jJYW7BG6J/Lb+akRlDV7ojkw9q+evaD7PV4TA
 ZIBPQW2e4DKECg7VK/9Wp6yte51fKE4MaPu0LojjDApHo4sIn0a06spAMP49IXF80l
 a+fUsJMPgaWlw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 11:28:01 +0100
Message-ID: <ec172f407e62c3067874420ee07fd40887abc6aa.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAUg32Nh/AJouPe/ODX10k032YVA4FwS2DAHPCwaPtHL6XVbgA4sHOMZfDfyOcJBQceBfBbasCHWkNLh47p8czNkD/3nb4YqugtSLo0EG47bLe9k/rwY
 ae8xzzdP5H589o4/ipEq4FQ49/lJhq5HlN2IDoc3/3XowieP1eGNmPEFEAJ7hBZYuLexCJg+oaX7b7dPVilcy8Et7GO2KF+/f/KzRBZ86FaukBNd/3AXxoI2
 IMbvQkEAMLDOgGsrezcJbjk6baoqA5Fq6d3tuVZFUv770HKP4wHMFL5llkbod9WE
Subject: [Buildroot] [PATCH 11/15] package/sema-linux: fix build on 32-bit
 architectures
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver divides 64-bit values with the / operator, which needs a
libgcc helper that the kernel doesn't provide:

ERROR: modpost: "__udivdi3" [driver/adl-bmc-vm.ko] undefined!

Add a patch to use div_u64() instead.

Fixes:
https://autobuild.buildroot.org/results/ea8/ea858b27ffec491c8798ab5768795595af77d983/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...use-div_u64-for-the-64-bit-divisions.patch | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 package/sema-linux/0002-driver-use-div_u64-for-the-64-bit-divisions.patch

diff --git a/package/sema-linux/0002-driver-use-div_u64-for-the-64-bit-divisions.patch b/package/sema-linux/0002-driver-use-div_u64-for-the-64-bit-divisions.patch
new file mode 100644
index 0000000000..bf4e433b7a
--- /dev/null
+++ b/package/sema-linux/0002-driver-use-div_u64-for-the-64-bit-divisions.patch
@@ -0,0 +1,74 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Sat, 19 Dec 2026 00:17:32 +0100
+Subject: [PATCH] driver: use div_u64() for the 64-bit divisions
+
+On 32-bit architectures the kernel doesn't provide the libgcc helpers
+for 64-bit divisions, so the build fails:
+
+  ERROR: modpost: "__udivdi3" [driver/adl-bmc-boardinfo.ko] undefined!
+  ERROR: modpost: "__udivdi3" [driver/adl-bmc-vm.ko] undefined!
+
+Use div_u64() instead.
+
+Upstream: not submitted yet
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ driver/adl-bmc-boardinfo.c | 3 ++-
+ driver/adl-bmc-vm.c        | 5 +++--
+ 2 files changed, 5 insertions(+), 3 deletions(-)
+
+diff --git a/driver/adl-bmc-boardinfo.c b/driver/adl-bmc-boardinfo.c
+index e988a46..0313e27 100755
+--- a/driver/adl-bmc-boardinfo.c
++++ b/driver/adl-bmc-boardinfo.c
+@@ -1,6 +1,7 @@
+ /* SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause) */
+ #include <linux/module.h>
+ #include <linux/kernel.h>
++#include <linux/math64.h>
+ #include <linux/init.h>
+ #include <linux/platform_device.h>
+ #include <linux/fs.h>
+@@ -259,7 +260,7 @@ static int get_voltage_value_bmc(unsigned char ch, int *pValue)
+ 	gain = (buff_gain[ch * 2] << 8) | buff_gain[(ch * 2) + 1];
+ 	vol_val_fl = 3223 * gain;
+ 	vol_val = vol_val_fl * (buff[0] << 8 | buff[1]);
+-	vol_val = vol_val / 1000000;
++	vol_val = div_u64(vol_val, 1000000);
+ 	*pValue = vol_val;
+ 
+ 	return 0;
+diff --git a/driver/adl-bmc-vm.c b/driver/adl-bmc-vm.c
+index 18d0c01..3532990 100755
+--- a/driver/adl-bmc-vm.c
++++ b/driver/adl-bmc-vm.c
+@@ -10,6 +10,7 @@
+ #include <linux/regulator/machine.h>
+ #include <linux/module.h>
+ #include <linux/kernel.h>
++#include <linux/math64.h>
+ #include <linux/slab.h>
+ #include <linux/cdev.h>
+ #include <linux/version.h>
+@@ -124,7 +125,7 @@ static int adl_bmc_vm_get_voltage(struct data *vm)
+         	gain = (buff_gain[vm->id * 2] << 8) | buff_gain[(vm->id * 2) + 1];
+         	vol_val_fl = 3223 * gain;
+         	vol_val = vol_val_fl * (buff_hm[0] << 8 | buff_hm[1]);
+-        	vol_val = vol_val / 1000000;
++        	vol_val = div_u64(vol_val, 1000000);
+         	vm->volt=vol_val;
+ 		strcpy(vm->volt_desc,bmc_volt_desc[vm->id]);
+ 	}
+@@ -246,7 +247,7 @@ static ssize_t sysfs_show_voltage_log(struct kobject *kobj, struct kobj_attribut
+         gain = (buff_gain[voltagenum * 2] << 8) | buff_gain[(voltagenum * 2) + 1];
+ 	vol_val_fl = 3223 * gain;
+         vol_val = vol_val_fl * (buff_hm[0] << 8 | buff_hm[1]);
+-        vol_val = vol_val / 1000000;
++        vol_val = div_u64(vol_val, 1000000);
+ 
+         return sprintf(buf,"%llu\n", vol_val);
+ }
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
