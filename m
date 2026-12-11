Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3026606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OmvnoJRU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CsxPUNRW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A025240C3C;
	Fri, 11 Dec 2026 17:11:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ON63RR8Nql3D; Fri, 11 Dec 2026 17:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 981A840C35
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009101;
	b=A4iyAqtJJ/lF4pradf7i6jRv4NM0Nqxu3eceWnqut/e1r1W3AnWM8oT6v4Dw6DgtGcRk
	 mUS0aaL4dXvnC0iJE3eK6PX8UMLLKjAqaIpeGOAYujt2l1eQ5VXSHcIZgygLfC18hOfXN
	 Wjd5a6s7wktOJWJKOC6dAvYLNnLQVl2h/OFmXGflQ/JU/YLDc7EgVBw+VuoHeFE+uqdLm
	 sLTKbIHFwaBY09zSfB9VltYtxfFC3a8u9d3uu00rItQMDCbbmCkQH3R1yWnpt6Gag2lAf
	 n5dEAc2sYgg/DAprb/JJEiupKuqOSjoApLF7T5CMfY13ESVGdjk2rWfaswTFDTKOqTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009101;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=GbYkFCZ7ES5EwCneO5bL5oYwFrijPNgrYePV5TYH3rY=;
	b=oYQX7liSVvL9z/hh2zoKzwAqEO6Br0Vl20ujYQiMZxLR5Zdyq3xk+hAdJJSipxKmNftw
	 aSCZBfpVUUpkEeSxYKNA8PBGAKFfsQNmB4CCxsm124jmk5JdA4BTWckMOvVkXhlwrb0AA
	 eiZ3AjIAxczZqNElUfGUMU6xcJ4gDdYxxrgEA4oUjSsZRZ7p7uQULDtGoeGIF8NgP9dwA
	 MphZw9i2Z4V9s8ZywXfB6oJJFnoIJwyXSCnfT84FM0ETuim1yD28EVRPAVxMMA8+bV+BX
	 C3rjTx9FKIca8dvnDCkgQ4LwtUeyMOOjixgpX9EQ/fWyA9+5G2L/3fvQ6wc9cjBlnpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009101;
	bh=GbYkFCZ7ES5EwCneO5bL5oYwFrijPNgrYePV5TYH3rY=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=OmvnoJRUvSSsuL4ERdNz0EvVP7XDqD1rkI/SQR1lR5VR7hNbXGTv2EfXsQMXS2Jag
	 OuL6ofA9GgGpvMAxQ+/74boRfJpIu0AQZKmCZuENEcgD3PdukXqaSLduVBGHlpcgHZ
	 ViUn17dhJloY9f1KyIx5NYP3e6aLZpUgtFCH0mAjzFao5I2G+h8ZFxlKDvSdlWcHCr
	 Go1TKVsR+v26ie94YCri5bfM2+7bHdQDrv2b4Lo58vZLLSWsSa16HcITL2UeNWHsSW
	 vJWTfL9a0DyEL6MoZsbJM/2kaQfBI5Mj/bFbTBKPXR9FxDAJUy7ddijFAbM2mrOV81
	 mt8wCyFnZYElw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 981A840C35;
	Fri, 11 Dec 2026 17:11:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D2732FF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1B40260626
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0iGGGzzbgUj4 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:11:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F3E960AC9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CsxPUNRW
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3F3E960AC9
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:37 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-843b6f8e2c7so1278995a34.1
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797009097; x=1797613897; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qN18+e9ir9/lIYzll1Ych8z5rddxYD6h4RxLamYizmY=;
 b=CsxPUNRWuANFRUeVPV7mP2KgumiA2aPSZ/o3GrSgaBnkY5upe+F0ClcrsApFt79fhE
 +DjQtTwZPLvAgtQ9Kzwai00OJOItHsh1PlsgXnZeZF0Pn5hQpKZW7LDYarlOGAP9dAnz
 vwlNQHZQu6Q5eC6aaVqcCkkddxmUuY+1c8yZJRuabYy64XW8Wo+TGyx/RPiZ4LsFHj7O
 RF+SSuJF74PrYMIcJIky3Vv7fqxz/peXwKZhUJtyTIUJw3Xsn30DlAx8ciOCQU/hKpcG
 lpDr9mVfSknf+ACa1KsjG32AwBcW9/WqViCIPwmERdilWcsKgE1FHFVE5dzEIqRnexoe
 f5hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009097; x=1797613897;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qN18+e9ir9/lIYzll1Ych8z5rddxYD6h4RxLamYizmY=;
 b=cU68mHyB1l4YeI1xn+TVRk6MNwDdRKzXqDBDQJOvSude2QkUr04i2ZWDdDI1sS0MVk
 qL4dfex0wptb0F47CwWw81vBxBcq8SV4ZGlFYvMyB5BafXP+t8J4yOm8hx0OiSLQWdYo
 BeY0so68W3xpHsFmmt++BBQ7x2YHJE+Rbwy56ICB9i9hJSlK3RjqZ/LopX9Z+CFDRU9Q
 Z8AtWjJM4IrNhjKY+sWa9Aggc21CqNtH/mK3jsXpmR+R9uEjS60Ily1MqY6obtNlz9SU
 SjVEWjzEWqZzGmke4MIfBqSVT3gsTHKHZAvW9JhQlRPFp3IHzicz9KGU91szgHEIHm5q
 NHlg==
