Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FD5606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Gc2Y9lER;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSTtMDf2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AF6EF80FA2;
	Tue,  1 Dec 2026 02:01:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gn5NELv7GgzG; Tue,  1 Dec 2026 02:01:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CFC7C80F82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090494;
	b=jXO7w2cH6TlYowygWnnkEz9mXnSgfQby7ittc11/Vafn0wrSCnFGCP+lYFnvAqsiT8UN
	 b3t5QASGdvMiXBD7zlpnsSP6yqCOVMTz4HpRPxKaoG/C/V8WBXKk/tdds1mSnIxMaqjEe
	 0TtCI2YUP/usGJ8xx1LiAM/CdpO5eNS2sxu7cfeHNBEWKPzK2TpRSMGseBdWM+nmjhY0d
	 AM6O+H+qxqqi5OIspVul3NcD8L25Uyd0tscain15t46ZbmwLfAeyVtrdx/PGPm4jzXlB7
	 U+l/V0oEYRpTQKT20+2TGG6CYON4pIdjESPIaukkCXFaCABc19XzXeOVG9o8UPfHrTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090494;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VHE+RdwYhhj5+HTOxMHlXM+fqvjY+fGwV4Oi00oR6IE=;
	b=c+GzBU8wwWhFuvrEXLVnvbUqFBc1onYwZzvasSLTmdnN4vS7KS6U6QyaQvqdiwY37xA+
	 h0B3DcuOuHKMzoZPmQZV2LoBtBELKJoE+1Ln5p5HFKpSTBetlMEf3EVcP60zkC/7YoNM3
	 QJmX37nzwT2cYCp7aPBEHpW1HWQBJ0oxsbKVRB33EmeEKWUcfGoaGnnFZ1MzvYv6h9pxk
	 7KUECegjXlNi8Eqha1d1HeDKw30pNMmRGQKj1H8TQl3ej8+vKm8vJMt5t+PnJ4/1yakZt
	 92MxgMiDDIpZOsOp2uz5++WRMsj/vFYEGxAP6NUg/cVmthSnf4dPEp1VRqeq5l9PFWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090494;
	bh=VHE+RdwYhhj5+HTOxMHlXM+fqvjY+fGwV4Oi00oR6IE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Gc2Y9lERbrIv9E4xQ/u5arMT3O0W+XOBP4aWd7hB7vbCQyEnUa2LXZHFDk0+M4z/Q
	 KefzbPkEcB6OOmdJfhAYKj3Pdzr865E1YrHa3VYuz+C/BnGjuTNbdtVPmasgZvZAYt
	 nj4XU+iDR3najdgwTx1yrosvqMFCcTh773aDGzdY94ZxVx0GDHHOWFEOh766o4J+X5
	 lYZo1eXgcis0yfNC1/6I6rDC9k6rgggPwbd6fQojY9cpYI8LuD6A6wOxx76k/kMXX3
	 iYoUHrg3B+gc/F8VvhacxfZAsFeMWK4caTLkdPnnRuuowwHvE6dSYCOW51xYHCe3eP
	 4on1E/f1Oo0xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFC7C80F82;
	Tue,  1 Dec 2026 02:01:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EFFE325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 90C284074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t2Bl4CoOkvgb for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9663B4074C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VSTtMDf2
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9663B4074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:30 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-48eee44b908so6170499fac.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090489; x=1796695289; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=v1NybN+IXT26pB+ovSPeYqTXBlyCEJHARHs9jPM+g+U=;
 b=VSTtMDf2Wl/6xjzY8NxdpFcxn8DGyilLq+w9Es6yA1I/XrNkh9npg8YS47D8o7gyFr
 QbEb6E7LYDKWoeXWgNqmRi0Th7JQ0+OYIx0hC/3rvGQNfTFAmaZNVi2JdL3aBpSg2jeJ
 NphROoyU0kOqAYAsDAIuNCYBg4EYzzhO5d5ctT7pqb3t04Ju7umcKqI067CccSnCaF8t
 tcqPoD6FxjbGl90rakUF84skhWDFX2qOjLuz0P0N/Gouzs0HeowtTVnE3tG0vqmHupMC
 R5UyCrClIwZMWcGAmLIaNT0ZbjSxuHgpLW7da1XGtO92ycjREw51OT0gr2owHhZTTo/x
 muJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090489; x=1796695289;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v1NybN+IXT26pB+ovSPeYqTXBlyCEJHARHs9jPM+g+U=;
 b=ZF+TPtDP1kgEkfUwaR5qh//K99bbWwfOnVt2wKEQ+o4oOfCCvfLjDsl/6o0FB2dC71
 bJU7hfNXYGeQ+RQzd/Mit0IsLIPTDXYjl/T1ZiVueWHvAVXiTsEGgY78aWo/AJafycia
 clWqBUetyYnGvppcJZBxKPQ4E4UsVWt09NUVKvw4o1w7Xg0RgDK0YXtMZvQJcuB7aE3g
 nn7XfPwP5bBNhMhKz6vDbF3q4xbBVz/WV504gFij9sneTMZa1I97ZeTECqEQ/p912DHz
 4PzTt78o5J2//pafM6wr+7ZFUHZbLRW7U5tlgDu2kiaKZ8K1KSHTvzelFcMJWRvWx3tP
 rkLQ==
