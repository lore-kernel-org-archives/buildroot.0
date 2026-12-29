Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9980606A683
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RlrhuVsn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nDzImRd/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5159403E0;
	Tue, 29 Dec 2026 21:48:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id peqUMhCw-uzL; Tue, 29 Dec 2026 21:48:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D5EB64051A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798580919;
	b=cY5tRMI9MTsf1KAW8ybnZjh6s9gk6XmnoC6xSTzngWfYX2j63enGtyIXI95V1P51Fbmz
	 iqxjAYjXNkK8i4GL3uMabvb0479mxw9mQKM/bQECntJBbcIuLo8pgyGA/OnMF7ab85nkJ
	 2K8GFm/V63jBuWrYxswbPKF6imans8UnYN3axiEkjXff0bp7y98E8YJBrpoMfqkQw/NY0
	 inFLWZMzxFnkt0eABzEGGK/bXM0/nE+qP2XQNkBqAUabcFMWZZpfB2t/tVz9zeAiWLH3e
	 gfeDj9fsDyRNp0ays5jobqpb/fYpQxnVJN2QgasJn2YiyynPCej12nuv9EIvjdNxAAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798580919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NPNoHS66RdoTLZPCBizj4ZNMncyoLDBI/RzY717WwWE=;
	b=RcHcKz4kVEf7CXCdLEvy35XFmXkQftg1PNw0rVFesuZGIayj4qm91S4jYa9YD6PGNlTv
	 cCbf3S5Y3A7U3O8IlvDlwpIXJ3kbdPv+fZVI5rZ3BZyuu+4UNEf3x4DtQbVAuk6eu6Uqj
	 9UMVUZHw6ZbfhmnCot/Mn+50x9omQ343hF7LZMpRVFqVURnyA1lb7AEhe2V0k4H9G/Mzc
	 0TlKKruqDxcyeFqglCFzhoCETYpXpbG60KHi3s5h0uyV4Wip/qSkLmvJdX8azJ6WNGN+q
	 CCQJ2Bz8G7dpO9ew4IN7ooM15iz9mGj4cOL1FuwpGyIYhr21JNFZIStmn3Ws6rhH7TA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798580918;
	bh=NPNoHS66RdoTLZPCBizj4ZNMncyoLDBI/RzY717WwWE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RlrhuVsn0mty12OyZePZlzhxJqn0XvJ8duIJKZgWw9m9aR2Lv2KfOzZoId7I0YicR
	 pUynNpnAsRpAlnwa7I0Nk3xv6zN7Wb0TqxrpP52534a0G1C49GDuWqyqx28IFD15lF
	 nnsxtdihe6lIwtYIh64NXdIyLEERLOPGXGVbA5VrUgWE9KOrsahiZMnHSRqVun0iKc
	 yU8qnMuLihlBpF3WEdMjf64yRjXkP8pwYNla3j7a7U0g7BztkfOb5hSIV5A8drau2b
	 qiuwMhKc1Q69XQke5FLPO1fQwB6CuOGSYPOmxpt5Jb48LPQWtCs66sMdsaKgO4eSlZ
	 96Rd6z7HWd2wA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5EB64051A;
	Tue, 29 Dec 2026 21:48:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 76515DA4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:48:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5C4A9401D4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:48:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ijM8jOcltgZr for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:48:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 858C740127
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::130"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::130; helo=mail-lf1-x130.google.com;
 envelope-from=j@j-ernberg.se; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com
 header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=nDzImRd/
Received: from mail-lf1-x130.google.com (mail-lf1-x130.google.com
 [IPv6:2a00:1450:4864:20::130])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 858C740127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:48:34 +0000 (UTC)
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5c5aefeaf05so5210252e87.3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1798580912; x=1799185712;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u7wk7rCF978LOSujeLpaGk2rEtUFma7GG1c1rmTU/Z4=;
 b=nDzImRd/SnkLQ/62q3xJgOT7+12ZLSgjLzzQ+aeSNWQjJPHYxiZ8dtEqfSn4eSFwdC
 ycL5xQVRZZuei40U5F5Z4m2mtf7pRWkH4kq6Jk/EoVRkkLmxY7T6a5hD/rYu+496g4o4
 RnWTSZxC3MsnCPNL/56CuWkKPCXqg+6m1gMXQJ8SwmdXn17OcKySyAbT9ntU3XYKhWy3
 HMRp0ul0dKmQcqOla6uHYw7UvOOAPOfj7wLz5B71Tr4xDrEsaW4HNXM9UCmRhy+Uq29n
 wba/EsyEJwiCiQ42XJEpaCLlLJYRPgvIi4BG2++qtXocMN4AVHubhwyj6vJJpT1/PxRa
 gGhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798580912; x=1799185712;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=u7wk7rCF978LOSujeLpaGk2rEtUFma7GG1c1rmTU/Z4=;
 b=wBcu8Fbk7cz2b4r9PzM/hRDIppUaEylOtLWlgGhZ0BKsuoMmN8f8fithZXaNUfp4Tb
 JUwFQerceWeqsOEw/9RQHsLm5pu0un1S251UJx/E0yT1zqQOkWlc7RDgE4w28X6AwKfQ
 NKMstPUDREbxYus39UZgboT888EEOiKR19PQ4FKZh3VEdq/vBEAGiBzeJLnc2lyLcdI4
 kzyQAsr9PSE+ZLULeCuJs1T+unK8EQetCBcAlsGhzEnIefiO7cNAKLTVMnkzk0Us6hgR
 7STs6gbW+98G6s8hbR7MpQYIQosjUuccvKuP//YGo7QL/gsxkK4W3LJXYPxKOn+hxwcn
 hj0w==
