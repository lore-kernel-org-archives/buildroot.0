Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FDB606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ezqv7w7E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nk9iA2+T
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A8E181063;
	Tue,  1 Dec 2026 02:42:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OBXsauTv5pX6; Tue,  1 Dec 2026 02:42:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 156398100F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092952;
	b=rrDn9fGeMlxANVRVNa2+ItVfuDDaHrS5Ni/xCaVugKbLnsPzsnfvMa27pABHgXeKx5dg
	 5YrtomlWXRsrez4nkamcKhZOYZM94yhIM8PpaoKzbY5faf/BRtAJB0yNJhL9B2TR2fiLQ
	 tqpZxIO0z3+zOaRwCLZ/dJl1gg4Sd/do8Zg8hQgH1GvWkw+szd714RY1nQbCmG5vz2pDb
	 KDNXpV+Au1aIm9uL/mqukXyFxoR1h/T3i3AX874NEVUGBOtSF6PWT636l5qxyV0PdPijg
	 IdjmQ4gudSOCqniwUiNBPcebAv3Kcqf43AbnhOdNzg54AEh20XqruVfkPIAmzr9Yd0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092952;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=kJQ8qkH2z4wD8dbLC6vLK0kWaGsfbqWyXBqXOHLvi44=;
	b=LVLS7VKv2ILodxb5qKvp8FijA/3cyos75sd8wyVW3H1QTqDmcrz9pL4VXaFBwCWWcopO
	 1pFB5bznO3jmW/tIdJgCD+xkRDX/bCjmvvjZq4/BpucigvsxzP/9agLlWWYD5/NmW/Hqq
	 0HxYgq/JhgigXhDHiVGjv3HCD5tK48yncskN952TdAolSkVkcXmcWpx2gQIhdeqWYFm8H
	 2I/2PH+5tHWKAdT5FA8cqyfK3yNh86tLT5O8l99GqraVjipn7juShhMRGC0XklitVuxki
	 vbyhD5pXmY7MS7oBclWUF1ySWQr7z4qeTLxWwFb5PXK/8HNkTmk6KCV5t9U0N9KzYsg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092952;
	bh=kJQ8qkH2z4wD8dbLC6vLK0kWaGsfbqWyXBqXOHLvi44=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Ezqv7w7EJcAsanF5y9/FCQcKjYAvCUklILnF5FAJtb8PoHdBT+CngLbIzafZSN7ZF
	 HwhDG/J8gid3jqFd2kUTJgXvsiLvx4lM7AvaanM9c8jTkrhIlRAF9d9yVYOQGNyzq3
	 FCDXvIrxqLqJUT1zAl7qT+E10kwCngFlG7qnYdkPNzU4ghNgg7wJpugMYqlvfQivg9
	 Td3kRrAI9I65exCBP4vGt2L2Xz649BZTaeaNGSD4PR2xiCIbXGsNGTt8svYYfuXP5F
	 UGjDgVXHx1f2FwwbSA4ue5LbvMzYedXxYEH+Hh90PXdWSyY2lTg3Vliz9wL0VMV/eb
	 pD5lcNti5c0/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 156398100F;
	Tue,  1 Dec 2026 02:42:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E3FD373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8FC4140725
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0fZaiGqIhRV6 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:42:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 97FCD4071D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nk9iA2+T
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 97FCD4071D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:29 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-702fd86d674so7359644eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092948; x=1796697748; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q5+ieZP6tdk8faM1TLNOgYeCjL0a006k5WrWtksnhD4=;
 b=nk9iA2+TyM0DrI0oha7gRzoDrnkEL3d3mOovcaciwlPVUlzxCLTdZmyFTRn7IAeHot
 GABGbsXuohz5q2i96hJ9fY00XcZW6MCcujgESgKUYBplNj+vBF6uEvDJLwmGhzV/s4ui
 vMVdC0JeGIw++TTKyUz7dHoi2mKM37vRJKrVOKBGDpc3FJ6+45K8ZCqP8CBXQrWGh/TH
 9qHhX+tae+Vf+pK9EN20S/Ehl7hZqR9BXZ9FsPr2Mx2teTTBeoUkRff5i+CHVWaeE+rI
 VLzaC6HEguq/GjcU6c30lo7q9RfUjLSA927y2OengD7sxqGpTzJnkcKxMfKU/wlBAS5r
 LZnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092948; x=1796697748;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=q5+ieZP6tdk8faM1TLNOgYeCjL0a006k5WrWtksnhD4=;
 b=ax3khSocE7E9s1+CiEb5c7KAMi9AKbLnv1A3na6g27JGDlERgx56CCaJNne8l4a9zc
 uLLLBTN3Zr7/9DK3zpTsvjIGRifdQdyD8EVNiZtn77EOW1wgpEzYXLM92sSv/9xeRuui
 wr57sTemjF8Cj1r6A+pXdMd1XMUVch66Ec8aF020NS8XGRO5YmpOnMzPef3mKTAnZceh
 OM0BCYzM7hxS7+Bmcr+M48d/wmpHP2EpiC5wBHjJWa3ICMJdGopfPRL9vCSrLr9TXe66
 2tMhsgK9GI7/+6v3lMhu269Gju3M0jjsfGB8P2HkWcU2Ao1mtK+Z29W1x2AbVbosMFHe
 hf1g==
