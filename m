Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477F5606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PJHrsBZT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8snWMEt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F9DA607E3;
	Tue,  1 Dec 2026 00:20:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MDhFEHWsgvXt; Tue,  1 Dec 2026 00:20:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 20E2C607D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084432;
	b=GUZbNo14nzWruOEnsnW2M9rPSMZ8nkW6ypt3ZaeJh3+D0A1Amhl2Nzgp+VU4Ep+BE2I9
	 IATmvH4kB+66SatXRY7dCUNvS+PrSUDnA9hdfnISZ+HfnqR25Tq951kB8PQQfdZeinhdJ
	 l2AwF4g8D59g7t3Q/udvMskQU8b/7h8gPDOYQk6ssPeQyLew/feMBah/DneP7FCUfH9cj
	 MNiLOmiSAMMxlY/wuaRNqQ/rdd1oI8siT30nlvG3A6wP06M6Esu5V63YOeErTdEgVCL+1
	 twTlGS13c7kxdDpup9WF6tNTGGVBymi85ylKvQMf1CBQ+yrSSKo9ZJoxrxvO90j401Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084432;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=amP0fMMGC8z1umQsSHd5Xvpiqo4xIBzkci9D8WtDDpU=;
	b=kNxDqdLM0PZqPbIsx2ecqySWzYTPdw9a1Y6r/pLKg6nrrtf450qFNCFd8s3E9FpVuV4o
	 icb435jfptIJA0dB0sZlGTFBZPO5is6gNYjFN1BJxhXtvq8FKT4bBMazbKFYOfUoU+VsP
	 BjLs9lrHKBYpXY1hiHXcmcp/FdRWLn0uUblyFGNpxnaLZTdF8+jzkJNVLqOT+FO6YXpf6
	 +L4eDWj676hNd+mUef6kq/WcThYdf3P58H7WOPjb/mkeYbilzp2QgFJmiUdi/nK5ijYIo
	 wpxCy9QtOLfL1bUgivrRBz0favnb/D73BIJFeZz8CF59FlewpMhvbHrAf2P0+DE/ROA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8snWMEt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084432;
	bh=amP0fMMGC8z1umQsSHd5Xvpiqo4xIBzkci9D8WtDDpU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=PJHrsBZTzLmo5hVf2y48EpvprzkMHGRZFyBTOAbn/OueZrglFMsPZPXfKK/11gveE
	 ga6zg+81LTHY3Aml3z1YL7h1e+/hyE4P3dtvT4hDPtEcVDAfIRvW90u08Mw7r7sgzi
	 aRsmzR4Z6h5jPRAvvwmUkZKPoHNU2hm1XhM6qspIvFKkcWNSFEVLhNba2mrif7jkHz
	 +F8iDIure8LrweDpNiw4MHE6/Kg41sxkusUnP4gjdoDInmz1qQfq5B3x4zMqcKT9BE
	 EJLrIiHxi4yIb0n9PITU738Tpzz8uJ5mB14TVJgfsgPCL9rv5uqOqpb9yF8vrFDuYf
	 qrdlXRwlCfx0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20E2C607D2;
	Tue,  1 Dec 2026 00:20:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 07173D41
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 04CCC607C6
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0-jvhdW4GbPw for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1349A607BA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=z8snWMEt
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1349A607BA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:29 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-716d052dc23so5431982eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084429; x=1796689229; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ajLQqqcycSVdCOzSzG6H6NNFV8MsCLWj12jgksEJDG4=;
 b=z8snWMEtZyTveI6Ly8+HeIbmdJrmIOxbmDBrYN/VuZJzD3dbPlHsYTUGetkwsjgtzQ
 u3a5En8VhtAVxWhf2p82aPKVj5GB22O3NiSLqdJLCYGQCUOXENXQHjMFjKAQB3amESQY
 3NRi8+w34a91/rxNQOgL8e+s4uPLMeb0PGPwKGNC281IOwEmimvPnBNkQn69ymtVzml3
 6d/rxJEyzBshFX6v3u66nDkN/uyixeyFPyprblOjqjqOZyBg3XveEcWB0Hfi/wSFMZlm
 nkMr6rdotvTuPq68zOY7G0aWhzY3EgcylmdIFs/oF+MtxNAVZfqL0VvM/ATCqlsLLxNe
 GJIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084429; x=1796689229;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ajLQqqcycSVdCOzSzG6H6NNFV8MsCLWj12jgksEJDG4=;
 b=h+b2Mggqt6clhQjnKfF5AAeaKry5+hF1WA8x2ec6AxjekNjPSz5WeuXNbgcGAD1bzE
 YE4Bfn6Awd75EiLWtdBGNHCqRwzf2ojbkYlcCuX3ISi02rd4cCNYCF1V0nh34tqHnSu8
 EZo08/yK6kzipmw2hK9iSNA4OckcILY6xq+aV8EcpZUlGqTY2wqJhpD9IgwS5OAoICzq
 naqZpvlHCZvIj1GpPqalEtOSukOxiBcXuNeINIOeIUZutVjFJjOkD4GTkVhugwQmsCXe
 Gvrsu5g9djoMDxGlJnlHNVkCViEJ3fyAhj/RJMF4o/a8wcO/UXxCkcgP+4//KkOWA406
 +psg==
