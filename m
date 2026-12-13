Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EEF606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 10:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LwRbePaY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=CDIhH324
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ABFAD60659;
	Sun, 13 Dec 2026 10:48:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZeOIdjSSt3nt; Sun, 13 Dec 2026 10:48:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A2D4C6069F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797158912;
	b=PU4/BSdAUcf4RzEHP0i9atar1hERQKBKZGnPqO8ILPXTquEZrGLMPwj47MYiuJZvlE5P
	 iiM8ZnPQNUS6T99zL3QilgD6Ur1qdU427SPQZ7TbnXVHVK7MzjIHAXkI45n5OMbk6O6P1
	 qtMRxBG6K86RWac6jJQ56wO/GC0gZBNA1+k9CLHlD4wQec+HOoHpT1yeDvNRwPaGdWh6s
	 lBq9ruGBVST8IoR+FMk2amt3QCzDZGOio80OHGnuAMqy5Hw/7FjDLSQC/Y+tprc86f/PU
	 N1JkiYO/bgTKXnnNCTeDWB7ZjzxFU9eJndFGd5aUmv2v4QvZXQPP8JbH8dBkPSHDzKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797158912;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=KTVj/FpX7/UdopT6lAV0+mPrTkUmrWvS15ew5B9vZPI=;
	b=pnKRBSe7YNlg0KWD46tlBQ4WzAo4xURH378ZMTsLBLDP4pR38Z6m2fxyFx8sfy/x2PUj
	 kraQOIZ1UDP7EYs+p0nj2m/oqUQnIrDatsIEAuajvDwTEtCVe6d79Uxe+PHOO7p7SvWe3
	 FEaZTh5KeSrH0AUFHPUz2pQ5u643hk18TRJjDK8T58e4kT4PX28mo53cUlPTo46JnWY2F
	 fdti+sp8sCmD14ja5pOLy1jZ2QnvPAbbzPL7dqd6DTCrcS+c5PipaabbZPz6oDiT4RNqz
	 skdsq7MU74hvHg7BUin5xWakSdaFuBio4N8d5Vh7j7UbIKJF537UJycUxG03Sen9oWA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797158912;
	bh=KTVj/FpX7/UdopT6lAV0+mPrTkUmrWvS15ew5B9vZPI=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LwRbePaYtAQ+VxjJqQV1WCM7aIQSbDFgzoHjxh4r8kBp+WkQIORr0UdNVYh42ZAGd
	 oLAzGXZZWe3u16pO8fKaL/8C9ZxMr12lB1tdjCvF2kmX9d+LqkcuQm8Ab0ZyBp8pl2
	 uQ31DTZxb8v58vFg+SF0P+iSsgwVpHYAmj5L48gxcc1hac4UDlTb8LfBFPrQtHwvc1
	 XnFT5IGhqDaTWzWKE/ENneX4/2ledcSL1yRJBhECXpzCk8P4iYu3pLxsk59c4fPzYl
	 4j169iLK2lJOYs1FA0sVvd99gCXjsP00Rt+Al0nF/Jn8qP1+5cDnxY2EKUWTIBuFzl
	 iizw2rkowJz5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A2D4C6069F;
	Sun, 13 Dec 2026 10:48:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C80DDF3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:48:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B8A1740651
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:48:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XIPNW5A50CPh for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 10:48:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 54D834063E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=CDIhH324
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 54D834063E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797158907;
 bh=KAoSPOcAO4T8PXf9bFUPQvmblF1Pdf18fCkl4kBL6kQ=;
 h=From:To:Cc:Subject:Date:From;
 b=CDIhH324pA9gB7HFs7Yv7+hN68+1wHjLxKbJp+70h4LO7GHRlvvUPIkP2tKHPy3jO
 b5ecaQIr6LTBEa64TShlnwRSmi7e39DLKU7yjQAIMFYPNkFn5boafcIB2mo2uA0k2N
 JJM8pJabl0YUao1noF53yoXhAhZrD5W9jl6U+S8V9xDzN/Du4QiOC8FI6QFnKkfUGk
 rutFDM71RXpQHfPYofubu6q/WLXjSbyn14NGSZXO0Wdb1p8uu9CFSgIytco5KMdgpu
 u5613GHMQMpl3gwucbeJpwqazzzVPHfFTKohOawNSG5wHlkch1+oMruowA4L7RXfZe
 AjFZDtOo4YaEg==