X-Gm-Message-State: AB4q+uEK9FqgEONGz2zhTnUbpkz7ueHNGPJJBD9Ki3y/tsyNm1+lrPtW
 y9HpePfJCYe97CqGOWHGM20nE+0AXCqWRpQ2GLUnmLjPLzYhZ6DCjX5/fUGoLEJw2kONszkZJj/
 WAKQwd4w=
X-Gm-Gg: AZFdTZdeV76p80nWvdOjWc9BlrGCm2sEe+j1kRMeI3yBOR1PfPCHiV0p4Uu9tHpYYvh
 szAYStG2UUE/ZoToby+RBJoLrfJodtkDJ/NwD2i+HcIUM0DBIiHuD8V/R3gD4v9rlHah7BKwv+y
 tGE/hqg5NydYyZSzcUGKH4Tzu//1X9hMg/pPf6/ialglqVVAgdZdikUjwsoeoPlld0dQS1tiO/p
 kFYj0OT0vePfZlIsagPXpGWPt+KQF9qLKDP347HowzrLmic3LldyGM+WTZ/9DqaS2lzCAY0p+Pw
 j6dbX6x8P0fNG54xtAEmh27vDCoiaGSMjIef/aR4uCC7XDUkzLlPtTlLxnOHv29KGcHWFT+PVV5
 totpfEyhY6W2mn8/3P+AhQZfabpGQ5aU4fRcgi/11PUEcE0SEsYvOQ1oot4HKMyi3y5Bm54TAC2
 VuB0sX9WRrl9UEpNwYCwQJPL3a5XHLIKSdtUiPSDgwfsucxhQEbCYAgqNCq6CoCoRmRe0vqwp3J
 r0gE7QaQ9g/IzOn1hYUbTES31P2nc3EgaiHw5W9OwAEh3yojmKf5Y05+Lds4OWvOloe0Aph/Eba
 Ge4wH2VmJWxDVMmFRRG+t4RzouOsEhpaNfhBNH5jqgZTAsCSK/sY9GJvlIIvGRO6W4LtwJNcgUA
 BiDR3RkXlYT7LmPQJLjakGfKiyPdlocuY2HdDb0RnDHzetyliwmDf7UiUAD/qnVctb7MWgVkijt
 w1iClUtZIM8m/0VK2c1qoHj/fcJs0G
X-Received: by 2002:ac2:4c51:0:b0:5c1:53b5:92c9 with SMTP id
 2adb3069b0e04-5c5a3cf8240mr5399368e87.12.1798580911807; 
 Tue, 29 Dec 2026 13:48:31 -0800 (PST)
Received: from localhost (81-230-186-228-no2360.tbcn.telia.com.
 [81.230.186.228]) by smtp.gmail.com with UTF8SMTPSA id
 2adb3069b0e04-5c57e9e5b27sm5920683e87.35.2026.12.29.13.48.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 13:48:31 -0800 (PST)
From: John Ernberg <j@j-ernberg.se>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>, John Ernberg <j@j-ernberg.se>
Date: Tue, 29 Dec 2026 22:48:15 +0100
Message-ID: <20261229214816.576530-2-j@j-ernberg.se>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229214816.576530-1-j@j-ernberg.se>
References: <20261229214816.576530-1-j@j-ernberg.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] support/testing: virglrenderer: Don't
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libglvnd is being deleted, keep the test functional by letting the outer
qemu image use the mesa3d libgl.

Since libGL is meant to provide the GLX extension we also need to turn on
xwayland or xorg server, xwayland is slightly lighter to build, so pick
that one.

Signed-off-by: John Ernberg <j@j-ernberg.se>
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
