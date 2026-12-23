Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7553606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jOZgN1Ws;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FiHA/fWR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A720240385;
	Wed, 23 Dec 2026 11:18:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id le-XQOFTjbJZ; Wed, 23 Dec 2026 11:18:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 94EDF403A7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024688;
	b=po8ATSzETNBn+C6lvpRv6DlJ0ZnRTUpz+sN9M2OANTfsdCb+0RilmlVsNC+e5HaysLaV
	 5K5P/K1BExuPSxMoYO685Xe7AOlq/YDyAXbp9/NusimOzbCxub1rOB4erJKAyJi/mk1i5
	 fkOY1RVfnHTCYiQpthZwx/Ta7hQFSRmFCnVFgoiOFxupXo4hlk7p64AHCfST2F+x65Ehg
	 PG74+AISPFykb36NcozNCCrk/m2Y/hF+yU6kj0O4+xlJkSTV2x0WAWMt7FTctrxTu4R52
	 PK2DTYP0tymE8Zl3/1o/CPaDxpbWyaY35rncrxXaAhRo3ZYNEykEeTFxx0OnHkSXgyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024688;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ad+8JVESgwWPe8C+RoFCwCB/UXrKOFGQlifcuhwQ37M=;
	b=JP7egNVsgz/N80th7qk9O7WTWenpWjMjm7uXdt5/PecMkd0sNd5DXvDPSk082HjnTFlZ
	 HAs9zDfh4+riv/UG3j4uKMp2KeFJ4yNVa9kpVm8vqWRpQLC/KFqEST6LNEv5DQByjUpTe
	 7pTbVvOu5HCB/jALbauGelb00S8b3m1AsKd2Nl44xQ08c+fzQxAKoFeL5/i/ynw5RZUmt
	 DG4eTMKOpHfQGJsTZ8YKWsteIQ4HBroaY776ZILvMVmtDYYGDXCYKIvA+dR3LrqYPiYDH
	 Jxcg0LGYr1wmayuL3w5GtKSTf6Kh6ihqrz4FT/fVcyzI1B3kP8BPa0Vx6AF1dnHUwUA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="FiHA/fWR";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024688;
	bh=ad+8JVESgwWPe8C+RoFCwCB/UXrKOFGQlifcuhwQ37M=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jOZgN1WsBcIu0GJQHNsg6stZ1q6wVtVFLCX79h7bsQOQta5KPbJfIfBca1NN5y7fQ
	 1KSEKMSle4Cal+2QsfY4jYjXPjvAbeUp8jq5SRchwcSXgT00DZP/4gAzGbe9HkEQAm
	 WwLBvyPHoCi4BHYTYlDcfJkn7tIBaIGGRi+8FTLcyZo752BnSzl99UqRLIYPgrWGRv
	 A57+cI/Ksj7cI+/IcDQ6LbAmrSHHIl0VPK3ZrPmPOKGbAza4PsQpQoGB6qR55FkUHw
	 /SfLye+xTqZOT7SUQ8FmxPMVPMVraK//RbHlz5HbZnQSEQ9w7MFV4fq4yKTWZGfPWY
	 mPyUwMl2PyeMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94EDF403A7;
	Wed, 23 Dec 2026 11:18:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 39F3875
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1FC6640B00
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SjzHr5HuoV1F for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:18:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D03DF4062F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=FiHA/fWR
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D03DF4062F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:02 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKM1xTesiV5J9gKM6xEgni; Wed, 23 Dec 2026 12:18:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024682; bh=QAJfIiDUCQsq9jfqrkIB92bHHIzUjlRIbHeuGFDsu6o=;
 h=From:To:Subject:Date:MIME-Version;
 b=FiHA/fWRaGh6Hs04TPiouxX25SYTxFTdm1LEaPGFOn5Rq0/pbE12VmQG0Grtgdncb
 RY2m68vCpgiPxj8Rl9IWa/NUXB1nFehHFf5oHObRNE6BF5aNrS50g1rY0GIVZFLaMw
 TNlQq8ieS0nW6jZDjdnh01nBIPHQTh77imjuzve172TXZuZoH/wWdGrR4bL60ZqSNy
 MUfpeEt0+plIke32u4IOgduun5XfGLnzwIZMjOym1WMvRdHliYYgosex8bLghy4DTW
 /tgCJu5O8X86Q+qnrtSrAGsOUZDTtqFotxGBjeYYnQ4nLvp3nuqcbawZyeM9PvkPd7
 L8GPLp777cHhQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Wed, 23 Dec 2026 12:17:50 +0100
Message-ID: <f7efa1f8a288db5ccadb320de695dcb8fbebb3dc.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPpC/GASsjIZd1AxzQZDYitfkYWabPsBlCAjyoCZzyqnB7my8Xv33+SOSQOgzyVtQkgsg4vxB5MJZE+BRaSZWZs/N6z6GC5fwPqH2sLQ2cZyVks6IWbW
 ar3sdN0P3o+G4t7yrOXdkhW1vewzOcv5Rpdw3RV7YC1I/ZKbdwcBlTBjke8VKd0dkTRKieEhPuWlKD90nH3Vv40YAt9MoHMoEEjkGOgghqCiJ0kjmGSqVAlS
 FO18zZAgheYATt6Gs7Oembd0wwxy0e7rRjkMpZILOpHKn/cnYKDDVPJXKENF5XXS
Subject: [Buildroot] [PATCH v2 5/9] package/sema-linux: fix build on 32-bit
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver divides 64-bit values with the / operator, which needs a
libgcc helper that the kernel doesn't provide:

ERROR: modpost: "__udivdi3" [driver/adl-bmc-vm.ko] undefined!

Add a patch to use div_u64() instead.

Fixes:
https://autobuild.buildroot.org/results/ea8/ea858b27ffec491c8798ab5768795595af77d983/

Fixes: 562171bf8560 ("package/sema-linux: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---

Changes in v2 of this subset of series 2682 (originally v3)
- Identify the introducing commit as requested by Thomas Petazzoni.

https://patchwork.buildroot.org/project/buildroot/list/?series=2682&state=*

 ...use-div_u64-for-the-64-bit-divisions.patch | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 package/sema-linux/0002-driver-use-div_u64-for-the-64-bit-divisions.patch

diff --git a/package/sema-linux/0002-driver-use-div_u64-for-the-64-bit-divisions.patch b/package/sema-linux/0002-driver-use-div_u64-for-the-64-bit-divisions.patch
new file mode 100644
index 0000000000..53aae41806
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
+Upstream: https://github.com/ADLINK/sema-linux/pull/3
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
