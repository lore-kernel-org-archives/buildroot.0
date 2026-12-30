Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389D7606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 22:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s70upzKX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=RuBX7YEl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0C696606F3;
	Wed, 30 Dec 2026 22:53:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yg95-hM_sgOH; Wed, 30 Dec 2026 22:53:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1A55E60702
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798671229;
	b=SwQDgmK6rQf8p0Y87NYOKO6Jpw4dOiXohU929nVi/Qs/KfN5t4pZiIMPlHFa3dtbOupW
	 JuF90PHDYtNA0VwchVjmNqHse3BQfA3BVLbChftEnTRQw0meBK+mMhOqqWMJOPkoyzvcC
	 2/Rw5DI1+949m6yoPwmrqOIioMlAWV9+CfU+mLFxSHQXBAigTS4LR6Fs511VBPg3ZzP5h
	 RrU9RNE3C2QDuBd94b9pOTo7fd5XXV/G5RLcRAgD7F6GfCWBjSWIdH4ULBNrMo786kBt2
	 TKnoX1XkNLpTdX2C1HZZ+6lwGrW6HvdwQKtNaNLj/IaOSorR/kZCqLp4Tf6sRV4Lbfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798671229;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=seUiCLrWfSaVQXefIKyaYm3+aaOXo+TjCDUayR+3CNQ=;
	b=heyagkj7hMJ7ngeOXlU1oppTIn9ZAzhBQRSQujalQsZkD7IPDZuMdfzGMCB3ME4VUF61
	 6H7QDtcxtUaf5r0T1VcC9+vgK9HtZGfM90LZNfhyb0HkXM4oJ17p5qtd/P3/Zc1epBHPy
	 cc6IDqXVU/H6gwqM5AaUImJDbafoVepv+7Lo+Qvc9+fAp6qkPe+gm8v8+i8+zoK37aaXC
	 wMnJw97dQq6cIz+bL0QXSYdhNdotoO99oSkq+TY8ReD6kwncXi4DqxoXdUVBox23RGk7v
	 Cfnv+a2Ewy1H33m+0D5A6DW0oiZoKJYCruqoaIq+9ehN2l6gsh+kUx66u3rj3qKPrgw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798671229;
	bh=seUiCLrWfSaVQXefIKyaYm3+aaOXo+TjCDUayR+3CNQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=s70upzKXh8XL3yOUcoB7UsYd++IMA/4h3qISAO+o2/zUbP+YXf/V1JXiqdwEgxVg1
	 qShnY3LObO03gs6/YMI21fqOA/XrGmrQxdxhlCBG+9Of0he7GzrH50cQ/TAoFlU1pw
	 pJdYFcU/SWxBzxv6n5VsrfUBY0nZr8XDcyBOTTKpKY8HHOFAerMa90lbnkCnfUr+7F
	 24sy2nF8o95n7tXEOOc4D3yEkgCDzvbVDgTVXU8Iut9r3+PU9awVDivFLokrf9fiRC
	 yCovl/5ZMI9QjmZguZZKQVYNJkZLYQH7BI8/vgXSSRXRGrMfLs0mHeKp4x2+pPMHfh
	 K8oiUYRv9t9rA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1A55E60702;
	Wed, 30 Dec 2026 22:53:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B38CC33E
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 22:53:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A4CFA80BAE
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 22:53:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZUg0mGA9moyU for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 22:53:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 759D880BA9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RuBX7YEl
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 759D880BA9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 22:53:45 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c55e785b41fso1177577866b.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 14:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798671224; x=1799276024; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DG+78M9uFoJK/TtfBn7AiNixm3BUDILLlXb9wHt+/Xw=;
 b=RuBX7YElSz7nZYbRMjc9RGD5neEK/qjjxC9K20LRkM3QIy8fQ7+VIOhcTAwiqhITox
 DQoRD9uXwKM4SXdcH6IxMWiusFkEPUrL2obu/WXNruA3KIHKc7vMjDlp2j3pOxbQSlnu
 cV9zoCjjVsK3xCuR6JK/wGn2lTx/K5qniwRBpch9qdfVqrnWu94EBkMztWb8ScPkJycX
 rGspWamIbDbvnYma+Sxf1QHnAIJUrKNozfE82Iuxf+34lFXHOJ5NB6vBZdNDNqhO3qmu
 stjU17DPX5oARtz7n63FPyw1tLDnPexvDKi03trSPj8vctl8Cb1XKn9e+YvCdw7sWi8X
 bBrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798671224; x=1799276024;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DG+78M9uFoJK/TtfBn7AiNixm3BUDILLlXb9wHt+/Xw=;
 b=M3nMt2/8UJgPfq2k8F2RxYO3JVqswbStDCdHTQ8azwmYOvRJXNhWGhgWGmkOubwEgB
 4Z9fq/iGAp99BqNGkAhC55iLccpROVha4IuL6AlFJoNYg9I/57p9oUR3ePTmHogVCx7I
 IoGeqsLrJZIgv+jusOuDM1quxPBPKypxPfSu/MZ0bbMVA/PiAfo+PieG+gtj9pLEygEn
 UooeFWeQyqjKqryzQf9hRjd5wNL/MPuzOdeXo4fSe9gEctflkmAYW+cS9AEK09/xjyJI
 RTKdQyI7XZNz99r//626VSFYcgifsiFkjQm9iOqCeSEshtLjKvEstf1QLNPBpPSXLCBk
 8WJA==
