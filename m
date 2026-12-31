Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9F2606A685
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RUQfTt+y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M5odvDOo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 51E4C6071E;
	Thu, 31 Dec 2026 08:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RXPFwEsVJ2gj; Thu, 31 Dec 2026 08:51:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8D78B6071F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798707067;
	b=IpXkI6//WYcezj1a/NDTL1urVcDaoNlXK5wJiKtAeQ61tJXu6DWOYLIkTvVoUJCUN81M
	 bqtWnxqUqHZxCazheZOO/TSkymZO/bOnnld2YwjSaQAv0CqxEbghx3rWcmtV4CNsCS8US
	 PqhKKmrEWY1Wl/oVtp7rmX7J93fAXy9Ei0lxZSD4+pglt1IPyH9Dr2yew9TkWcaGknzSl
	 bs0ANYz5HkCF2sIfMx8UVbPQoIsBHwGuQQURwo7zFyXrCRXf9bBklZuUiR3GWh3nkZ14U
	 cKabE2swm0kMD3tnh2OsC9hdMs90bxeUP84Lzh2e5M6ilsqrLoJAHsQEdX7+FJ2b72Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798707067;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=W7aHZQeDqKCTwbWYY2af9H7FaDebOODd9O7R6IxvqZg=;
	b=htdPE81t15SoPHIg3m2TIKuddm4wTuFFPpIrW2eTD3SdzMYQyuQz9PwZTiKBhqCP5zK1
	 LLmoyCTcWECOQkP8YuGS5McPYAFNbyYRiYloC63QHY9/rP8j/tibOU3Z4AtrHQnG8VCcB
	 WtWtItgYtL3FutN6mGG8+vJUgDMk3BsynJKjw1PHuIFANNbL4q6WtMfbbbDOk6g7K221E
	 MmQx2H1d23ruMyqrT8q9tbvQozS/rpb+wnMYSeiWH/rckQrq67q6OEtbQ4IApinnYNdyN
	 3k1IJL0luawm5A2xQbziKqpAqBMqYm36lFsNE47YMjADm5/TWKX6xt/jbe6PZclInag==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798707067;
	bh=W7aHZQeDqKCTwbWYY2af9H7FaDebOODd9O7R6IxvqZg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RUQfTt+yUt7tBIUB/COPAIoIS/UWFZUdxSGqsk9UHl9sT2E/couvFQiIkXaNz1urb
	 cyM946mi2KCvBIvI35+DYJhzqXSdXNPkza0E9vAK+muxeUx4IbcJioAdy03+PTggrC
	 92vga/70XSpEwb945czNnJ9GvBxLcCUKA7XbsYRpIuxpQ5xcGHsRokFWoJiTDo/vtd
	 +rVQJX81MTT1Ar7Q8H6k4gZByFSzqFv2XbnQAwxl2B5zSp6kiHjxPVF1iQCJiff1zl
	 9E1CONK0x6LUflieNPUXL9xhNkq+NQ9fhUvUQAFvo2HLfFVqH/Afgoqz/lNxHxZBTn
	 rSjOPBsAdanig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D78B6071F;
	Thu, 31 Dec 2026 08:51:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F0591A6
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:51:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0F8A040608
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:51:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uRPM3FYs-kZc for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:51:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B3672405A4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12e"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12e; helo=mail-lf1-x12e.google.com;
 envelope-from=j@j-ernberg.se; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com
 header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=M5odvDOo
