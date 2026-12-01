Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B124B606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k2gPls/m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3VT0Nvq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 783E060818;
	Tue,  1 Dec 2026 02:01:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwSb33hnx8pK; Tue,  1 Dec 2026 02:01:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A2360607FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090485;
	b=D+nDxnNQPadUkXWZrOMc2cJUFaD2sDZv4bTKG5PDLXI6zUfkIxzm+JlarQUch4V3y7mq
	 9Oweg4pWFpnMwR7r7W75/zus+3I0A3bWS4Yt5iZgdQQzz8R+ONdK5onA5nNZkryS+9Sin
	 3610cDPcBAKhwer4dvQfSQ1Ud1ic6v4kWKPSPzCwuejm4Xk9ltc7/COkV0OtUA9PDgra8
	 UILsITkasb8P5Xb/wAWc4thGS52YSq4ykae9vt3WG86mZK/Tzt+rgz8l9pxXY2z5JKCUr
	 Pvndwv4sYedmhy/X0ArNYBDCKmZygp8pPDjlCcjwSU/xVAkqMGNF7ZC73VL8+50zHug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090485;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=F2gv9o2rP8mJHmHgSWiy4d4gOc4xaxm8AoQLZkBv63s=;
	b=H9TwizIf5uzA7NqseuCzZFGP/bfE1XwZQohkFSboflydCHlHmGzK2YT2eeE90Ga8yNcc
	 Z1HpHAJu3Ye9omQuSGhRb0YBvmrrO03wJYvNNdLj/BL2IhqV9cERt5PxczGOO9pG8YMyU
	 e45pfJIParOhdC2HkP8f1v8NCKAKkycpzbJGtb8arNOGWwi8vzeK5rPHfXfM8pBKNI2aL
	 HWllRdl8E2logX+Di8Birkg6WV7TztTtRxtxD/9O5UVRK/6/czll4MpsfP0UDsaMP2L5D
	 4ZucRQkdCy/MbyF/SrYWnDDzgUZf8O4d50nawMqYJCPxAK8YOFBczrH8fuxuXel/cLQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090485;
	bh=F2gv9o2rP8mJHmHgSWiy4d4gOc4xaxm8AoQLZkBv63s=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=k2gPls/mMctRBSzRbFgxktNqzypW4popxoX8ELYHIQ/HNzc1lR08yzlkDVFQqyDyY
	 BS7Rmc3DMwGF5ydsjSvwstOshXpYFMGm5EVc/quqEaxpDo+FXG+yhvO9KO/i+6PkwM
	 NdqHSXWD9d/ARFRtGa3tA005CGGtOFAho3L+xpOEGdsF3wiQStDUx7WLuiiodbd9aA
	 s29GxUhOijwcV45/WJ3Vsh3SxAgijv1jz3TtA1GLHiiznWfIM1Srbu6CQflnJzs63E
	 UHG9QSQhuUe/knxzRfCvPjSM4LCmnJ1dG3oyNqxOwx2UxG06wrZTWsaSFXNyecCFjr
	 Bcu4XGe5o0eLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A2360607FF;
	Tue,  1 Dec 2026 02:01:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 99863D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 970BB4074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FH-s4walphup for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A69D94074C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=n3VT0Nvq
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A69D94074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:22 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-71ae5389c00so7095321eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090481; x=1796695281; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jno4ydLhR/730KXhD3VzUTVcChd/LnP4UqeE5gRARlI=;
 b=n3VT0Nvq8cMb7jIuGMd3Dff9TUR2EytTxmQ8y1S7pJKQyANCLCMT9DTfvAr1eBH+us
 kMnTBvIDT2V8BvhaY0IHg17wWltROYZWLrOiZps7FU+dhn0HxxmYNfnwQmvevWYGtLL8
 NH9QQ9A5DF23BiDtyWPegksI/meiEvdR1oUK26jHmZ1O4YTsv0Gc7NiS2TXP/nb8Hgh5
 mR1z/oaVx33AbwedR7qQaS9jrBtFAQjeNDqiH5G9vO6b78EuN6E6Ip2/KuFKmq0i0lcI
 jwratw9AJhL3q8r9IzAm/9Atl1ZHk5Ef5yHSL9tP0pKlJlNPOSBrwgh7bjZHtdZLBLQn
 2sbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090481; x=1796695281;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jno4ydLhR/730KXhD3VzUTVcChd/LnP4UqeE5gRARlI=;
 b=xlEUAT5Rk6KS09sjfnlhg0mOr+A401A90HsgLwYyptGYxEOpluZjuOyvJ4nrV1ekEP
 0+s3wnLiOR9XRfhrAS0F9zP7B3T0/XXXmGlrAQX8zQYiIe5bl+VY0IU0wfWsI1Y4ydff
 upORfuPpdExtVtmkOLRhjHAliAPZBG/siPQkaSKkOBFI+ywu04OF3dmhjqNejEJnpgIA
 0aGxBXuNUNJAffqG8/xGThW6tNg5xnNhrkRlPxsRXSprmURMjCxIiOuAEcaMcAyTWzIA
 bKBhbL1eH96STI03TULsh+wvZEjUaBhDWHWVrdQcSHDrNbqLzVmnNzUub/MD2m/5cadK
 qgCA==
