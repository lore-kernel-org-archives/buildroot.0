Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27E3606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 23:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RZ5g9dwV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=iT6u0IC/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB72F402E6;
	Tue, 29 Dec 2026 23:18:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XxMQ1jLJlHV8; Tue, 29 Dec 2026 23:18:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D0BB640301
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798586318;
	b=dlLd5T2BjIKhWN+obhpwYbCsGPXz9C10rUfF69iPKkBzMTVZ+kow3dxdBHHAboWCvhko
	 9OibAB4UkhAKTZtoNTmWNE1ZRdwJhIr/HiTgf3kV5q8YKu7TeDMiqn9nxfkQpsaSp7YiD
	 uSU+2aY6/1cLJcJqT+VnmdU/+igaBeK15WgKdVDG/PJvWKhOpjXDYyyBIbQeAsyRNMGax
	 ardV9GcsTAeKkxXqlfNfPu+j3M3aEu/6G7LRiM0BqxT1MQSA7VwizzevynU/Ci8hgWYLL
	 wEY9RW8JzCIVXEIAHahXKEQ6MyZbNMoJ1eLJfg7GY79TV+7MhPjBtDatUgO9AFaAjeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798586318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=D+Wq+cmuYUQbpBxoofT0j1e4y4wGcr94QPaUlQrC79M=;
	b=SmA2FJB6Km27glj15F9PTeS7HlaRoFgDXNu8wCblclnLCS6uv0XxRVKDFGhZWr0IIsHE
	 jE65zlR4YAlqmcBsHd/MYljxTRgWcwhePz+emf9qmL4tmhvQW/uyAvGzzJYubYJSqOdEJ
	 BPGVutOA/86Ob3m3/w9gRmGkaqUwJRT1gVVoJCSmSbUgCPSmPcrUq6EtjTvnyr8+mcaqC
	 rFkuwYeNU4s4B4mTxe+Aes8KumhT/a8saWlsW1+un5DAlH0hN2lzYHy/cTRXBkmi2acPC
	 9l0V5JnJMwI3mPyj/W9o0sWF3JTniwVK6oJjh+85ekDzjFmuKnGtFPZikXqPeBa+qxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798586318;
	bh=D+Wq+cmuYUQbpBxoofT0j1e4y4wGcr94QPaUlQrC79M=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=RZ5g9dwVMJkCB7t2DqYxdB4BkZByaNPDNvU6G/UMTkM8D88dx0X9mVXtKi4Ot9Pkm
	 X0ijuNO5L+FcApbooNYlLNWBMT9gEcLY9ynHjUX/W7KhO+kfyClrUWjDrhGujouF8N
	 tMfoVSicG5i/pzEYBXLlCMaNj3K4eF8UPx4ON1CtvSegjn7Jjs11AKBX1llScaE7TV
	 8C6tIkm5kGeehO4c2S0A2m88Lx5K8NSjHSlCBnB9X8ZfoxTVGl4y1TibOFKOdcXIEf
	 4SSj3jAyYcQHj+xteLJ87/MTy0t2tPs1NvEpX7ZaMHRXDn7KHdZ//ZHwymE7EtQE0H
	 Rao4jekitJekA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D0BB640301;
	Tue, 29 Dec 2026 23:18:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B6FBF43
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 23:18:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9D25C80AA2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 23:18:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BUQ3kf-Rcqmy for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 23:18:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8FAA280A86
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::534; helo=mail-ed1-x534.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iT6u0IC/
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8FAA280A86
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 23:18:36 +0000 (UTC)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbce3d1so7317920a12.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 15:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798586314; x=1799191114; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yyIwngSHchIqOHawS6dJg9ss9uhFY+YSnQsIXscYMnE=;
 b=iT6u0IC/a21h0aXyo1KXZTzIQeaIT7ErvHVa9IeKPhE7NZeWQ0j4ftPRU0HtY5Dd66
 CkumosSQnabeB3BYezC9Vamm8zC/rJQ1utiH8evMgJwUTfpYcQS70VD1kpNwHwI2fXD+
 98c7EBEewU24vFnO+izJlrY/w9zo0kgALiU0Z4lY0Lw/8Uwz+c9F++lhj8H7iIVqW9bU
 h3SOudITJsxLfR9Y58IRccGRvqf9Xogiy5mVjxF20zIMh6w9Ip0fpmRwjMsVTzeMnfoC
 1Lc+z2zft+Jtx26O3v6X/dGt+oZd/k8zxLivp47pEMXuQwjZY8/Cw0kvrOOyXyDaGHOv
 PCoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798586314; x=1799191114;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yyIwngSHchIqOHawS6dJg9ss9uhFY+YSnQsIXscYMnE=;
 b=x/w/9d0O99f010p+BZgryxublNopvhhmQWCMfZvurq0s3osA2V2i7pB4tp08C3JaTi
 4YH/mDpr/IZAl50tizqYCPUi5GyenVP/yYi0AQCFxM4qK7dUBro41FGauQOGUQGg54l9
 G3d2JJ3Y13dCpT+aeodF49WBph7xi8AQwhs0Vs98aetmbt0E/GyIZ2HqdG9jqMSd37LK
 0gT8/NdbE+jk88VplmVpt3ZspI/iR6MsNap+UN3JZKuJYq7ZWj0M8VC32aAe2h2qa471
 JFnHwoIO4JgUYV1bHMAw0HgAzNK73bNFTVwhQVQnUqUTtFUZQNtdPIFiDsJBQ0IQyXlF
 kQkQ==