Received: from mail-lf1-x12e.google.com (mail-lf1-x12e.google.com
 [IPv6:2a00:1450:4864:20::12e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B3672405A4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:51:01 +0000 (UTC)
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-5c56e8381bbso6545344e87.1
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 00:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1798707059; x=1799311859;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OvM+Gnfn0JxiI91HEJP51bqVi6aiYrfnk0tStF3/XYQ=;
 b=M5odvDOod77D2YGB6aXaKX6WYnTpxdbHkC4U19ftELAIzkRmjb1uj1MdgLLY87PMtk
 y7ZKFiMCgYQJ50UYjdVWZPMImHyg9bSKEXYkwGWeO59wgqL1ZijE/BHQCJsydZ3jEHQY
 w/MxCtVyENudCy/c7jLer7Vj/5RfCd+Nne8Cvx38UTNgsmgLVntISgNUuFw4e2IAbvzs
 gsbLK8MEwIyQ+fhIm6DjgV+NrvDvHy+rddgS4o0e8BHCfQd87onO7iA2M/EWZn9Y4+oP
 52i9TPHpodzjnXruewc59VUR/6CrCmD3VZ5xA7rEEn781r1ExgOdcJ3c2ciZprehcvSe
 Dg6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798707059; x=1799311859;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OvM+Gnfn0JxiI91HEJP51bqVi6aiYrfnk0tStF3/XYQ=;
 b=cAZit2EVp1jYO3/zxk+bNng9hyp0BL8wAfWdcOVeLLZQj/LItlTadaao4ZMpNVc01O
 5CMA5H7fzeIvt730uM93hcRfbSkR7rnX33Zn67KGLh2bYPAfKSYDbflzF2Ug2TXoZe2+
 /3HK9v1LPOJ67iGRCWwnsAfnUETrdvEWSSPEIJe6i38B7jHgD8TDQnjOg/AINwikWDld
 l2s41M8Bj0xlDCwK6BbgqkfatUC1DvG7x+dTZfFYodSyJJPGe/KV70YAs4EliFgIwRYg
 niRiofODatelPAFn0Jl9h/XWAwsR/Z97A/I7a3Ywc1spY8QeepnJ70PXBCnCnpiSZ5tP
 DiEQ==
X-Gm-Message-State: AB4q+uGA3pb+Q4eb2U3NnT2Ci9kHdPyeFnGl5IyR/HAFQsh2YO81mzbE
 hq4LI4lCyxRyCwyRQ5GpIYdoMm3pkTFeoxecz0weTfWe9aj63Owb2JQS48NqvDLn+PRFKIwtiSo
 U01AY7y0=
X-Gm-Gg: AZFdTZdrlJh012Ngt2dL/aopLkToh5CVQ0zwEfHxctwVvG/ptNuD0X6VsMqoPMTpPB0
 iaooETmz/x7eEuCtK4btVq8P5LzKke+VUXJoVfAfxB2rTrL0+oc2GKu8gdYlp1/hw9Vsjfq0eLb
 XMoTumoj1CTftfpLTvW2mB9VqCha6I3iGeTrDzs6Jvetct3wEi9LnHcUBxMu5zMoSSJ83H+iZRZ
 +QoU/OvigVHjrgqeQpQvE+aITI9UPVcYik6u+H5kauoqzSOpvkSa7xg3t9+Df57c2Ib3EKn8UXI
 xQbeajFnKpHJsrfnYmzhBQ65MgxootezXwmev5f67bC+eBaf4hCbpepL18ExZLyPO4x83qz2m0R
 Rb4YfDQnpp5n4SIp51Jvr9hV1B0GZ+vzhXAj/CxxxusZuHZWvrtKUd+Qsn/qJjAwssL4Za54nG5
 HEvwasKxnxqiJlRYh+BOUxAcOU/1iV+cL+5vPCP9WzG3DETcgD3evhpRMKvUGYALdqcEH7WZPbs
 iV9GaDEGWILr4pS7cqo3iQ3YfKEPFDnItrEJ0od3RuTC/M00ob51k3LvfyaTRMrwoZPwRwgi4Rt
 5W9oXT/Es0Yti38sU9wb8gdaxcQchtijTsKxi2DwyZjyLa5ccH/222ofLscHSn2Jyc/yTVXvqWY
 65QT17Xtu0tPjOFgyj/gYVdOGJbjpsbd+3zvfZ67rGFOCvhTSnGNZ6ZXyQslOXorfl69xdqx4vT
 LQqT//NH69EeJINeD8AVNB8NAjOes=
X-Received: by 2002:a05:6512:3a81:b0:5c5:827c:5e4d with SMTP id
 2adb3069b0e04-5c59ec501f4mr4686641e87.38.1798707059203; 
 Thu, 31 Dec 2026 00:50:59 -0800 (PST)
Received: from localhost (81-230-186-228-no2360.tbcn.telia.com.
 [81.230.186.228]) by smtp.gmail.com with UTF8SMTPSA id
 2adb3069b0e04-5c5a568813bsm4991261e87.63.2026.12.31.00.50.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 00:50:58 -0800 (PST)
From: John Ernberg <j@j-ernberg.se>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>, John Ernberg <j@j-ernberg.se>
Date: Thu, 31 Dec 2026 09:50:44 +0100
Message-ID: <20261231085045.847188-2-j@j-ernberg.se>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231085045.847188-1-j@j-ernberg.se>
References: <20261231085045.847188-1-j@j-ernberg.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] support/testing: virglrenderer: Don't
 depend on libglvnd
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

libglvnd is being deleted, keep the test functional by letting the outer
qemu image use the mesa3d libgl.

Since libGL is meant to provide the GLX extension we also need to turn on
xwayland or xorg server, xwayland is slightly lighter to build, so pick
that one.

Signed-off-by: John Ernberg <j@j-ernberg.se>

---

v2:
 - No changes
---
 support/testing/tests/package/test_virglrenderer.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/support/testing/tests/package/test_virglrenderer.py b/support/testing/tests/package/test_virglrenderer.py
index 5db9f32614..9d2b9ef0a7 100644
--- a/support/testing/tests/package/test_virglrenderer.py
+++ b/support/testing/tests/package/test_virglrenderer.py
@@ -29,9 +29,9 @@ class TestVirglrendererNestedQemu(infra.basetest.BRTest):
         BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
         BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{outer_kern_frag}"
         BR2_LINUX_KERNEL_NEEDS_HOST_LIBELF=y
-        BR2_PACKAGE_LIBGLVND=y
         BR2_PACKAGE_MESA3D=y
         BR2_PACKAGE_MESA3D_GALLIUM_DRIVER_SOFTPIPE=y
+        BR2_PACKAGE_MESA3D_OPENGL_GLX=y
         BR2_PACKAGE_MESA3D_OPENGL_EGL=y
         BR2_PACKAGE_QEMU=y
         BR2_PACKAGE_QEMU_SYSTEM=y
@@ -41,6 +41,8 @@ class TestVirglrendererNestedQemu(infra.basetest.BRTest):
         BR2_PACKAGE_QEMU_CHOOSE_TARGETS=y
         BR2_PACKAGE_QEMU_TARGET_AARCH64=y
         BR2_PACKAGE_QEMU_VIRGLRENDERER=y
+        BR2_PACKAGE_XORG7=y
+        BR2_PACKAGE_XWAYLAND=y
         BR2_TARGET_ROOTFS_INITRAMFS=y
         # BR2_TARGET_ROOTFS_TAR is not set
         """
@@ -60,7 +62,6 @@ class TestVirglrendererNestedQemu(infra.basetest.BRTest):
         BR2_LINUX_KERNEL_NEEDS_HOST_LIBELF=y
         BR2_PACKAGE_KMSCUBE=y
         BR2_PACKAGE_LIBDRM=y
-        BR2_PACKAGE_LIBGLVND=y
         BR2_PACKAGE_MESA3D=y
         BR2_PACKAGE_MESA3D_GALLIUM_DRIVER_VIRGL=y
         BR2_PACKAGE_MESA3D_OPENGL_EGL=y
-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