X-Gm-Message-State: APuU4Z9TKKbIrhPu6prjy9xpVs66eexWSQpOOF3vkcfqdNqDu0fYnSyO
 A6j/dFYQvFB5CklV4B8tKJVU62fFY9ipbDlUvWtTydtzMzyerPknTG6PnuT0w4kk
X-Gm-Gg: AZFdTZfjR2p+HLq80TRrkXmr6XqzNASwey4ily9eH1LUfuyu0bw1FGaY24l7XWEmZUy
 D+gFShBQeeFD+a99wvoRT4tfkQlEcq5MZrq9QUFFIPpPwNU/b79xJad3xYHkyr4uBFHSWx4SVei
 KF4FCd3hG943va9K5lBw0MPyJpdKm90jSSxASArAsgAofjouIIMA11ZEtqRxvP46mfkTx83bWSN
 Y1Lw23dL9AAQax88HRb7oh3ROsxUHeBQjyuS+X2d4TP16I1w6OVwHdbKSQVLDWIiE79Dx1bBGyn
 MDEyof3gn0FWe9REKd24/NKAO0tOtDjFlGvlpZcguG/rahULlNQoDj39AbMLdkPStpwYVnd4cVt
 kUhgGKODOLcFpASUao8Ga5rb56JzBjm7eVn9+rV/tnFGKt69yYs8lyPRhZSJEUvJBGEZLOY2Tmz
 dNTWLNEEqyk3lG3N+vI8XMDKlaiWove6z+em+Vf/C8/Mqfa6TneVIAkxkHXps/kuRvVkQgboDKK
 fbcSQvB/AMbSWe/sosp9tJo2/LO2ySlVXAjaftxBawDXsL9bZY51sWD7GNq1wo7Ap3mdrQN2j4v
 v+dY2wscpu4n4P5bBSEUtCustB6DSvI/aQc0wwyzAdyBP3cnlLKHFObx7x6Me3iEM9rJX3UXouA
 +7Tie3RKq6+VZbtgSpotvhcudDn67hDq3vMOYCdToHaufIi21ALUiRoJ93LEu0sxcGpu1ZlvNoo
 ckf9k2twsi/+u+DY7DdxfpXldXtKmoLoU99zwzS5dlz2oFXcFP0AOUs+fSn5OcNq9t2N3WxPODT
 Sg+FTQat/kmnwC763KfBR1+yw==
X-Received: by 2002:a05:6871:ed01:10b0:4bd:2ba9:81d1 with SMTP id
 586e51a60fabf-4c9f510377bmr12741062fac.39.1796090489004; 
 Mon, 30 Nov 2026 18:01:29 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:33 -0700
Message-ID: <20261201020116.1873731-8-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-bleak: bump to version 3.1.0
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
 Marcin Niestroj <m.niestroj@grinn-global.com>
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

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-bleak/python-bleak.hash | 6 +++---
 package/python-bleak/python-bleak.mk   | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/python-bleak/python-bleak.hash b/package/python-bleak/python-bleak.hash
index 9bb610e9a3..9013f33f72 100644
--- a/package/python-bleak/python-bleak.hash
+++ b/package/python-bleak/python-bleak.hash
@@ -1,5 +1,5 @@
-# md5, sha256 from https://pypi.org/pypi/bleak/3.0.2/json
-md5  0e9fc5ca42eaa90f0aa99f6d2b941533  bleak-3.0.2.tar.gz
-sha256  c2229cb8238d5876b4bd05c74bf7a1aea1f88da39d2e51ac9dfd5cc319d5265f  bleak-3.0.2.tar.gz
+# md5, sha256 from https://pypi.org/pypi/bleak/3.1.0/json
+md5  b2bce2e281123a61c6443029751475c4  bleak-3.1.0.tar.gz
+sha256  e37fd30c4691c908d31c8b92ca55b92a22ab924a77c35579822c859042992145  bleak-3.1.0.tar.gz
 # Locally computed sha256 checksums
 sha256  c4029a2b63b3824ab68be841f414addbdde20cb79cdbe272fa80c0b2abe65374  LICENSE
diff --git a/package/python-bleak/python-bleak.mk b/package/python-bleak/python-bleak.mk
index fdbb7dc86d..905edaa249 100644
--- a/package/python-bleak/python-bleak.mk
+++ b/package/python-bleak/python-bleak.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_BLEAK_VERSION = 3.0.2
+PYTHON_BLEAK_VERSION = 3.1.0
 PYTHON_BLEAK_SOURCE = bleak-$(PYTHON_BLEAK_VERSION).tar.gz
-PYTHON_BLEAK_SITE = https://files.pythonhosted.org/packages/16/df/05a3f80ca8e3f7f5b0dba68a9e618147c909ccdba1468f07487dc8d72a9d
+PYTHON_BLEAK_SITE = https://files.pythonhosted.org/packages/20/88/b06eabb07b6fea66af0adf3000e1e1edf48e0fd39b731b8de27a093f4f04
 PYTHON_BLEAK_SETUP_TYPE = pep517
 PYTHON_BLEAK_LICENSE = MIT
 PYTHON_BLEAK_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