X-Gm-Message-State: APuU4Z+p/m3hamGFBFkl/bZr/ycyfP8EX4lrUCsYuaez4Oq+OdWWMQD/
 YAAuvDSuIuIco4wAtFfpxJpfuKzMW1bH/3+k84qjJKZl+7FJ9R6l1GaUpdtBtg8O7k8=
X-Gm-Gg: AZFdTZcex/shx4o3xKWqi90H8mtOSbb8qyjJPcCfZp//gIFXD7TrHxzV/Z2chnUmr1l
 ajQIKbGHkpav3oa3LDr+7l2ymXyasgrATjuXsd9BW3IpOo8GwBBsqLA5CqQCJpUdBPjZ+2nnE5S
 Goy3YD0fDF+i6yW4z5nEJne4G0d4avRHhO8vP7qd9QjkxTG6qkU23SDOix0LcyuD26jn1rcv/Xg
 zPU9GM7KzfX9OfqqBdpAd/t9vAZVLeCWJQ3PPjGmhoFdqJVRQiCxGwOfEfVmouDI8pS9HfY5gFh
 xl6p48JCjMXUzsgu/bjWSf6MS9ok0knNN98pRt/2OixBUiTKe20Q2MymoEgQOclH+HAotuhpwvV
 Fcm1ShaEk6fCHQQwrmsw4im3hpiLyX3sWYIIHX6NdRzWjEwqbkKfMQNu4LeyMkpl5p9AFjI3nuh
 Ef5huaDo900Nr55cosp7aJGyTJe9fKZrjXrW477FWjtWLC1yNQTVV3JjHi9tg5W56MsafFL8gDJ
 2JKESzdotXEJannws+/qH03LLGlzRE5RSYScYMPjk2o9wttaMB655z8hiMGsqtroco1/sd+HRGf
 dNsSCtdsatq6zqX/GGsQYggos4TvIftEfl7hzZ0cQQQYctlhKYNA7TlB3CsjGlxmGLoiS98CzxN
 +7kCL22V0SPqPFVT04zeOF3Cxx0TjdJgOQ06K9VPD8aVAGOPmjWeCQjhtaOr0uqMszBVQeeNQTo
 mnON0cAkOAFqAix5Vy429cobM4gOI7zMHyHTI+1ou95toc2CMKKQT2vtao/LnpkjHTxNOtzpmmO
 PE=
X-Received: by 2002:a05:6820:c0cd:10b0:6d8:57bf:57bf with SMTP id
 006d021491bc7-71b3952ae45mr20880957eaf.21.1796092948099; 
 Mon, 30 Nov 2026 18:42:28 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b37ea818bsm24914023eaf.1.2026.11.30.18.42.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:42:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:42:19 -0700
Message-ID: <20261201024222.1876061-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201024222.1876061-1-james.hilliard1@gmail.com>
References: <20261201024222.1876061-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/5] package/python-zipremove: new host package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Needed by host-python-sbom to update wheel archives.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-zipremove/python-zipremove.hash |  5 +++++
 package/python-zipremove/python-zipremove.mk   | 14 ++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 package/python-zipremove/python-zipremove.hash
 create mode 100644 package/python-zipremove/python-zipremove.mk

diff --git a/package/python-zipremove/python-zipremove.hash b/package/python-zipremove/python-zipremove.hash
new file mode 100644
index 0000000000..ea7a989ae5
--- /dev/null
+++ b/package/python-zipremove/python-zipremove.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/zipremove/json
+md5  4127bb6f25f11bf09e08467683225696  zipremove-0.10.0.tar.gz
+sha256  3c5957c115447b54299d3a23128764b59c4558fc98c4b878ff2dbc5db8a62021  zipremove-0.10.0.tar.gz
+# Locally computed sha256 checksums
+sha256  8173c1c50482a9978e3bec2ea9128a0584be79966cec46e246bc0c9fc8435c98  LICENSE.txt
diff --git a/package/python-zipremove/python-zipremove.mk b/package/python-zipremove/python-zipremove.mk
new file mode 100644
index 0000000000..b9ff4c7353
--- /dev/null
+++ b/package/python-zipremove/python-zipremove.mk
@@ -0,0 +1,14 @@
+################################################################################
+#
+# python-zipremove
+#
+################################################################################
+
+PYTHON_ZIPREMOVE_VERSION = 0.10.0
+PYTHON_ZIPREMOVE_SOURCE = zipremove-$(PYTHON_ZIPREMOVE_VERSION).tar.gz
+PYTHON_ZIPREMOVE_SITE = https://files.pythonhosted.org/packages/92/30/47d65b9213f52df8a51f603cb0a2e5ef02c22172a8a17805e46c3beabb0d
+PYTHON_ZIPREMOVE_SETUP_TYPE = setuptools
+PYTHON_ZIPREMOVE_LICENSE = MIT
+PYTHON_ZIPREMOVE_LICENSE_FILES = LICENSE.txt
+
+$(eval $(host-python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