X-Gm-Message-State: APuU4Z8X0tYs/kgqDLcGIPY9vlDxPqziLJtjM3gMDPO2yPJeGLgFi0S5
 B6c1AA3YHKoqocCiPdOU99ME8524UMgh/0bh3DthXIDuFXTr0qAGRpThnDj8ZVitG3k=
X-Gm-Gg: AZFdTZcRsREa/I6/fNkuv3qIjrK8+oRCOq7Z+6trBK4fY0wQY/kaFXyjidwUCl3l0j3
 +epZeA4PqZNv8YuEZZ8HXmmVZDUAJxdZjIA57fxIxRZhCGAnuxiYiOWktntV/6f6qpdeqq1t/Gp
 imxs36n/qpX/f3nF9iRzrZMNea6vF2AKbIVH6u1DiYkZrDHhB2Emx61ooAKZyGLgDlYP+E4Nzj+
 tKjopC5g1Tm/Bk7cq0qNnIjbe8MCLsmyUOCE6NwAB4+9jveC9YND/FPkb6BPoA7+33YRwQtOSIT
 +hBqXws7goH3L07Tdrvr+uHMaaYEpgQG7XwKgQRm+9gSSLcP9eSTXRyb/pxo+PKbblA52ZtgSDS
 DGap4fboxddEP0VIQyAt2TEcRKO7EeXKD9ZFsVANq7fKxkIV+XdT5IY/wRLv1j3Ht/nw25VcOT1
 uBpMVnqDtDCeUvZwiTSJldOnay3GMdaKaaiQMbbFs9PIzh20NNfopp+C5BHD7k5o1VXdhG6Jf43
 RQWzuJ8fsF1zrt0erhX7Jql8T/tQDYcI3tjjV1M3WZ2qfK94a8438au9uUN84/z7o9ppeNvP35/
 kkMKLAhIUFwpuzc6AvmIT9meHswQ2np4i23Q6W0BpWgso6ps9whT7q0MJlDIOKNF0ywhJjS9gKD
 uD2QEQIcNYxD0I6gA3C2WaWC6ASe+6QcxBUf2uqTX2Q4EUFDLXyqSEqKnYcY7eGwuTW735KYFtZ
 bnyovTn2DY/Lb0E5hn6zwOpanLbu5g9KyHgTcvpNGx88AbSWp7dLRKoo+3EmZBQrPXCBCrKatBU
 uKMjs5DXu28cziNOs0ZVLTp0zU/cRVaXRh82bM0AqkPJrQ=
X-Received: by 2002:a05:6830:314b:b0:864:4c58:7c97 with SMTP id
 46e09a7af769-8645bab7666mr3753622a34.0.1797009096674; 
 Fri, 11 Dec 2026 09:11:36 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86460d5778fsm2042827a34.16.2026.12.11.09.11.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:11:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 10:11:20 -0700
