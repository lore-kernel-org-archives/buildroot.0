Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758B1606A336
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a/K2ZpYy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=k9KuzhGt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 471F040A00;
	Sat,  5 Dec 2026 18:27:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1DyuXvJpEoLF; Sat,  5 Dec 2026 18:27:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D55D1409D1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796495237;
	b=Ost4Cf8wLUFghdLQY0/fvRD/h0Wc2dd/+kuu0Iua7CJoPYH7gKwsgO3wqmGymBX0c7eR
	 nTd1WUgdHhW5yB+CkEPeE8txCFGyCwUEwH+tY+iMB+MVbF7XXiSqsK7nswCGNIKyGwSkH
	 E8bWG48X707Wc2Hy4AHKcgqFppc6bA21G/e1ACc4xH/mp6QvQ/wyXjFLMR609lcOIQDkc
	 oM0jNWEzekDorQRfkq7fSdlUIh/xqHR0GjSu+33KrTBZ8Lu5Oz3/wZIJCM6+7GFTiUZVx
	 H900p6j8Ajx1Kz8PcLPwpe6ymg7J3s8imdHunJI7w6/JfbCkRRM0GbRbfSkKRTyLBsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796495237;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wzFfgohAXLCfr+HI1aq1EAo34UzR/zFec6ijwKwljvs=;
	b=VZcss01SNY2hNHs0USVIC8s6tZ9oyaggvg5Zm79ebZ0lHGPJEcF/XcB4M1OXanUJUiDA
	 LY+WnwhCCewCQPcLheedCiIniQI1J6D6z26JvlTb0m/OwOe4jfSlgPIusnuoWgnJbx631
	 ondlNdXw9BswOjC6C8jAULavZ3lLWxy2zxaMhENeK+EIEapWWHq0VG7iGUGxl+VDS5AjH
	 RxQ6kddKXBH9ZtIHO400/cg7t/QquZsYmDAhFnBpwu7DIQLYySYTkShOMY7c27J6ziFRH
	 sOaLRdLgGA25u1KiPyP/sl6CmWyk3r2yK4Mi2MAcIZigQIsXiksXMuEBf+La/KZ9VmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796495236;
	bh=wzFfgohAXLCfr+HI1aq1EAo34UzR/zFec6ijwKwljvs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a/K2ZpYyhjklBsBFjO+zOi5cJWCjnsefQ+axUcypeBnlGujuyLIdV28I68ZlthLdp
	 lwAOjk7L5YfsoBwwDz65kwzySK/06qTlKE5O/+iKjhszkha3aE4Wr1FPkuvpnxzGwD
	 xH0QScjLgYks3PTp6FTRneXhq5vp/gUz1O6UqxSsDqklR7JaqIRqDnCmmYj1QHgzUY
	 46UQhXP6mxnKZphJUkHrY+wvDekiiW9AzRfb6fkqos0bTsRPl3M9EuP7pMS3+fvS1h
	 D88z1JNZacPFGtM0nIym1qO+YU5SaImaAeC5cxm1BI/YYfRwEVmsdCt2Vgud1r9Yib
	 SMzRT238r/JJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D55D1409D1;
	Sat,  5 Dec 2026 18:27:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EB217325
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:27:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E811A60664
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:27:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KVXAZxMbluhk for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:27:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 04B3560660
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=k9KuzhGt
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 04B3560660
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796495217;
 bh=RrHSyQRnzoHVOMD0l9kEiGhdeaULqJN/FIs0g+vBwhA=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=k9KuzhGtF7ax4oSOviUk45Bm28t6A/f8YhP9OBOCfbhON3pWwRIRiLTRPmLh8gPzE
 YdXdoDd+ryOFHN2/kUvVsguH9A/ZXXxGQs9CqbcOWNAgOHjoVzt5wa6cQ5xiqd9TnT
 Bxaz6LG1EwYFkjEMpNRafXTS/mnYmZGTGlFZN/doRH6du9+jWDfWNkEzRiKurPnxn/
 MLfwxrIdy235P2q5v7uct3LkHYPZ42zeXoBeZFbkxCYvUwoEvO1Q5uXgmGB3R7f/3H
 foGr+gUy1Y+VfZ8rSQPgyF5n6yw08pTRtGmTYuChFvCgX5LWR7No3q1yW2v3HYiVp+
 v8sfZYYH9HKkQ==
