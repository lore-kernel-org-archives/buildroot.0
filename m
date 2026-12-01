Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCDA606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ExSVU9dY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paZDIgDx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11D7D8106A;
	Tue,  1 Dec 2026 02:02:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EtVOhRhWrhQa; Tue,  1 Dec 2026 02:02:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4201F80FAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090564;
	b=deXxeuSHb9aMnmAIC2rOkzzFGp9IMgBWpjOcsby6jq8PX8DeS1ypPKTRJdhLXAwxw8JJ
	 QMty9BeUYvs9MHCTAyBbCt/Wusi2tKhHmXIw5zUgj/ILChA5PYLuUWHLs05qZBJSMG30H
	 8/VlkstTdq1BKR7uRJBg43jfKhATB6m0413XLbsgQSj63FyNxtIxH4bUib/D3nNxmynkU
	 lMhA5J/9BSMdVX89HIMY+30I2TMmu+fh287Mjw9xh72rsQHKaVUr8rhFjv+C5RHU5dyHQ
	 OHTq5rL6QyrZGBp23aGAfZnwTBRoLL/k1OMDVenh/ziucGbMUeJJ00BkXPVwfWPB1vw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090564;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=y/KYkW4yAr0rdNWVkQtZaG089Xm+BCstFBsuLgTipJs=;
	b=LCT2Tj9hE+cJeRRF5z6pRSvn6AT4QkGomd7l1MAttJ2jqTa1omq0yudtSAZ+b5WFgpjl
	 nY4Rwtd6tt+UsmkV91BJiUwQUcB1uViDdtfhNpICVPm0PadleuiS/hvC3bnW0i2Q4otrU
	 ZUPRjOnR4EoecZFWDEELlimLTVDPKgMiXuSwNx0I6s06cBmfT74APJYmANJs3sm6DhLSw
	 4J2Uhjgo8Zl57XAjpI69FYAWNqJFEs4XkhDnX7X0Xddez2vwIBd6n8nMG0WIl82h6JOcy
	 bic7MkxXUK4e5tRbFYWda/WOP9TszEycmOHQrqyNhfPh9pw1Y91viDSyC+60STe3C+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090564;
	bh=y/KYkW4yAr0rdNWVkQtZaG089Xm+BCstFBsuLgTipJs=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ExSVU9dYWVWINKYksMbkiEmQ7/3fxhdwfJ27mW0Xk/Yn6Itwl2l26FgNm7sLJ5ORv
	 2VoLzDeI89BCiIu30GgVlo01riCX5iH87exsOqD8UZJaXdDusglWbPldwDYRncCuJQ
	 x9l3GWb3etmMI6zxh4bCVy0GodST3ZlnxUAgsiU2dmC+rhQS9+5o/+A+6wQEsIOxvE
	 iQRBA7HVnKTGLNJ548Dne1GKHnZtVqk4M4oOohiiw7iwQQAsvvHTAd+aZ7HpFQgVUr
	 dpCWSPc2RwllXkxhBAtoXZXQOIi9U3cmAsI4GjRhBwLx0yXy0K1SO0LQbLDBHHe8vt
	 ZXPiUeN9aLDQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4201F80FAC;
	Tue,  1 Dec 2026 02:02:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 589CFD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 31B5860DC6
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a5CpR4HuaciK for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 187A760DBD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=paZDIgDx
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 187A760DBD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:35 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-843cf077f10so15424035a34.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090554; x=1796695354; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Nh4z56WcC9Ojg8AZ/EJmpZhlbPkKbPl5aFG+S7rf0i0=;
 b=paZDIgDxvr/22CFz2rHdXWge0bR+osXzvovgPyu5dZJslpU+SyMIUjHrMQW/HE3xkB
 MzGKgMtZexZ61zD2APaL7BHIMIzxNwJDSAAJpKpwyNKahc+mjfgN4WNCL44GMUcrczkP
 WPSLfsH6Tui0UHl9xSLJSLUdyglnLqmzPnfesI6gsSDC04cpryYN1ZbhiSy9RblmRTJE
 FRFIUIZHCj1vrA/zU1oVl0Bz1+/bVwD75W22d2L6Il6BTWaJb0oq6CJLRaeOEy8xciHg
 l/9c5sTWqnLQ9jc+F67d5M/cZdf1zEYEI2KY8rL9OB+Ea5W+l9Z39Z7mVZ0eyOMksOo9
 k4xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090554; x=1796695354;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Nh4z56WcC9Ojg8AZ/EJmpZhlbPkKbPl5aFG+S7rf0i0=;
 b=GAalxHP0TfuPiripEVItEaGJj591Bf8yentg+EfOWvAF5da7ETyNN/7H2k73SOwSGs
 GalDrz2wB9hggxblKYXYDK3bQ51O42KhXFvu9gOFhc6btjyyQ3iwnNvc+kuwAHzjtx1c
 WOukINYwe0wNlrPoQGEF1tIJMJGLsrseyVkOTpkRL/zi6LArWHsDAYJtMNUOkKbmcxsz
 /U+kogeHUNqcbIrcuIrtbD6Ub4+s5AnNNU7C4EWhuv4XSGf8boQYgBvNLEyu5UgXC7gr
 3jj0zs0x0NIQ6HgK/K/cqDUcZAVm/Jq6Ea7lWMrOmGBcOUuqiik232XECs9sspSsm4i6
 kThA==