X-Gm-Message-State: AB4q+uHVtESXe6UFeIXlnZ6J28VNgJAM+IFG7zUnU9t3T3A6LlMO/W7M
 6fJSYMEtngsm613oDgsnAvHoGvvtVGiGfvOGoWuWT5ihY5NyQkyNXGZhdjyUMg==
X-Gm-Gg: AZFdTZcWYKlPmsmxXY5R6FK/iMAmfLHc9PRgWCyXgo17DF1KD8O3XWU/Z6wgz464N+c
 bmtW/aDMrB3n/ozyRgXFjq2qCdLyVuNbg7DLQvKUx7UmlFD4wxyxYrFTa7hc1KBfSKL7GSVNKh6
 jBOUcKiMuTTt8qW8ZqF6Zdkt0A5ARKb5xNq6QcTrrv2H1jlYZues4YaJD9bWxfKc0oJgHexO/P8
 /p5+a5Hh09QxSEJMBOfIrNL8jY+NiqlGP13Y+IdG0pf3Q1piLNRpmiOJ1knU23qx6aowIis9CM0
 oZfgXXsg4G47etjITbzC5xAbCEWr8JgbxRezNoZInnc46MX0Ou4rBtYdcNPgn6t0uo4ZLE1O2fG
 60YgLVsdzApibKaAAglF82Gq7rHu7jgkKMK1hoSw2E6BvYZgosvSbbp031ERW7lVUFCkaYtgkmO
 mv5sT8IxR1sjhmNn1DLZfWHgHtcx1jEhExTRs4sIgWymv8bz44tiutQsBvIsfGagEiVbYW1iTRT
 3uqjUheyWTJw6uWMO2QOkmA0Lj1jUWJ6g8A3NdvwcoGfyGVEV6A5EueTF3Rmw9XAwMzl6NObgf5
 VzgknZOitOzbOgqIFTS1GAGugu/hIwMlPm8YdpTIosU05YOmyVcnoCAL5Bxd0NtPPrcO+S68pwh
 hknjGF36zh+LWGhy5w/rGe6GiKhWF7A==
X-Received: by 2002:a17:907:1611:b0:c59:db12:1dcd with SMTP id
 a640c23a62f3a-c59ea812da6mr1242664866b.24.1798586314148; 
 Tue, 29 Dec 2026 15:18:34 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a43eb7dsm923928466b.9.2026.12.29.15.18.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 15:18:33 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 00:18:33 +0100
Message-Id: <20261229231833.2073598-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-wrapt: fix build without
 host-python-wheel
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a patch, submitted upstream, that drops wheel from the build
requirements, as setuptools builds wheels on its own.

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...op-wheel-from-the-build-requirements.patch | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 package/python-wrapt/0001-Drop-wheel-from-the-build-requirements.patch

diff --git a/package/python-wrapt/0001-Drop-wheel-from-the-build-requirements.patch b/package/python-wrapt/0001-Drop-wheel-from-the-build-requirements.patch
new file mode 100644
index 0000000000..7f9cc7dda3
--- /dev/null
+++ b/package/python-wrapt/0001-Drop-wheel-from-the-build-requirements.patch
@@ -0,0 +1,32 @@
+From 4d042c4bfd1dc2fd674291b3b7e0e8d19fcd39ff Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Wed, 30 Dec 2026 00:13:05 +0100
+Subject: [PATCH] Drop wheel from the build requirements.
+
+setuptools has been able to build wheels without the separate wheel
+package since version 70.1, so listing wheel only forces an extra build
+dependency, which breaks builds in environments that don't provide it,
+such as Buildroot when not using build isolation. Require setuptools 77.0
+instead, which is already needed for the SPDX license expression in
+pyproject.toml.
+
+Upstream: https://github.com/GrahamDumpleton/wrapt/pull/385
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 62bf361..ee9d290 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["setuptools>=62.0", "wheel"]
++requires = ["setuptools>=77.0"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
