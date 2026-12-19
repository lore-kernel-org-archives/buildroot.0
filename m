Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F51C606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 12:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WbjtEaIY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bSN9OlFb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 054F841026;
	Sat, 19 Dec 2026 12:41:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id opIvXdRTYK2h; Sat, 19 Dec 2026 12:41:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DE1E740FC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797684097;
	b=jTBFShGFwQnxMqeFluSCZtLTO9Wy9edmfQpy+VPJ72SQwqVW+ES5THgryqwTE/s/uBI+
	 WZDGkJ4gTezC07aw7U7fmiiH9fpDurTZYexgqHukU0Jx6EDKNlbmrucZ5MBjTnsVwFysF
	 DrCeDAPk6fBD0Roy8UaNbf5rymxAVH+Fp1MWbBHXtOJulbQlWtUA/MOUg1okMd6coapUy
	 g9dEEzc6SHBf2g5HQQg8KKsQcabspwOt+VT9UbCz8kSa2kDw6d22MEOJCvTjFPaaZBX3A
	 7M2ntiK2606ZMUv2CaToQcbNwdXd3moAqNRX2S0wiI3MLxl1NN+w6xoCM057SYyQiPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797684097;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9T3OToRQFZIVd6MlUzRvoqjitAx5z3iPr6fa9/csqio=;
	b=GMGuC7HxIWYwtB8Us3u+luDiahU5T9y/9ui7mKO8S3Ian45/ag6O8bviseUmckkcJYEG
	 sGhtfG4MeWb0nOM3PXCQPLElT2Blv48f9LMX4O0yC1o3e8Ml6uyE5Junz5JjG33WChW5r
	 1LHWrK7/+/7QzvfwPVdEN90zoTwbG02gsp9nuQ4n/jB5QLzsm1fWT4TtcIaCWjbOTYdnh
	 fCZDKNy9BZGae9w1KetbPTzcxoox3jrQ3mwhAsp3bbwYjLP4axjxglbViSTaTV/LBhe+q
	 u7XL1Z8gdPQ/J05OPenyjTgwF2eGjqnKnxOzTUhqyrIGSno3FGUgPTua6T81t5VexAw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797684097;
	bh=9T3OToRQFZIVd6MlUzRvoqjitAx5z3iPr6fa9/csqio=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WbjtEaIY7e7PEXspB7YQE7xG2VSn8jjhJWvYlCQluaVRqlpeMyKXZv6CQOlbPhvEM
	 4InLeMRzQeYEGskZX+tpe0SXQTaJnuRd6BChn6eLtaLRComcPFu5/Yz1dcjvfutcEV
	 0zL73lircBI2Q8dBtNpRy4CDpxto/sNr6t4CcETP+mIz9fVq39llce/xq4Lr/h5IFl
	 gfI4wfl3n0Nx69CA+IOASEaoU5wPsFR3BNzUZxfSZO/ziOHMV9StbqGwokui+lUlNe
	 8ESqfyCmrOuyLqWXKEH2b3WIMRtRYXiplnfh3EpRWz/A80yDb+FAVbCPGhuC0j2z1E
	 qeK7DZH9XFxOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE1E740FC7;
	Sat, 19 Dec 2026 12:41:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 09639F3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EF021822C7
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fbTsUVOh2q79 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 12:41:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA47E82204
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=bSN9OlFb
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CA47E82204
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:41:25 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id etkYxtryXW4WdetkZxNSpF; Sat, 19 Dec 2026 13:41:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797684083; bh=nTtK6kJKeI+SKd5rkDER1X4UovOyVGRCzVRP7sclp7U=;
 h=From:To:Subject:Date:MIME-Version;
 b=bSN9OlFbFoinyvjr8yrLH9GThDwfBFP9EqZOKx3THkSa2C4VPmP/nlr1NnC+KaM1P
 5zk2XUdXLYhmO7aAneHe0ciXPO2Yk2WlglvWfG1lPZWrXcswwKToikxHGSjwKc8cOj
 oQU8zoCpvqB56IgpRnQiLJYJEudVwLdHXjElXvrCMDwqOy3qJYM3LZ2nJ/zQD/vf9w
 VigTNvBLZ3YB653WhGbTpL8npJEulrqfxWFX8wjmAuzVhHNQHtQCUx8Ym3c7+3stlw
 Gt285qfhdjqa72wc1dwIXWJb//i/nT3lzD7Ynixey6R4qwvYXjXaCGEsnO6FLuj60H
 GCruVLVfbk7pw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Jorik Devreese <jorik.devreese@barco.com>,
 Thomas Devoogdt <thomas@devoogdt.com>
Date: Sat, 19 Dec 2026 13:41:18 +0100
Message-ID: <31158a13c80d7a316aba26caad3722ab4bd69da8.1797684039.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797684039.git.giulio.benetti@benettiengineering.com>
References: <cover.1797684039.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBR1scd6t7pOJRj50MejnjVZOnj6FRw4dR0+X98BF7GLvyatz+FImK4H/FmPl5BbLRLBQjw0GC14HdtPupUtJNs+gsq+tlv6unPG5UeB2XC3wY6DGWGr
 rNfg85F2ams/mtRNPG2oPv91JvYc8HZ6zKH982lUl+41MXU7jy1e5S5ZwNfi8SSR0zGkYMmg+EzmHgECcAd1uPnkiz1ShZRSr5b8f6yJ7rgOxU1YU6A43Ge/
 /VWCsg56qEDPt4S589pY7V50pC3n8S6spGCe7XWcZnhDOc0G0kqfM9ufq1FXMSsj
Subject: [Buildroot] [PATCH v2 2/4] package/sema-linux: fix build on 32-bit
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
Changes v1 -> v2:
- no changes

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