X-Gm-Message-State: APuU4Z+pKtTG9G2TXmLjanALinUXDoJErRWgdGtxupUg706eU1opc8CN
 SH0YJwF9TAO6YP2gSZuqAu38fiRi3XcZ+6qiOFFjPOUWeNnP/rb6z+l4ZPUru+sN
X-Gm-Gg: AZFdTZe7FyESGnK1SfVbh7/+0iWC4poX6vQEGQhxNH3ywP8/b77tK2GrqSZGxnRi0gv
 Jm8/w7cOiRV5zp9GjnPBIyzDjEpZU+jwW07Ic6yF3QqwwTwsqXeLtobs3brGdcGXVZzNsKUAkNo
 c4qx5akgPDPPrV0SWVh8miDzuvprvWgUydCkN6t6lpCphF25IgbdxCrs393jIcehb5V8y2DJihi
 R5RMN4Lj1dw1V06DmglHcoxAJsvoXOKA1CULXKhr89WR+YPm6Z2XARplxjuqaT9X42vOc3S9Koj
 AyE9rfhg9HirzZtZWkwbHKOixyKm9/e3sDIWvHS9Qcjo09G1vll310igz9v3i5L2E732uzSioBL
 P+KXfLkmLF6FYduHN215fbtEtXzje/zhFvUh7Zqu+cuFMrwsOIuf6shv2u+zdJBa6RvkO8ywbtn
 rwcnD131yFO8Wkj8fKxGilGmEDvAhbqmpBEwD9OASI6hCi2NRp52qIOLYt1ifMSgQ+uwXgVR/YD
 dKJxMOZxmPRRQrCOGGkD3x4my/qzn70Jm+jwa+gp7sHTsUJtappyuXSn9ksMizqqq+Tswe6yydd
 JBa61g0OrmfgetGLFTMwGdRZ7sIIYnIuWAleRM0lNoV/HwhGVrblvyZVMqSKvj+ffxjXxhvSgEl
 GmIso0006M90kVxf5N54vSeo1GH8iyhaLQEcEGD4nQ1+EyQfpXZrI1hAv3a0Hzkysb/uLqlrsX2
 lujLx+Lx5GlUovLkn3vCRGJFA1h0k2alVQnrxfq6cnxsbOvZ8HM5RQ8oUr6k9rxgGx8Bh3zbM2E
 Zow
X-Received: by 2002:a05:6820:340a:10b0:71a:e4a8:beaf with SMTP id
 006d021491bc7-71b39539c62mr20705821eaf.62.1796084428763; 
 Mon, 30 Nov 2026 16:20:28 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:19:58 -0700
Message-ID: <20261201002025.1461003-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-bitarray: bump to version 3.12.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-bitarray/python-bitarray.hash | 4 ++--
 package/python-bitarray/python-bitarray.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-bitarray/python-bitarray.hash b/package/python-bitarray/python-bitarray.hash
index 4a933c0225..26dfec44ec 100644
--- a/package/python-bitarray/python-bitarray.hash
+++ b/package/python-bitarray/python-bitarray.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/bitarray/json
-md5  2664d3d633071ae31cacef0d09e9fcc7  bitarray-3.12.3.tar.gz
-sha256  919e35a951c0a551631b94bf568f3f5e38d004e0c60866cb2ca51bd8c4778fec  bitarray-3.12.3.tar.gz
+md5  d717d25c2cf579a571f752c5754129f6  bitarray-3.12.4.tar.gz
+sha256  1f8bdf27eea32ab5783e32d3df105bab429e8097adc95d6307635238cfb5d366  bitarray-3.12.4.tar.gz
 # Locally computed sha256 checksums
 sha256  e19b1180b6ee73307a8545716be9b36318cf4f926aaf3eb43f7fde3396a102dd  LICENSE
diff --git a/package/python-bitarray/python-bitarray.mk b/package/python-bitarray/python-bitarray.mk
index ce811a10cb..eab9f4805e 100644
--- a/package/python-bitarray/python-bitarray.mk
+++ b/package/python-bitarray/python-bitarray.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_BITARRAY_VERSION = 3.12.3
+PYTHON_BITARRAY_VERSION = 3.12.4
 PYTHON_BITARRAY_SOURCE = bitarray-$(PYTHON_BITARRAY_VERSION).tar.gz
-PYTHON_BITARRAY_SITE = https://files.pythonhosted.org/packages/a9/cc/aa09a20048dd650d9a36bd70c26b2688413066d65acc9f484f94b9929108
+PYTHON_BITARRAY_SITE = https://files.pythonhosted.org/packages/2b/1f/7ba6857992322cca8f379a4858a864f1c05fd1c115e3b1b65000d28ce094
 PYTHON_BITARRAY_SETUP_TYPE = setuptools
 PYTHON_BITARRAY_LICENSE = Python-2.0
 PYTHON_BITARRAY_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
