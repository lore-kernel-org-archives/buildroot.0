Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A84F606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 14:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IQ3jsqq8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B000C80F89;
	Tue,  8 Dec 2026 14:42:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0W7axcY4skdX; Tue,  8 Dec 2026 14:42:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF15C80F61
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796740963;
	b=Q9330nyH9gG27T+zXflNff2pV0cNA5gN0VoDNJSzeSjXpywrciNHg7bXJf0YSUDe2exu
	 RXU+RsEWKw9/qOou6B00565X+06BaRf8AwxnfxLV+wTbJJjDIqBt0NMxFYXrbkR/xQ/ez
	 a/f774SFOTMH8ETqokFPnR1bibtyNeKONXhJxYue5jQWDaIZQ+t9c+nHebkQ1sqTiV0F3
	 Aw/IRhBdlvZ4xEzLKMQDJVhyrkazP5v2ccYZZa9g6y5J00CUULti8Rygw3bqqmbxTx0pP
	 Df+4q1jBsy3FvHOEzcGOxpjhDVCt8FQ8LxeyI9DGtMuUlxeamOXLwe40GySLEoxbKpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796740963;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lr019R3TtkXoWu8Ied/rik1slpJoiHuE8okwdbXI4Qw=;
	b=e+qPqY2Uu4+/UoNd8gSM1yhz6XoG7vXiQ4PPMmxuV65pFN7DncIuLhRvG6b738APXHVH
	 lcUaYXUjOY0ca/W4rb2oUANUoXc23YnSMByX8xR1j2S+6eLeGG2eYTsFLHSsRxfTDgkTl
	 mBbxlzmN+NUX7AZWUuXLmTIA0YdmLGb0umEaxdySDT+GxevGm0C0D3IrmtzXnfXLMdAbP
	 Bo9AJWnJvd4V26yAOWceh2SMKS5ii9ktmFHPsgedN8MQlfP020Xr1okmoDk+ByBYXecEU
	 cpyqpfFiB+7G9lUvacdQFTasf4QpetfmJaO1dgbn/f7zqLOkmWKsYIiau8gGxNeaDsg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796740963;
	bh=lr019R3TtkXoWu8Ied/rik1slpJoiHuE8okwdbXI4Qw=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=IQ3jsqq8QumX0hWzUmdnh/aoXUn0hxZ/giMJWmTa3KFqzxWs5o40ZYlIwtQ3R+vHM
	 AyyTSw4XFSn4qMro4uajW//sAyZwKGX5p7hIhQba+rLgIv6fgkatgMIvUePIfOL9VR
	 F9ZI0+Tv5oRfjvEOTc+e7L+Vsaa3DtoFhsjicjtGM+tDZG8ZEJlqhF2DuNlVPE5o0j
	 fUe6+t1/67YZvu2XDJYTboXjOXZ+CjXPnawzg1epZB4iF4YAKTb5uVeX+cW7AsAu7V
	 oZlJ3yu4ZKYAQfgw7mrnSADqonw1+7HmzOcYAGeJIpZn9yEy24LtrmKjk4FiVdOrAI
	 mUwqvHhfhgvgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF15C80F61;
	Tue,  8 Dec 2026 14:42:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2CAC1317
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:42:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1E24A80F61
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:42:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SFRSnd2vC3sE for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 14:42:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1145B80F50
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1145B80F50
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:42:39 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c5276c2a802so382998766b.3
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 06:42:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796740958; x=1797345758;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nh0C+GM9hGtBwNOX0fS/MTX+9dNIvEhCwEKWSYyEmcU=;
 b=kgXPC9MYNpeORLedMW2Ciw6yYOt3OHID+zw8+avCmUPYmkxnuAj81hBPvRf+1QRLgA
 pcYvPulS0tHSiyuaE2wPFJENHWWV4GmHDOZEpSsb2WuMkigIFxKbdiMpWocpvUZx7Vfg
 HE/GzZQyX62p3B6y6tqFhdB6zOy2dgo+nd0eaIdQxDGiLOUQruoRk092c6dyjKMqijWq
 RC9ndNbxStafkbAf/BIw8hhfc4zws+t5L46DMiZK9U76DHKjgaQB6P1+OenEAIANOK8J
 IpcAY2h1hWG9HkqHbbxoTB99hqfjQ0bfqycLlWFFYM8zd0Tl31rNWv0AsVcs040RDPLm
 ieww==
X-Gm-Message-State: APuU4Z9QtGGPiRvntdP49VpnOJs9+SThGmFhyJdXGrsbU7dR0qMvSOtp
 Su81FkZT5wVn+EMVOP/311Js0Si8N1tz5ZknO+lfzPO27ikog4NIaXgWatA6bQ==