X-KAS-Sym: v3:f51bdf72230551df:gM0kw6hbiEaDxD+dVazrzDKulGbFXDox4xk0tQnwkaFEb
 cFVK3lDZIclZXF7VAXaA6DdVkATkjF3jI5ifUvN0MnCKwczKS2OxJJKSfnMDbsBt6Qy1U24oxaP
 Y0LT4OpMqFKdTFHXukh2drckH5tbA1H7HH53QArn+9LJwiIEYa0bSQGtpnVc71S6AMQI42D6XW3
 lvOte/G9LLQIFnYjykE8Xufgfii0qpy12Hc1BfdUvlGgKks4V63whiIITixYDSSXrKhGCtbvGwU
 gOkVL+InsDXAV8gxLLELDg2/qkxGzida51cRB9caNXNiDU/bYonm+AgADzUOSJVs4fel9Rrw==:
 pemWVbPZp9mCLeL7t6s3a7NScSAJQNc1RQLubp/dFl82Rv7aLs+HbBOKwtKMR2oC1vx6LzRr3Ak
 JREcVl5ScRH4BwdK2MGTJWb2v1FTRbo9lA0IY7VUzh7+Arc4kvWPhgxD+AhMQCCgmdVle5O+1ik
 xBiCbku6kobaFGSSPlEkgcXPlWNBDBHl/WQFvpvkOIYHfxzxeN4AVyrnYv/9hdl67vA6O+4uSUS
 AG3aHA54UzJisrHKyWEp0qnzqGG3vKIAV9Fkq93VKljiU6VAzx9eMw4U8D5aAdJ9mKHgBRsoSee
 6c0SySWfMGPmPnTlD2nvp9AITEKvA2ZhrbVdnEyCZj4w5UaMXtkukasW+9I6/RozFZQKBxee4Ss
 bw7eg17V3eQVYDOQSHHsTjMxZDRCypLhY7EBLrySbptM5B9P8rUWahfHo75EuFqGUG718/KK8lZ
 57tYqkwn+dvczNGh3g6A575BopZGlVfWbmzJE+6SrmYKbQbCcsfg9E2IoiTu7GnxQJleUAcsQye
 dag0iguUOBCAkgRYJlGmdZVtEy2a3heG+cT1gH5LNU98duTy/WJPPKVwJNQ3gXHsTeyyQA+pnW/
 C66p
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id F3839A4C5A32
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 19:26:56 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:45202)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZuTI-000000002PG-1XfB
 for buildroot@buildroot.org; Sat, 05 Dec 2026 18:26:56 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 19:26:55 +0100
Message-ID: <20261205182656.559500-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205182656.559500-1-bernd@kuhls.net>
References: <20261205182656.559500-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 2/3] package/xmrig: disable configure run-time
 tests on risc-v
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

Upstream commit https://github.com/xmrig/xmrig/commit/f661e1eb3070426c74b8efe0062f6b011711fc29
added run-time tests to configure which fail when cross-compiling:

CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
   RANDOMX_VECTOR_RUN_FAIL (advanced)
For details see /builds/bkuhls/buildroot/br-test-pkg/bootlin-riscv64-glibc/build/xmrig-6.27.0/TryRunResults.cmake
CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
   RANDOMX_ZICBOP_RUN_FAIL (advanced)
For details see /builds/bkuhls/buildroot/br-test-pkg/bootlin-riscv64-glibc/build/xmrig-6.27.0/TryRunResults.cmake
CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
   RANDOMX_ZBA_RUN_FAIL (advanced)
For details see /builds/bkuhls/buildroot/br-test-pkg/bootlin-riscv64-glibc/build/xmrig-6.27.0/TryRunResults.cmake
CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
   RANDOMX_ZBB_RUN_FAIL (advanced)
For details see /builds/bkuhls/buildroot/br-test-pkg/bootlin-riscv64-glibc/build/xmrig-6.27.0/TryRunResults.cmake
CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
   RANDOMX_ZVKB_RUN_FAIL (advanced)
For details see /builds/bkuhls/buildroot/br-test-pkg/bootlin-riscv64-glibc/build/xmrig-6.27.0/TryRunResults.cmake
CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
   RANDOMX_ZVKNED_RUN_FAIL (advanced)
For details see /builds/bkuhls/buildroot/br-test-pkg/bootlin-riscv64-glibc/build/xmrig-6.27.0/TryRunResults.cmake

The upstream commit was first released in version 6.26.0 which was added
to buildroot with commit 9874899101ee9b7436296841d03cb8e0940c5d7c.

No autobuilders errors were recorded.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/xmrig/xmrig.mk | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/package/xmrig/xmrig.mk b/package/xmrig/xmrig.mk
index ec493c335a..7100143649 100644
--- a/package/xmrig/xmrig.mk
+++ b/package/xmrig/xmrig.mk
@@ -11,6 +11,16 @@ XMRIG_LICENSE_FILES = LICENSE
 XMRIG_DEPENDENCIES = libuv
 XMRIG_CONF_OPTS = -DWITH_CUDA=OFF
 
+ifeq ($(BR2_riscv),y)
+XMRIG_CONF_OPTS += \
+	-DRANDOMX_VECTOR_RUN_FAIL=OFF \
+	-DRANDOMX_ZBA_RUN_FAIL=OFF \
+	-DRANDOMX_ZBB_RUN_FAIL=OFF \
+	-DRANDOMX_ZICBOP_RUN_FAIL=OFF \
+	-DRANDOMX_ZVKB_RUN_FAIL=OFF \
+	-DRANDOMX_ZVKNED_RUN_FAIL=OFF
+endif
+
 ifeq ($(BR2_PACKAGE_HAS_LIBOPENCL),y)
 XMRIG_CONF_OPTS += -DWITH_OPENCL=ON
 XMRIG_DEPENDENCIES += libopencl
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