X-Gm-Message-State: APuU4Z95uXd9B9NcOAglnlmP9YUsGqzyyL5nPyZC6ZPlLKPnlmicP1L0
 QX5iIowKQQk3jjGgN99So6ZyNwjIgWevz6rzd0TPLrKgqdLrHjfAWhRbdBFy3hPd0Gk=
X-Gm-Gg: AZFdTZe+L0VL/BGxCsasVrWrFldQYzknizEcxlZ68Gwdx7YK060nB988csgJUL+lF/K
 62pAuJaz9S42t1wA7SZApgHuJ2qn37+v63+IJWjyur/9o/olDkINs+HvLXOFOCTASU8PyrQmYZL
 o4MYoUctus0TXFL+IKUtJ7AAC+yy7mlxv504fChUj60Y0vo7be6im7UpHNbQDQu8GeVDMKTg5j6
 pKm39Agwc7WLlcTZsRq+RgYIsIYdEEFnGvDYLfiRyvE6KkGL0VlElEoQz7D8XMKmZ4TpJ8NEymS
 ui7EXf3KK7K0rUwkyh9J8RQDYds2AcvUDq3pMVtA4r0u8kuv+QNRJ+vzLYWrumlRcerD/q5I+T7
 9d+hnTjIEXLa7KtfBM3jpn7zo/6t+wT77RObWZAxFCFYKFWJCtq8/+R3e8mVmJiErlFlrlpaGMs
 vz88URLf8C3uumUyZmxdvrEU6TiCGVCEtxJfEqZQuhgumZ1I5Iov86lQhRt89oB8cFJnF5AgN7r
 e0ZCyDob7ktqhq8nRk4TIZhFuUIUonyFlGx6cytAiWOH6PrHrGmBS+oqMdcNcRlvZ+XuxymTv0C
 sKjf6TNFOfXX2PpbgZDFCMSrsd+gXS+TWYsx0UYrYdrV+ioiaEfOCkX03i/HhYB2mXk0/ZDOr1Z
 MOQD1etwPdM7t1sQ8Eh09gAZ9h1r3O2iQbf3AXSlTnSaQM7yhKrirtfNY5PSDQtGvLnNEV8bS0H
 NbaiIWbG9qotc1h3SUlPRCVBfUNbig7wARkNGtLC/o2pBISBkJcWCJJocvblG5N+s2IoY/fyxWJ
 J2Y
X-Received: by 2002:a05:6820:1391:b0:71b:8969:9d1d with SMTP id
 006d021491bc7-71b8969a594mr14905689eaf.31.1796090554456; 
 Mon, 30 Nov 2026 18:02:34 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:12 -0700
Message-ID: <20261201020116.1873731-47-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-setuptools-rust: bump to version
 1.14.0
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
 package/python-setuptools-rust/python-setuptools-rust.hash | 4 ++--
 package/python-setuptools-rust/python-setuptools-rust.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-setuptools-rust/python-setuptools-rust.hash b/package/python-setuptools-rust/python-setuptools-rust.hash
index 37b1407d62..0fddc69cac 100644
--- a/package/python-setuptools-rust/python-setuptools-rust.hash
+++ b/package/python-setuptools-rust/python-setuptools-rust.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/setuptools-rust/json
-md5  bf3129915879286bfe6dbf3dba9c8b8f  setuptools_rust-1.13.0.tar.gz
-sha256  f2afcf4baeee689910ce49cfa8aad4e08cce72f417449bcc32891b8664fdc726  setuptools_rust-1.13.0.tar.gz
+md5  67db91abfa96fa5c88f3b48d3d71dc48  setuptools_rust-1.14.0.tar.gz
+sha256  506bcfa4431dfdc864b669e254c5573e309adce30802b2c41a736804d0450135  setuptools_rust-1.14.0.tar.gz
 # Locally computed sha256 checksums
 sha256  b20668c1590582b3882854050ccfbdb7aee1f71a1ffe9eacc4c5aeb08a14161b  LICENSE
diff --git a/package/python-setuptools-rust/python-setuptools-rust.mk b/package/python-setuptools-rust/python-setuptools-rust.mk
index 7ac9fbbf67..fa0690ee63 100644
--- a/package/python-setuptools-rust/python-setuptools-rust.mk
+++ b/package/python-setuptools-rust/python-setuptools-rust.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SETUPTOOLS_RUST_VERSION = 1.13.0
+PYTHON_SETUPTOOLS_RUST_VERSION = 1.14.0
 PYTHON_SETUPTOOLS_RUST_SOURCE = setuptools_rust-$(PYTHON_SETUPTOOLS_RUST_VERSION).tar.gz
-PYTHON_SETUPTOOLS_RUST_SITE = https://files.pythonhosted.org/packages/68/ba/b31781d61bf9ee3c232a1d1160db11c11cdeae1d44e06c90723b25a8279f
+PYTHON_SETUPTOOLS_RUST_SITE = https://files.pythonhosted.org/packages/e0/16/250584d5e4838b75d6475a07a89bacb2f36272d97314f68fd1e895d38831
 PYTHON_SETUPTOOLS_RUST_SETUP_TYPE = setuptools
 PYTHON_SETUPTOOLS_RUST_LICENSE = MIT
 PYTHON_SETUPTOOLS_RUST_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