X-KAS-Sym: v3:f51bdf72230551df:BHJaPRi1Hk8IicgBgwiCG6D6DtwjGFyaOZcdMz9u+NBJU
 B8F7Wg4a8bIwaVp0JZvbmj5FoCeh9Mn5JMoKjXv6ByGr8oAY5JpcVuk7w24AmmJux4fXoLYm5Du
 /x/itmGwv5pwH+/liFlaZ0WLpfN2bc3Wg5lve6aR+Cl2NqshV0aWuOiFzM6EH35UC5JxmxgWXO1
 VLUB/tIXjewJnCY8t4zmrUsLCqyiK9Galwu1A623L94ScTnhGcUt53R1Tzn9xtngaw0TFe27AeU
 NrGFSNqh0d+aeRGtLKvmEAzsj75yNkotWpOz1RmEclaiLYJUHvAAjq+zV8c5OuLhab4xIQJg==:
 xirnI8OPkzuzPhIIb+hBUwqwd/Ucvo8drIABxnVbAo9sKcdS3gAC1jud/pAF9QwJ0EpxgyXO0El
 2luaRI2MrgArQtgUhQvwBstvz1YFZZrZP87e+rs4AmaAh+0cPs7K+2IhtJTILSb44W9vnmnt1cS
 PeI6tVYmuzJ6A+XnytB1nSKcylsUFDx0NtSGZF2p7uH+ElSYooQsRf+9+VQJaKKF2OmsjUNTObp
 oGsI/kIgi/+h99rCZD/k01ARmzD1JBKMEvKVaP6ermfb0pl6X/TcYkBMjiRp5tXnz9CUM0KgzKR
 ZiQQK6wUpMEEwa55cJGIyTzDAAmZLgZKZuzWk35RuU4Vvh8yOS0aph7pvCj4soG5cO0Y6i40rZb
 C6RIWaK9JSG40kSLUPngLBdeoiXPtC189uXH9StS8GFca7KyHaY8QdeHmCbFqeQuGIvAyCyh2bF
 UswvBLzdAdARLRxBuJYEAHtveAxRZ+m1Od2cUNu4uFDx4EtN83ZimiPO0DLx9aMyyj55+WYAT5o
 Px5NmxHrNHYuhhtp2SruYux36nCHPqb/OH+lEyWIHMzA33PNZPH6kSmOoau6RGLhI9xAASjakv5
 WdmF3A==
Received: from fli4l.lan.fli4l (p5b3a086d.dip0.t-ipconnect.de [91.58.8.109])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 25C1EA4C3854;
 Sun, 13 Dec 2026 11:48:27 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:58648)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xch7y-0000000080P-2oOv;
 Sun, 13 Dec 2026 11:48:26 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Charlie Jenkins <charlie@rivosinc.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 11:48:25 +0100
Message-ID: <20261213104825.71489-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH v2 1/1] package/pixman: Don't require vector
 when BR2_RISCV_ISA_RVV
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Charlie Jenkins <charlie@rivosinc.com>

If -Drvv=enabled is set but the toolchain doesn't have kernel headers
with vector support, pixman will fail with the error:

"RISC-V Vector Support unavailable, but required"

When BR2_RISCV_ISA_RVV is set, let pixman decide if it wants to use
vector instead. Also add upstream commit which fixes an error in meson
detection as suggested by Giulio:
https://lists.buildroot.org/pipermail/buildroot/2026-December/818308.html

Signed-off-by: Charlie Jenkins <charlie@rivosinc.com>

Fixes: https://autobuild.buildroot.net/results/92b/92b9bd978be699fb4b9e1e10693260b8401a5772/

[Bernd: added link to current autobuilder error, added patch 0001]
Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
v2: added upstream commit to fix meson detection (Giulio)

Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/f266868219917ad48d8a023d47d33322547e28f2

 .../0001-RISCV-V-Use-syscall-directly.patch   | 64 +++++++++++++++++++
 package/pixman/pixman.mk                      |  4 +-
 2 files changed, 65 insertions(+), 3 deletions(-)
 create mode 100644 package/pixman/0001-RISCV-V-Use-syscall-directly.patch

