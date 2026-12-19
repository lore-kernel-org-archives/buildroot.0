Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D89F606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=he3/dWLL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=INdIwN1V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A97E40B3C;
	Sat, 19 Dec 2026 15:33:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FMsmeNZfWhxx; Sat, 19 Dec 2026 15:33:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8A39440B44
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694391;
	b=rXfaTLDUkTL3Y+Y7Pxb/pva8UL+WvKI47AOOBu5iGbDVH+ATlBIsh256cNjg8t1Smw7k
	 2/Wr8pMxOgvJGeMnRdxlnelK2Xw4/mEnoufwyIfXHnJFwlUlgJpsa9eEgrAPNhUpZsegY
	 s/ytrkXfvJFSLiT9amE4K2Xt+xDLZ52Ld7ZPb8rGuI/Lc8YDOqOJF6NTTi+XCEy3QueQw
	 dHBVQ9WreCLlm5MPtLj44JBBtSbOc2SpzzvXokurg24Ka1GY+iUizbcceBj0VFaKHEM8S
	 QvAQ6e15DdsUCKQl1U/bSm4ZpgMLuWzlFTVbTvp3JZA9/HTRPtqyNP4qePEItmdP5OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694391;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=DIhFtUczvpA+F2d9mFu+3AblpP7ozDkO3T7v6RXsxjg=;
	b=sY0ZvhYOr+B+O6BDsnUfZSBgCclrePaqpI5bxGPgrf19fbmJJPiy3ewjxhMZuTZdos/4
	 gKhtNQk+yHaXlLefgTvdCgfQ4b8YT4lyzAOS2rH6nA6YQ9goHRvGZnYpFVg3+tMxKkGn0
	 GpnIUF6UeTZzORObEfQqe8DUt7eVrJ7H+HaC/NQoB4IhSlg8U6JgNFdFG4z7ZKwceRIyi
	 WcY1HgVp5rPVUWYw7UB8xbtkJ3XIBglbEIAkrcNmDUgcDV0R0+aXtzeD4GVYBjf4DRVq5
	 qYg4x7NrGIC7tp3+y5iiT7evGtEdVMAGqi6kP6JBJNdxIaPULNREtyYMgP5Crzthh6g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694391;
	bh=DIhFtUczvpA+F2d9mFu+3AblpP7ozDkO3T7v6RXsxjg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=he3/dWLLDGhXzgYJCqQcppFjdt3lHOFUxB10SO9W6g8UTzQ+4WvnZj8kFB7xtn2Kp
	 V9P6/PrGfIQxpKQggZ/hE2UzKgFY17ANizhnUz2C4edrqiGkV8toa10gTCKlZyI1X0
	 iRO9+VloXEemoaOHZ48V4O1hcmoFVtjNCVmmHGhk+3og/iD7sM/7iy3qy4iyNPmgte
	 s7zwgXNj3mBF/ieT7b74za4SGDY+w0E1sCjBrZjL8Nza7FDropSOZQl91gTCTJh7Qh
	 v2piyu+qIDZnNCFaHKKnaBaYSU3BdbjknlCaY+OJWVvl2ihjiRvUMwDVTPJY0buE1d
	 XqvJ/w86WNfww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A39440B44;
	Sat, 19 Dec 2026 15:33:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C3186C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2E2AB400E6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aukSc0gOWeU4 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F36B3400B5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=INdIwN1V
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F36B3400B5
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:58 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQcxOEgl; Sat, 19 Dec 2026 16:32:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694378; bh=aTWxZl6ytbo4VDQhgVOpHCscxAqC7+wvE1wJWHfpBRU=;
 h=From:To:Subject:Date:MIME-Version;
 b=INdIwN1Vi4T4hUzzBvsckq42S5dfAc1+JyafoXk1J4xCryaUgA4BcImGQ5uHlZVxU
 6V8s4hresnGYzzIPBplE6wS3Ys4I3HxVqVZ9VbuuARYWu+txWoWNu0QTsrdcBaPcdS
 5t+KGXNM/2Z7G5Xw+vTaVsM0z42Yn6Ompyz3QuZTKCjGejPV+HcmA7jZRbJ7yV9WW+
 Tg4LZ66WGAiqjj3pqr/H0tzgcYPFfhT+2m1+VDckZhuwxfDSjylozc/1Q95cZhCwGv
 x3hMp5GEFa6tdRqlpJTfIKlGsJ3m7wirPDjk+rRNkxGzVER/ke2M3B/gN1qvSqqdds
 7NIQl7VAxj4HQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 16:32:42 +0100
Message-ID: <1c7b051b31c438ab369fb23737bccdb1a266267a.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMblw6nX/pibSwpxvzaf5JEdcHKnHLrIMZIn5d3j4oaB3V9iYyLPpr7Mtoi/1QHCetfvz7dtZjI44ocPD6qdyX2lp3XHsuZRArtRwy6rrP4rib9LgMlr
 ZCOo4hwbuLVvzrfR4zE3QCOUPxpxBcn5vBx1EEbNIQKmOHdvii2nFWcMgJuDubt0NtpoC1CHgth5JEgCijERb7sYEJbxiy3AGkiBP6Jkz99Sbfp6mEmBvKCL
 BJHloXWzHnHA0zYgduug6g9oIKuIoLamIjGvUurMBKJdXXI9Pp4HUxT0xbLGjPW1
Subject: [Buildroot] [PATCH v3 11/15] package/sema-linux: fix build on
 32-bit architectures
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

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v2 -> v3:
- add the upstream link to the package patch

Changes v1 -> v2:
- no changes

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