Message-ID: <20261211171130.3630445-4-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/{python-}protobuf: bump to version 37.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update python-protobuf to 7.37.0 together with the host and target C++
packages; the bindings share the native package version.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/protobuf/protobuf.hash               | 2 +-
 package/protobuf/protobuf.mk                 | 2 +-
 package/python-protobuf/python-protobuf.hash | 4 ++--
 package/python-protobuf/python-protobuf.mk   | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/protobuf/protobuf.hash b/package/protobuf/protobuf.hash
index fa913949d1..2a44d9fd8c 100644
--- a/package/protobuf/protobuf.hash
+++ b/package/protobuf/protobuf.hash
@@ -1,3 +1,3 @@
 # Locally calculated
 sha256  6e5e117324afd944dcf67f36cf329843bc1a92229a8cd9bb573d7a83130fea7d  LICENSE
-sha256  3d9642a662d10e68ebae5e53f14dcce5105684212d5078f8e0d47d1ab3ae6b64  protobuf-36.2.tar.gz
+sha256  d754516f16e6b7ebe8a7bb7584e58660732cfff9e26a06d559153d72ed52467d  protobuf-37.0.tar.gz
diff --git a/package/protobuf/protobuf.mk b/package/protobuf/protobuf.mk
index 7f42b40f04..03113495f0 100644
--- a/package/protobuf/protobuf.mk
+++ b/package/protobuf/protobuf.mk
@@ -7,7 +7,7 @@
 # When bumping this package, make sure to also verify if the
 # python-protobuf package still works and to update its hash,
 # as they share the same version/site variables.
-PROTOBUF_VERSION = 36.2
+PROTOBUF_VERSION = 37.0
 PROTOBUF_SITE = https://github.com/protocolbuffers/protobuf/releases/download/v$(PROTOBUF_VERSION)
 PROTOBUF_LICENSE = BSD-3-Clause
 PROTOBUF_LICENSE_FILES = LICENSE
diff --git a/package/python-protobuf/python-protobuf.hash b/package/python-protobuf/python-protobuf.hash
index c4b333e629..cdbaf20705 100644
--- a/package/python-protobuf/python-protobuf.hash
+++ b/package/python-protobuf/python-protobuf.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/protobuf/json
-md5  905e08d5b281bc0255336b03db97f57d  protobuf-7.36.2.tar.gz
-sha256  497d0463ff3316681da6c0b9e8d06cb465d61abce00b613ab42226175644d1bb  protobuf-7.36.2.tar.gz
+md5  4fabddbc0ee6591982d0a1859dca9c36  protobuf-7.37.0.tar.gz
+sha256  0d80590cc4d9a7b0ef96537fe9e4dcb5abc9219eea11c8f1db59156940a8ea68  protobuf-7.37.0.tar.gz
 # Locally computed sha256 checksums
 sha256  6e5e117324afd944dcf67f36cf329843bc1a92229a8cd9bb573d7a83130fea7d  LICENSE
diff --git a/package/python-protobuf/python-protobuf.mk b/package/python-protobuf/python-protobuf.mk
index 8903b4629c..e6e19f3cf8 100644
--- a/package/python-protobuf/python-protobuf.mk
+++ b/package/python-protobuf/python-protobuf.mk
@@ -6,7 +6,7 @@
 
 PYTHON_PROTOBUF_VERSION = $(PROTOBUF_VERSION)
 PYTHON_PROTOBUF_SOURCE = protobuf-7.$(PYTHON_PROTOBUF_VERSION).tar.gz
-PYTHON_PROTOBUF_SITE = https://files.pythonhosted.org/packages/d9/89/5b8517baa72f84a67b8a307ba953c91057af618bf40bf676f3c03551f8f0
+PYTHON_PROTOBUF_SITE = https://files.pythonhosted.org/packages/27/0a/5c3fb7b817c1ff3be1813a36ffc22cfdd92777109d6e630b7eead6a26eb8
 
 PYTHON_PROTOBUF_LICENSE = BSD-3-Clause
 PYTHON_PROTOBUF_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
