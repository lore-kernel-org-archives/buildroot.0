Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB59D606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 08:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dStO3Je0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWsBvD5x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB22480F6F;
	Mon,  7 Dec 2026 08:04:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XykN3gSB9Vt3; Mon,  7 Dec 2026 08:04:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A212580C53
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796630653;
	b=C3iYekHghkoaxScwkPBzyBkUf22PTQ7DUqP0ZnaBpZJxwNXrC0TGlGbYQ542Fbyf9SJc
	 8zyNekwSS3erPgyrJoEtX0a+ukVzYL/xK5rjO1EDhMXXh+Au7s2Q8HfyLeqhV83mwPrON
	 /whTzGbl/msbzGQjhR2VRmv1MJ8oNXM+X5NBNrMOFb5i3PbxA/JMHpyMextpmj0YcS+qI
	 58q6paGHx/BmzPiSSVwVHj5YcLvZR0ffHrcg4afbyvk6V07Q3of6YmO4LgZd1rIhDZIn/
	 4D5zrjSyHBsxRI7QyxxZ/lESVwqT1esskOceBcKtooo+Ee65pciBVMWZQfK61nqxpmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630653;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Hrg0kxe0u/Hmm6mporoHWN9pnJWRfaq52gfIRyu6T5I=;
	b=cpC/dFLV0hL5W6ESflbgnkucAy19aLb/fLhBDLCYIM8HkCyrXBpFP80W3ooizszww0Dn
	 KwLtlesGksbl0bruQGoPzGLZKBMufSLongchQP6oudaJSsm5mFPWV7pL3TYqQS+v9MGOM
	 vLOH9jvU0T/Yt9GgJZMyVkmzcbjqjBIthquC3cWdqmjCelOFfeZ4Nv3NpFJQiEDCB6oQG
	 /CbXoC9beTuqHsxRGlwQuYewfyLz/OLCehkCEegQbygMHaOemLqMa/+qSlIqyfFgUUan/
	 atfY7ymtoYC27bPYxSgsqy5fBqSBVZz4snZZ6WM/Co/lEOfHlE2SzrtlV6AzdKDxnlg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWsBvD5x;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796630653;
	bh=Hrg0kxe0u/Hmm6mporoHWN9pnJWRfaq52gfIRyu6T5I=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dStO3Je0ldpFNma8vcxWH/LmJxzuoebBvZowSGreSAewo4PMWvoiXeOKHByLCOXS2
	 HLC5ZXJY+YG4Hj/Yzc3aQv6cAi/2Qol5HDoT4Kn/rp5w0N/2Ou1aMK4bOItnhCJXdd
	 a1gaCgWOSQiB0+ZtsUYnk/MLIl/nYBnFGIbuMP8ERaUgk+UC03u7fEKxkXM/a/3/4i
	 9nCcb8kZHSw3mvA2Old8qPGx2mE/88WOMorFPVd3pKmHydlMWWDRF/xAzUhTPPmA1i
	 Vx4UgtKtIM6PiQ7rrVejzSorkyUUWllmraycRkK7ZeKm6HSKbGiTasZEgbma3kdg5O
	 WG5yfdngng4Jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A212580C53;
	Mon,  7 Dec 2026 08:04:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B6CD436A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:04:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9CA9880F61
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:04:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XYLbcVcL6kBr for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 08:04:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 83A8780C0D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IWsBvD5x
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 83A8780C0D
 for <buildroot@busybox.net>; Mon,  7 Dec 2026 08:04:11 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so18137445e9.0
 for <buildroot@busybox.net>; Mon, 07 Dec 2026 00:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796630649; x=1797235449; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ikhMJq2Af1YSVhVFDRSHXnyW4RERakmjesDgJBcCAlY=;
 b=IWsBvD5xAMODU97YsHYkvPHD5uk/IapCuQaEUhO6ZzXO9wLudkzqqXDrpjc1Jm4qIT
 TXya2/uLe0efnyu9Vc7aBgqHvaTQJwt6GReWHDQ5n5ozLDzJM+LkPYIZz7mm9uZIhDR4
 c4CPZJLhSld5YDlyhT59fEbEQPzLtUs1lo6a75XXXLTyO7rHBcqzQ5ljLTYmbPG6cnWg
 XiPC5KTeve8R96fQQL3OQ+sccK7sTlqc27Ua20MZga1XX0++xzUSUoHVQec549uUIgUi
 uNxe7JP0JcK49ONpQYNawWIKAYpx8eizgpyKq34q+zE9WwdMas8/P0y0WQ8vNvrrw/Vp
 H+Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630649; x=1797235449;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ikhMJq2Af1YSVhVFDRSHXnyW4RERakmjesDgJBcCAlY=;
 b=hqzy0MrpFbFaUZm9tohcpcPmgTaSgD3XNqPXlSWj7p4Y9pzQd/jmjs5sd/AlFuij/G
 JW0UB/k+vLnaiTMTKKpG8rSUwQUdf5tO6FQepZTQannj9DbHp90BhaNUv7tMlp5+95vu
 sokT5LFNhSvOVdLswGGusXDm04bmkw/phL/NuWAYO4h1YmSwAF5+/w1Y+6lvO2UF0yfn
 rVobgPU06tHLVy8IjyJ0kiNp33WeKpDoHtA+vWgbsYjjv36RPHllWX2n8sfoexrEKUwd
 4wvR9+Q6h1HnQ4Nan6DPuUt0Zif56svsjZ+QJFR/ESaams2LMEtaLCA1NsyLcMIg3wyc
 S5qg==