X-Gm-Message-State: APuU4Z8S6PU8miTs58BlonBS6utdeh/HZBd8NGJygFeYtRfNclRjYQ7j
 qvzZqAl0z5mG9IkTtsXtMDv/k9JnzzfETqdNyu81uq9vU9TU0tZDO8UVW36viMrL
X-Gm-Gg: AZFdTZeBMYtalmyBm+41j2Q+Mbso61ka48xQs9hIOP3ZDAWzja5dcaK2v6XjJYsMgVN
 53g3ceBR38aWcA63vgaejp+FKDVGhEOoD/0fMwUbKhQ47PV+g75insOy+E5sPkKPL3g9d5+N5B6
 zvQu/U+Qk4NfjVbxaDXROzPCS/p7qm71RBauOu7mYGWqm9E4cO4QwETf4azLraMaPDMc5EAad+J
 A92Krv1TKZMG1Z7PVDAd92M8zD1i93TAwca5/k2kvTNxEegmupJTSb0IAie8BK2RLhHCfpxLXMq
 S+cMm8GYGNDDh5D2yNoigh1JSQB7H+ZRMGpA3G3IiGc8CJcqK+ZsV1yie6ajbdEvQHewBnd8Wqt
 CNFLZIHfoBUofG8FLtvZkRnWbXsLOdaXJiMhMjsLgmiUn37P5lZyMN+XQBWzUadIgLvKPFRgZR+
 6amGqBH+OPY1T4W3vo6lTIX8NXhM6cFORbD5qorMWM8Ue0URnxW7iuVDONnuWmc/BsyjeIqwf9B
 lgdwVQRpRvwqb+z9SciP5SD4+MezV9pUajhXJH5mpdM+v4shUozRbaK/A6JZqCNhB60OIiq76MX
 t75iIEa6tZxJiHKC1PJSh9ycc+OUKJKujnGBNAU6EM0a24pjdYjPUIMn04M1CzdX6BConKWdHnw
 W9gE9Eqw5Hf3+/dQXkGrx09kYdh2jLAcWujcBgcLcPa6lP3P+d8KZb29QlbR7EKvo77zwHxtUO/
 BKVoSqDJq0+hLGLs4OpSQxmqMyo/ulG+p28RGC1pm75W0nSWdfUM1Vge6nzHpxLl+49I9JiCrxJ
 2QA
X-Received: by 2002:a05:6820:1621:b0:71b:7d6f:d41f with SMTP id
 006d021491bc7-71b7d6fe4aemr15289622eaf.3.1796090481030; 
 Mon, 30 Nov 2026 18:01:21 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:28 -0700
Message-ID: <20261201020116.1873731-3-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-annotated-doc: bump to version
 0.0.7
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
 Manuel Diener <manuel.diener@oss.othermo.de>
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
 package/python-annotated-doc/python-annotated-doc.hash | 4 ++--
 package/python-annotated-doc/python-annotated-doc.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-annotated-doc/python-annotated-doc.hash b/package/python-annotated-doc/python-annotated-doc.hash
index 5eee275743..0395a5dd38 100644
--- a/package/python-annotated-doc/python-annotated-doc.hash
+++ b/package/python-annotated-doc/python-annotated-doc.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/annotated-doc/json
-md5  bc5f2360d5687f8e822115c8a7ccfa12  annotated_doc-0.0.5.tar.gz
-sha256  c7e58ce09192557605d8bbd92836d7e1d520ac9580096042c0bfd197efacf1bb  annotated_doc-0.0.5.tar.gz
+md5  c823d23b84dc7c6e43f99f1f83f7f70f  annotated_doc-0.0.7.tar.gz
+sha256  0a30ef8f5322a4173720ae6712dc9a5e58f5a19868f3f167b4b5778db066c2b5  annotated_doc-0.0.7.tar.gz
 # Locally computed sha256 checksums
 sha256  fff170779a6acbf65abdb405c087f1cee1786691e4a96a4034517e4a504a0cdf  LICENSE
diff --git a/package/python-annotated-doc/python-annotated-doc.mk b/package/python-annotated-doc/python-annotated-doc.mk
index 192814a9cf..5626f921b3 100644
--- a/package/python-annotated-doc/python-annotated-doc.mk
+++ b/package/python-annotated-doc/python-annotated-doc.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_ANNOTATED_DOC_VERSION = 0.0.5
+PYTHON_ANNOTATED_DOC_VERSION = 0.0.7
 PYTHON_ANNOTATED_DOC_SOURCE = annotated_doc-$(PYTHON_ANNOTATED_DOC_VERSION).tar.gz
-PYTHON_ANNOTATED_DOC_SITE = https://files.pythonhosted.org/packages/5a/8e/38aa427ed5402449e226975b649c5dc73ccadfefeb95e6aecb8f8ea4b6b6
+PYTHON_ANNOTATED_DOC_SITE = https://files.pythonhosted.org/packages/0b/7d/bdbf3062e5dae31da8b3de1e3269110beb93d268df4a7f6d22b167c6cee0
 PYTHON_ANNOTATED_DOC_SETUP_TYPE = pep517
 PYTHON_ANNOTATED_DOC_LICENSE = MIT
 PYTHON_ANNOTATED_DOC_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