X-Gm-Gg: AZFdTZc3jNU62OSoz18nUjWQNtYQA8XeVQIHNwhoQshAvbVgQ8dYVo5iP5CPioDMSsk
 /Ir60CfxE4CIG9rKwYi8lUjjyF3Sx+LkHP7tK3PMNBNrZVhg94XGvbuaiuVyFZQECnfGAUEEDCL
 0eawTsaVwmqQKi/D/H+11Wo2h8X6cO3x77oiKfAuHsk8SzQLlAOt5A9SyGF7UV7aV8Hg/0sYaqz
 /zEHcq0yN1WmDCBpGhbJCUIOF9Lt/DbiUscCpPPv2Qe3qmF1KwCdf6O6+RJoK5Rkeczxn34ijmK
 Puv2+loJvIrmyChAGkWLHkkQu564NrbCfLwSWV4kFms2sYe6sFLpkFvkKWq6rmHDUEvIzqd6a8G
 Drn1qMQCWJMbbsh2kvIu4VkEIdYUEOIRqb3x+9CktZvMK74Qt6TIc3mAp5nPeM6Y4+96UCFyic2
 MOlJVx7ndtoPMrQeRxIdU3ZAmFSM7Vs531+WtV9v7Gk73FVrb599MnotCIxXNlzp4BE4CuhS/5l
 0OX7en/81wZa61T4UxMLrfvkf8yIMMbG6HLNuSR0Ow8CPSvgUVbLkJeEL/sRSYKcu3FRHxk6Ayr
 96omPteGAU7uoeEfF39qEJgHi9ypBjDcv0BAY45NnHiUX/fYo6tRRK3CkSxlW9+ixBgC1kYv5on
 7u6otx4Et
X-Received: by 2002:a17:906:c149:b0:c49:b393:f1ab with SMTP id
 a640c23a62f3a-c526247028cmr897523266b.30.1796740957480; 
 Tue, 08 Dec 2026 06:42:37 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5585a71495sm57270666b.63.2026.12.08.06.42.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:42:36 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 15:42:36 +0100
Message-Id: <20261208144236.3354388-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libftdi1: fix python bindings on 32-bit
 targets with CMake >= 4.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Daniel Sangue <daniel.sangue@sangue.ch>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the Python bindings enabled, the configure step fails on targets
whose pointer size differs from the host's, i.e. 32-bit targets on a
64-bit host:

  -- Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) (found version "3.14.10")
          Reason given by package:
          Interpreter: Wrong architecture for the interpreter "[...]/host/bin/python"
  [...]
  CMake Error at python/CMakeLists.txt:38 (get_filename_component):
    get_filename_component called with incorrect number of arguments

libftdi looks for the Interpreter and Development components in one
find_package(Python3) call. Since CMake 4.1 (policy CMP0190), when
cross-compiling, FindPython then expects an interpreter for the target
architecture and rejects the host one, whose pointer size doesn't match
CMAKE_SIZEOF_VOID_P. Python3_EXECUTABLE stays unset, so the command
computing the module install path returns nothing.

CMake doesn't apply this check to an interpreter given by the user, so
pass the host python3 as Python3_EXECUTABLE. The interpreter is only
used at build time, to compute the install path.

A proper fix splitting the search has been sent upstream:
http://developer.intra2net.com/mailarchive/html/libftdi/2026/msg00022.html

This issue has been present since commit 8f2228d6c9e2 ("package/libftdi1:
bump to version v1.6rc1-2-g92d657b"), which brought upstream commit
f7ed9dd ("python/CMakeLists.txt: rework Python development files
detection"), switching from FindPythonInterp/FindPythonLibs to
FindPython3, while Buildroot already used CMake 4.2. It therefore
affects 2026.05 and later.

Fixes:
https://autobuild.buildroot.org/results/ff0bce633aea155d87437a12f183aaf826b7f081

Fixes: 8f2228d6c9e2cc1e8447c3555d89495d0f9ba53e ("package/libftdi1: bump to version v1.6rc1-2-g92d657b")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/libftdi1/libftdi1.mk | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/package/libftdi1/libftdi1.mk b/package/libftdi1/libftdi1.mk
index 04ed3de562..357bbcc882 100644
--- a/package/libftdi1/libftdi1.mk
+++ b/package/libftdi1/libftdi1.mk
@@ -32,7 +32,11 @@ endif
 
 ifeq ($(BR2_PACKAGE_LIBFTDI1_PYTHON_BINDINGS),y)
 LIBFTDI1_DEPENDENCIES += python3 host-swig
-LIBFTDI1_CONF_OPTS += -DPYTHON_BINDINGS=ON
+# Pass the host interpreter explicitly, otherwise CMake >= 4.1 rejects
+# it when its pointer size differs from the target's.
+LIBFTDI1_CONF_OPTS += \
+	-DPYTHON_BINDINGS=ON \
+	-DPython3_EXECUTABLE=$(HOST_DIR)/bin/python3
 else
 LIBFTDI1_CONF_OPTS += -DPYTHON_BINDINGS=OFF
 endif
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