diff --git a/package/pixman/0001-RISCV-V-Use-syscall-directly.patch b/package/pixman/0001-RISCV-V-Use-syscall-directly.patch
new file mode 100644
index 0000000000..6eff253562
--- /dev/null
+++ b/package/pixman/0001-RISCV-V-Use-syscall-directly.patch
@@ -0,0 +1,64 @@
+From 8ad51d4555b6a14901f09cb537a98db3c60ffcbb Mon Sep 17 00:00:00 2001
+From: f wasil <f.wasil@samsung.com>
+Date: Wed, 30 Jul 2025 17:32:20 +0000
+Subject: [PATCH] RISCV-V: Use syscall() directly
+
+Upstream: https://gitlab.freedesktop.org/pixman/pixman/-/commit/8ad51d4555b6a14901f09cb537a98db3c60ffcbb
+
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ meson.build           | 5 +++--
+ pixman/pixman-riscv.c | 4 ++--
+ 2 files changed, 5 insertions(+), 4 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index c80df28..a4f695f 100644
+--- a/meson.build
++++ b/meson.build
+@@ -374,8 +374,8 @@ if not use_rvv.disabled()
+         #include <riscv_vector.h>
+         #include <asm/hwprobe.h>
+         #include <linux/version.h>
+-        #include <sys/auxv.h>
+         #include <sys/syscall.h>
++        #include <asm/unistd.h>
+         #include <unistd.h>
+ 
+         #if defined(__riscv_v) && __riscv_v < 1000000
+@@ -384,9 +384,10 @@ if not use_rvv.disabled()
+         #if LINUX_VERSION_CODE < KERNEL_VERSION(6, 5, 0)
+         #error "Minimum supported kernel is 6.5.0"
+         #endif
++
+         int main() {
+             struct riscv_hwprobe pair = {RISCV_HWPROBE_KEY_IMA_EXT_0, 0};
+-            long result = sys_riscv_hwprobe (&pair, 1, 0, 0, 0);
++            long result = syscall (__NR_riscv_hwprobe, &pair, 1, 0, 0, 0);
+             vfloat32m1_t tmp1; /* added in gcc-13 */
+             vfloat32m1x4_t tmp2; /* added in gcc-14 */
+             return 0;
+diff --git a/pixman/pixman-riscv.c b/pixman/pixman-riscv.c
+index d8e9e32..350824d 100644
+--- a/pixman/pixman-riscv.c
++++ b/pixman/pixman-riscv.c
+@@ -31,7 +31,7 @@
+ 
+ #if defined(__linux__)
+ #include <asm/hwprobe.h>
+-#include <sys/auxv.h>
++#include <asm/unistd.h>
+ #include <sys/syscall.h>
+ #include <unistd.h>
+ 
+@@ -39,7 +39,7 @@ static int
+ is_rvv_1_0_available ()
+ {
+     struct riscv_hwprobe pair = {RISCV_HWPROBE_KEY_IMA_EXT_0, 0};
+-    if (sys_riscv_hwprobe (&pair, 1, 0, 0, 0) < 0)
++    if (syscall (__NR_riscv_hwprobe, &pair, 1, 0, 0, 0) < 0)
+     {
+ 	return 0;
+     }
+-- 
+2.53.0
+
diff --git a/package/pixman/pixman.mk b/package/pixman/pixman.mk
index d02bb0a260..6157ee0b47 100644
--- a/package/pixman/pixman.mk
+++ b/package/pixman/pixman.mk
@@ -67,9 +67,7 @@ else
 PIXMAN_CONF_OPTS += -Da64-neon=disabled
 endif
 
-ifeq ($(BR2_RISCV_ISA_RVV),y)
-PIXMAN_CONF_OPTS += -Drvv=enabled
-else
+ifneq ($(BR2_RISCV_ISA_RVV),y)
 PIXMAN_CONF_OPTS += -Drvv=disabled
 endif
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