X-Gm-Message-State: APuU4Z/+fANtv59/dL0gWgOiwQX2yGqxa7FeGD2cRhIiuad0vcFlrEZd
 lztolrRcLuRJxY/MVsLpfFjorFRkPDsS+SGpCWJcESDv22GdIBRffw63d9nCvw==
X-Gm-Gg: AZFdTZcUNqndFi57IXJkp/b1hUdLj6rVNdmtwL7Z89Z4Lg8JzBkyYijo6ITUFnORnUK
 gHFljjIkc7OTjzl7uy4Nc0EE+gq5hnpFnw1ZgQul/c9vJYYq5jT6pLKd8ow27zDfBHh2x7Tewv4
 6QNb/vDF7xeDxL6vAolEyBr++0hA/uz23yPp60YoooVcnNBLwDgfdR0N3nO9ItUO1ST+dYB8W3N
 Agf/VHIpdd+ogd5BjLKDg/m2zyB4+q5wtGqHGIR+8Utrq2r08s0mEM6yEeiToFCgLw6sOHRW8Be
 HdTtnGIOwHRJ0y5XPF9d+ShkQWLF94oppe+NvHELZ9kC5g2Wm6yoJH3RXridjQYTVFQhT4ujCKE
 c1O4UcWgyqfRWxREkKzKMQVFhpdUdMSDxpUsYTLQcFeR0FXSyl7MlgVyWCLI7WZ+b6/zUQP1z1O
 rqhcJ0+atHNqK1+qmwoP5/bSSxgdvCtq8zBZCjJfW6hcNoH9btsHJpfjrHhpPbxnsgSQ1LOE5Y6
 p8/w8yOPjuKByN+DRp6RdGagsxYgGxVdHNhYcXHkNKwBJNbzWLenOCxIO75JAg3hGUSJgY/MfQr
 xP/BxBIx5bkA2g2mu3o7nFoVzuh55d/r7dM1VIhOY3KmHOHCiRrRiOCHRtt/4xK2mj1Qh0n/P9N
 CuIgAVKKD
X-Received: by 2002:a05:600c:c09a:b0:4b9:f90b:1c4d with SMTP id
 5b1f17b1804b1-4bbe19bb032mr209690075e9.5.1796630649369; 
 Mon, 07 Dec 2026 00:04:09 -0800 (PST)
Received: from vm-2404.. (143.184.66.37.rev.sfr.net. [37.66.184.143])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm22666780f8f.7.2026.12.07.00.04.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 00:04:09 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon,  7 Dec 2026 09:04:06 +0100
Message-ID: <20261207080406.273027-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libgtk3: bump to version 3.24.52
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

see https://download.gnome.org/sources/gtk/3.24/gtk-3.24.52.news

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/libgtk3/libgtk3.hash | 4 ++--
 package/libgtk3/libgtk3.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/libgtk3/libgtk3.hash b/package/libgtk3/libgtk3.hash
index 5394bb10c..21257fe9b 100644
--- a/package/libgtk3/libgtk3.hash
+++ b/package/libgtk3/libgtk3.hash
@@ -1,5 +1,5 @@
-# From https://download.gnome.org/sources/gtk/3.24/gtk-3.24.51.sha256sum
-sha256  0013877c6bd23c2dbe42ad7c70a053d0e449be66736574e37867c49c5f905a4f  gtk-3.24.51.tar.xz
+# From https://download.gnome.org/sources/gtk/3.24/gtk-3.24.52.sha256sum
+sha256  80931fa472a77b9a164f6740e3c0b444fac6770054632d35a7ff9d679e5e7b9f  gtk-3.24.52.tar.xz
 
 # Hash for license file:
 sha256  b7993225104d90ddd8024fd838faf300bea5e83d91203eab98e29512acebd69c  COPYING
diff --git a/package/libgtk3/libgtk3.mk b/package/libgtk3/libgtk3.mk
index cbe49b871..407a1d890 100644
--- a/package/libgtk3/libgtk3.mk
+++ b/package/libgtk3/libgtk3.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 LIBGTK3_VERSION_MAJOR = 3.24
-LIBGTK3_VERSION = $(LIBGTK3_VERSION_MAJOR).51
+LIBGTK3_VERSION = $(LIBGTK3_VERSION_MAJOR).52
 LIBGTK3_SOURCE = gtk-$(LIBGTK3_VERSION).tar.xz
 LIBGTK3_SITE = https://download.gnome.org/sources/gtk/$(LIBGTK3_VERSION_MAJOR)
 LIBGTK3_LICENSE = LGPL-2.0+
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