X-Gm-Message-State: AB4q+uGhBucBjslXCoMmUnlMta8Rtjfx/9eMyXXOFfCsCEtOdSmCDlMM
 XDXY34A4JKQzw1TyLBWIYNb1iE2R9wiQY5tHg/Zb9fI7K9yqrzjnq0rQ7IaSxA==
X-Gm-Gg: AZFdTZf/v21MP/Fvt0hDfaZOcCB4AUv0YvRgd2X4WY2heeZEjFLyf3F68RbmRKpi8A2
 YXuwNUXVFnHvNbN2AkrFNbN48nD7iqtTDRILU4jwh8X0kpqe9A3+Y/7WuNF8+s01SFNcHbzx4Br
 dZEH1Bf1JreVpqgPQexxdFHPp7/J/sR3koWdNKdzybkb5VdKnh8fadbHwhDkF/PyLpI0sEFt2sg
 C26NuQD440azBLsSHmDkAnKfkX5/JOURq5Ui/ncXHIWZrpOFhqPkaXWO0HyS+Ob3JTa22gm1YUX
 BBxo0Qc1gbDnRI0HLp9FMutIXMGdR31ulReWkLxl7Fw6sUkve4w33/0HaUPmHFkqNjY3kT/QOwD
 4KBxd/eT7ykcxlgFax0j9e36khCN0+NkwjFmmY4dVaiyTuUnce1uFCLOVfpeGhJhBDYVSTAjmPm
 he+Zvw/HmQV2RILoY6Y3eykz7JQFUsl1/WSiNfF58R39LyjHtGsR4/r5xN58+rK7NMChgQImNU7
 sHi1tCPx/wC9GJeze9LXqniquvJWGEhEU27KvCl3POizMKkFu6/FRLTIqlfYSfReeg0E3FLqNlv
 ZJ34xMMUsgroSke2mAHKsdUA9lZDTLRgaTp/qP0v3uESrQjh4bJbAeKF7nC47aSelY3LShgSOUq
 M5ovhqK5B693kWjttwcEG6xXa6vVtfw==
X-Received: by 2002:a17:907:7ba9:b0:c56:6546:f047 with SMTP id
 a640c23a62f3a-c59ea80ec03mr1611843966b.33.1798671223758; 
 Wed, 30 Dec 2026 14:53:43 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca76bsm1013255166b.19.2026.12.30.14.53.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 14:53:43 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 23:53:42 +0100
Message-Id: <20261230225342.2650317-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/python-dialog3: fix SyntaxWarning
 for invalid escape sequence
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
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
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

Backport the upstream fix for the invalid "\s" escape sequence in a
docstring, which Python >= 3.12 reports when byte-compiling dialog.py.

Affects 2024.08 and later.

Fixes: 76cd14167f5eb3ffe22e131ddbbecf9bc61f2ef1 ("package/python3: bump python to 3.12.4")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - add Fixes: tag (suggested by Thomas Petazzoni)

 ...valid-escape-sequence-s-in-docstring.patch | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 package/python-dialog3/0001-Fix-invalid-escape-sequence-s-in-docstring.patch

diff --git a/package/python-dialog3/0001-Fix-invalid-escape-sequence-s-in-docstring.patch b/package/python-dialog3/0001-Fix-invalid-escape-sequence-s-in-docstring.patch
new file mode 100644
index 0000000000..c8a89dbe63
--- /dev/null
+++ b/package/python-dialog3/0001-Fix-invalid-escape-sequence-s-in-docstring.patch
@@ -0,0 +1,30 @@
+From 40783020d5f0c73a4a14a751c0886f552a308bd2 Mon Sep 17 00:00:00 2001
+From: Florent Rougon <f.rougon@frougon.net>
+Date: Sat, 29 Nov 2025 14:23:13 +0100
+Subject: [PATCH] Fix invalid escape sequence \s in docstring
+
+Thanks to virlos for the report.
+Closes: <https://github.com/frougon/pythondialog/issues/15>.
+
+Upstream: https://sourceforge.net/p/pythondialog/code/ci/d982d2d6563e29bd32063491242718e90d8403f5/
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ dialog.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/dialog.py b/dialog.py
+index bc340c4..7ac009e 100644
+--- a/dialog.py
++++ b/dialog.py
+@@ -3676,7 +3676,7 @@ by :program:`dialog`.
+         Display nodes organized in a tree structure. Each node has a
+         *tag*, an *item* text, a selected *status*, and a *depth* in
+         the tree. Only the *item* texts are displayed in the widget;
+-        *tag*\s are only used for the return value. Only one node can
++        *tag*\\ s are only used for the return value. Only one node can
+         be selected at a given time, as for the :meth:`radiolist`
+         widget.
+ 
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
