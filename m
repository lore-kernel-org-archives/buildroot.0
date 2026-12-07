Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21026606A31F
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dAipGJaV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E929C605FA;
	Mon,  7 Dec 2026 14:19:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d2RytDWTf3A4; Mon,  7 Dec 2026 14:19:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF990606E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796653179;
	b=Hr1UAqXgtkCvKmDXUx70dRiltmSvJ0kNZu3BrR4goQC8G/ihMLeL5Y6nxI6hSsNu9/Yb
	 0ShzVcSzVdAZHG1RLXdtWFsoDQhjXcNZrt4jQDripKkZtfxSJBJvJzE1wqvtdLo49gEZr
	 2yni9Yfne1rRb4l5OjUd3tuRwR3JUWmbzVTTM5uePeHlsj6eOvU/7daHiLlVz2UjzAtrd
	 bwC5/Qq7r/606W58SIquXB/lyyWhD6MjrecjjU890ny+tj3wqw0LSm2bg7WRpmt1dmomm
	 MDuuKE6UU+lkroVTEkee4mDDS/FNRgBh+QDBarkNwvrwn3QLNtlcB8+oU1h1VlgRXsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NrN8SW7apbrkN5WkMN7o7KSUIsdiD/UPeuviU3utZ+c=;
	b=FaSmxmTFH/bMoK3UsUl3sRTu5u6vWxEKiG4R5PbeFPnS6kzZGb6+2+XTXfa8TGN9iEEh
	 SruPDg+ybki6dDvIZYtC5JGw31ipLvlZEst+b2LKGqwdzY/QwnIpD3uW2hTuHdmB4yzuo
	 aV7xJUYUgVu8MXrA8Fa5YnnNjcQfVKORPMtmRbhIsLLHQL+Z+uqWhwnGoqbtV7e1ouJmy
	 XLtJQCUgQZ6SnSFEFm6UIlkA5+Z1YwNzVzc89+VufQkRAtcU0mXnIoufeFIHOAs49Oimy
	 psTfeqCWxgx5fUbEl2zQaamESyGEQ7PNHfLj44IWWZwHmpYiEy6AkX4rKnQaT7g834Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796653179;
	bh=NrN8SW7apbrkN5WkMN7o7KSUIsdiD/UPeuviU3utZ+c=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=dAipGJaVMcziw+eEKvgFJA9mWUi6kYL5FAp7s/VfgHce/upfUbAGUVmlz9qsUqOJi
	 24d2DF78DrHEtdhPcMY54mp08j4qxKo760eWGzvYeGvxpxYpqEo7hDvc/yA7aOdTF7
	 JppEh7jZamBhsqv2GeH/ZxT1aXtGIeVD3eycnpA3jQ8fEfn2/dSlA62J4BFLMioRkL
	 V+SBVZbBsJxepVcrO7nmM7LgzoHWT8lSrLd684vFIQsXp5BwhYJK1r+pFaCKIlXl7Q
	 0t2VCOb7+TVvYc1BnUxceuhAUq0bKuNmMBFj0sf0LHZBJR6kAws0fXQy2WlDzi0wFz
	 EIkx+zAqsCToA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF990606E0;
	Mon,  7 Dec 2026 14:19:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7067E372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:19:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4CC82400B5
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:19:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5i_7TmHiYilz for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 14:19:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5BD7D40085
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=thomas.perale@essensium.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5BD7D40085
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 14:19:33 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6b87408c797so4353647a12.1
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 06:19:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796653172; x=1797257972;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BoCRckZNweu+93R2IxpprQSSC5lR31yTS+hUY8WA8jg=;
 b=2JivmjJQl8UsCCStLjjSDmCNVXArwvkBwcOrR6vXVpvVrZHw/4bSHp1RPwFRPI3AQz
 fwphaBdoFHsWQdsbovIZAXOxrckdRD28y1T2aau1j7eaxdZzjSn17q1ssn/i1+2tGm7u
 9mPuRF++gDSc6XKXVzYUMCa2izv8994obYHgv7griO/JpQgfr9YpJQBjWI2OlcrFMklN
 g7txsrgGQxzoPN8bPQ51cMERPWS5R5ah5+s0e6hCE3te40WGSYmYoaEr8omGRIcyOQnT
 C6UbvuwLb3KOd4QshxbfQWWHGfjWFdEKCAKLtYgEeJkuZa3Ux8w3w/b62k+Fi3rOCdGX
 4hjg==
X-Gm-Message-State: AB4q+uFXROgVNmHRo9Q3cay2UDUm287L3QucTqUT3Y5MDpmJ0s7JtUYK
 SjymeXR0mpVz1EtgecL2S4iFob6n+iOwFbJJwcn8MuhuNNpWoRtlqB9WPbtPtlJ+h1FBGvpQteK
 /NpOo
X-Gm-Gg: AZFdTZcOVVh3MyLe3rBkbiaDhFmG5EsRQcLSx3l9GXGw32AVtcrV6wtSvEBmnWDQn1i
 XDvSVcvM7b7+aHNo5MDadOl9tkbWAcbYQvrkxjO+11HrHkPxeDRfNRQ1LlJ0KilDbGS8T0JYiKy
 TAs767RG18m7BYyPrHgX73zE4gDsxrdWQExsz2J7VqQEoEd2CF3hRvlaEdN5wdsrJWKqAP4BKWy
 sRIwMmPK2dSqvzigNi2Cc5UKZz3w8B1kOfdbddmN76tesNYeJNpXRH1oq8O3mKZp75oxZulrcVM
 bk9bIKU7d1XNQ08RbKiaRMkpDTDuCXIyb8jBqA8CJRIVerFfnmG9LaegNNsGQM1WF6rz+lmbeZX
 cLlkMn5QviIwhva7PUzVrPycaSBaAdaFio/ZFBhnQKfeZo9pnB6br8kBcra1/rO+thVSStoLJPW
 IWVXdW9RPoAxylN298LBPUTWYbonr8mdJgA/Iy9U2RhoRsgabpIdT9AG/P9AuUdfWoj3AU3VfK8
 Ett1qKwSsWsDymfSdd++28jLNqh6PFlpu0kYZZjbPSGVEGmVIdTEN2cn+Oco1a9WX418BpZOyxG
 xcaYIBexwGKDzcnE/ltdUg==
X-Received: by 2002:a05:6402:1941:b0:6bd:2fdd:4d0d with SMTP id
 4fb4d7f45d1cf-6bd2fdd4e91mr1628899a12.45.1796653171880; 
 Mon, 07 Dec 2026 06:19:31 -0800 (PST)
Received: from arch ([79.132.229.115]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbfcd34csm3173503a12.17.2026.12.07.06.19.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 06:19:31 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 15:19:30 +0100
Message-ID: <20261207141930.140471-1-thomas.perale@mind.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x] package/python-pymysql: backport
 patch for GHSA-m75w-33c4-7v8q
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Perale via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Perale <thomas.perale@mind.be>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Steve Calfee <stevecalfee@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- GHSA-m75w-33c4-7v8q: Fixed a SQL injection vulnerability caused by
  incorrect escaping of string values inside tuple, list, set, or
  frozenset query parameters when the NO_BACKSLASH_ESCAPES SQL mode is
  enabled.

For more information, see:

 - https://github.com/PyMySQL/PyMySQL/security/advisories/GHSA-m75w-33c4-7v8q

This is still private but is mentionned in https://github.com/PyMySQL/PyMySQL/blob/main/CHANGELOG.md

(alternative to commit d6f393d20f6d982fdf16fbfc8abd8b4504011c6c)
Signed-off-by: Thomas Perale <thomas.perale@mind.be>
---
 ...-escaping-under-NO-BACKSLASH-ESCAPES.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/python-pymysql/0001-Fix-sequence-escaping-under-NO-BACKSLASH-ESCAPES.patch

diff --git a/package/python-pymysql/0001-Fix-sequence-escaping-under-NO-BACKSLASH-ESCAPES.patch b/package/python-pymysql/0001-Fix-sequence-escaping-under-NO-BACKSLASH-ESCAPES.patch
new file mode 100644
index 0000000000..25268cc3cb
--- /dev/null
+++ b/package/python-pymysql/0001-Fix-sequence-escaping-under-NO-BACKSLASH-ESCAPES.patch
@@ -0,0 +1,37 @@
+From 60eae5c97f5bafde359b58b748b30eb2810a74ae Mon Sep 17 00:00:00 2001
+From: Inada Naoki <songofacandy@gmail.com>
+Date: Fri, 6 Nov 2026 20:19:54 +0900
+Subject: [PATCH] Fix sequence escaping under NO_BACKSLASH_ESCAPES
+
+Escape sequence items through Connection.escape() so nested strings
+respect the connection's SQL mode. Preserve type-specific encoders
+for subclasses such as time.struct_time and add regression tests.
+---
+CVE: GHSA-m75w-33c4-7v8q
+[thomas: backport to v1.1.1:
+ - adapt context to the Connection.escape() of v1.1
+ - drop tests
+]
+Upstream: https://github.com/PyMySQL/PyMySQL/commit/60eae5c97f5bafde359b58b748b30eb2810a74ae.patch
+Signed-off-by: Thomas Perale <thomas.perale@mind.be>
+---
+ pymysql/connections.py | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/pymysql/connections.py b/pymysql/connections.py
+index 3a04ddd..914586d 100644
+--- a/pymysql/connections.py
++++ b/pymysql/connections.py
+@@ -520,6 +520,12 @@ class Connection:
+             if self._binary_prefix:
+                 ret = "_binary" + ret
+             return ret
++
++        # don't use isinstance here. it breaks subclasses like time.struct_time.
++        if type(obj) in (tuple, list, set, frozenset):
++            escape = self.escape
++            return "(" + ",".join([escape(item, mapping) for item in obj]) + ")"
++
+         return converters.escape_item(obj, self.charset, mapping=mapping)
+
+     def literal(self, obj):
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
