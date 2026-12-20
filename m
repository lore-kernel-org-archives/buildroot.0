Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1289D606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JIbyLXty;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Po3zQlFM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E41D46061D;
	Sun, 20 Dec 2026 21:29:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BFyMLHVGYOY9; Sun, 20 Dec 2026 21:29:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5F1506061F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802191;
	b=LVCdkmbvabQfn9zFQMeffvVgUGmfB5eacDAbgPqEiZxqhhXgumE2F3AK9Ge8tbddqcV5
	 sm+YnmSs/tRBe6vSMCn2dV0XbWYw3zUkQjvgRasfudjn4y7VSJERM5c6CoJo0q79uQvwC
	 bI9UdjKoCBNJ88tKjxsaYqqSNaIjbsXJoYtbOxJnRDsmp9oIxDLO8fb2ADOT80adhoqEf
	 3t1145E0ZgcZWtjHmHiWucJkbyZlHY91IwnBo1jU7BUBp9Mzr1/28fzDA40r0+XuyXLWL
	 rQymZ3un9OhNCcAXxMwfXpTjb8re6re/J6ZB/VvgBZ+lpMKfVOXirwI8e9Jy2wbUjDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802191;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=6YGIkuHsHmwVPw0BMTOb/a/Wurr0DUFAZ7shnre63mg=;
	b=iZZxkQyHFKtnwNxWgYott5MDYA5p5FNWnZgjLA9o+NfBBiXfDcw+MGEczUPTlWHGsQIm
	 yXYdHs5Ja50vkbh5g+7mbjRxpy5kpggJx1Sc2laAFCBzBU4AtRUFsyd6+12ptB8gQtn2Q
	 G3nJgdYSI6sxlYaE8qXeh2p5nOvNPRCLPGIccPmbOgnOl/33A2kH7XlmZ2ai1ljdN+ns7
	 BlkZhHQJkjjCrlnMHux64+29meCPewGEda/fLzli94MhfEhlFE0jQQApyKbdx9RCigxNh
	 K276l/GrgAcr8kzJleC3FQLKM9ZnXiA6BKMXOCJGVcu5cYEQZI9VH61q0Ug8TtNFMzg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Po3zQlFM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802191;
	bh=6YGIkuHsHmwVPw0BMTOb/a/Wurr0DUFAZ7shnre63mg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=JIbyLXtyNIUxj8xciBdOsw2v/mvxZsByEop+mMiCjEv5I66tvkDZVnEElUv+dQfKq
	 KVJJbaThPLxYsHsBgC6VaD9KTojh3oFEa0aKf5wQqH8IslleEVFbanyZG48WdVhGKm
	 Z4ngAwC6XvoL/zrARnWeGYaxtf6EcdEyqTDbgF4LfdwkHbVvQd6z6gxnYd7l2+Dshu
	 fZkYOUMlg4GQiajBi8nrJp8RVfGfjd3ZB10yIja4ex8INd4YYGanoYfo0l1k2KbLXc
	 8ExtqSZYKhIdk8MpPG/6iBrq8+za7v0GoDTa52SGQErtUw0BfZBQ/a7Q+wwqFQGqjg
	 35Fbsi1FD+Qlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F1506061F;
	Sun, 20 Dec 2026 21:29:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CE6952A8
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B47D560615
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HojxlL29h0Sz for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:29:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 70BA96061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=Po3zQlFM
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 70BA96061C
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802138;
 bh=xTEC2Uw5w+xuLkqVmWd94qkJIaGrgngc7JW23QMlN1s=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=Po3zQlFMGgA4rlHxTdZXg4Wd6c8g7UsCwyNZ2golB9nMu85vEyMZzgyqXHTVRGyRx
 oemvd0H1KcSAxKSagBBZ/4rraVYQ5BKbR5DpaZ6+ZVUf5fWSdzJvXTCcG8fZTuwnQq
 ew0038HZY+t/EuMcnKG7tdMrCnKlpxcnMau1/r7UHAg7VL8dUGD8INjuMNqifRXu1y
 PpMJynJntXORfHj99CXI/wEA5Py1tTjlfJES9y4hvQDeqeHTDO4Fbp8/PJyEdo/Ve+
 iDejfFSfCZCVuqObQrSZ4QXybDk+UhDSBXz3WU2HJ4DeGzfTBCLVk8NvfAeL3ZPWQ0
 kuD7nMQc30Z3Q==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 SFZRzsLKJC6XRLLfbAgk+bWEwulo21FBB31sv24J3+regBCxwpjEN0hBHRjtwv80yVXxqNtp/dc
 aUzv6/pEi7nD/n65XT0BNglb2y+mAd4tyhdBDsRJMiLyfy/TiJyhJGhbSEWbPzbwBGF9wjVUsgq
 eOlgY3oI3ftYrj/90K29NeAjvsDNAGDSlp9A6GpR1Q2pkrJKgktmw9ipHeWQGFe038+bcNsaOqm
 jhmiv0QhvwG0jctI56hSz3j89/CUND/FeUuV//q0UqNGuXrbER82i2FYMo8w88TvYzsKhTtrdBs
 vYIAtPKhkfEjWYUe0kjWQK3if9d6i+MiPS6sgQY4P6zLQpBCB1bCVo8aktStF7qNsGN+g++xCYP
 /0trRpKxd9NC5cdMkAXx3BDllPRdQO0JnOK9vo73x/f9REqYuaMJdfT4qSIpB76kDAO23FCcxDD
 5aLFQCgFPWk00+eG1G/0gjwjno0AYq4g3omR2bWa2CfU3PJayHgSDoNSfs4IaujWxxQH2zCHhJZ
 JpAmn1HHVESVPyZJ5+OD5f+paBKPEx0QU2zf5x1NB39mlDC/2+mz9mZW/9q8W6Ffm8yv8wr1M1i
 kQJsSU1YIYorJnrLPYtOY6HQNhy9RcXXO7cR5i691rbvIqkFW9DQt+RtSBeQItBx+0JwIKknBvL
 XZvsv6mWH73i0ycIhxy6iHedgfiHHevnlW3j7AROn7K7v/McmJB5x4TBOLYCUhG0=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 56AA8A4C2ECA;
 Sun, 20 Dec 2026 22:28:58 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSg-000000006Fb-15nv;
 Sun, 20 Dec 2026 22:28:58 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:48 +0100
Message-ID: <20261220212856.356252-5-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: ----
Subject: [Buildroot] [PATCH 05/12] package/php-imagick: fix build with php
 8.6
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 =?UTF-8?q?Herv=C3=A9=20Codina?= <herve.codina@bootlin.com>,
 Nicolas Carrier <carrier.nicolas0@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 ...moved-in-8.6-use-standard-C-offsetof.patch | 99 +++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 package/php-imagick/0001-XtOffsetOf-is-removed-in-8.6-use-standard-C-offsetof.patch

diff --git a/package/php-imagick/0001-XtOffsetOf-is-removed-in-8.6-use-standard-C-offsetof.patch b/package/php-imagick/0001-XtOffsetOf-is-removed-in-8.6-use-standard-C-offsetof.patch
new file mode 100644
index 0000000000..6a4551a6f0
--- /dev/null
+++ b/package/php-imagick/0001-XtOffsetOf-is-removed-in-8.6-use-standard-C-offsetof.patch
@@ -0,0 +1,99 @@
+From b580a705e2c879924bfaee2e1ed3a93c9cb3fcfb Mon Sep 17 00:00:00 2001
+From: Calvin Buckley <calvin@cmpct.info>
+Date: Mon, 20 Jul 2026 14:29:03 -0300
+Subject: [PATCH] XtOffsetOf is removed in 8.6, use standard C offsetof (#795)
+
+Upstream: https://github.com/Imagick/imagick/commit/b580a705e2c879924bfaee2e1ed3a93c9cb3fcfb
+
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ imagick.c          | 10 +++++-----
+ php_imagick_defs.h | 10 +++++-----
+ 2 files changed, 10 insertions(+), 10 deletions(-)
+
+diff --git a/imagick.c b/imagick.c
+index 68e63e1..ed5ad95 100644
+--- a/imagick.c
++++ b/imagick.c
+@@ -1057,7 +1057,7 @@ PHP_MINIT_FUNCTION(imagick)
+ 	imagick_object_handlers.read_property = php_imagick_read_property;
+ 	imagick_object_handlers.count_elements = php_imagick_count_elements;
+ #if PHP_VERSION_ID >= 70000
+-	imagick_object_handlers.offset = XtOffsetOf(php_imagick_object, zo);
++	imagick_object_handlers.offset = offsetof(php_imagick_object, zo);
+ 	imagick_object_handlers.free_obj = php_imagick_object_free_storage;
+ #endif
+ 
+@@ -1077,7 +1077,7 @@ PHP_MINIT_FUNCTION(imagick)
+ #endif
+ 	imagickdraw_object_handlers.clone_obj = php_imagick_clone_imagickdraw_object;
+ #if PHP_VERSION_ID >= 70000
+-	imagickdraw_object_handlers.offset = XtOffsetOf(php_imagickdraw_object, zo);
++	imagickdraw_object_handlers.offset = offsetof(php_imagickdraw_object, zo);
+ 	imagickdraw_object_handlers.free_obj = php_imagickdraw_object_free_storage;
+ #endif
+ 	php_imagickdraw_sc_entry = zend_register_internal_class(&ce TSRMLS_CC);
+@@ -1095,7 +1095,7 @@ PHP_MINIT_FUNCTION(imagick)
+ #endif
+ 	imagickpixeliterator_object_handlers.clone_obj = NULL;
+ #if PHP_VERSION_ID >= 70000
+-	imagickpixeliterator_object_handlers.offset = XtOffsetOf(php_imagickpixeliterator_object, zo);
++	imagickpixeliterator_object_handlers.offset = offsetof(php_imagickpixeliterator_object, zo);
+ 	imagickpixeliterator_object_handlers.free_obj = php_imagickpixeliterator_object_free_storage;
+ #endif
+ 	php_imagickpixeliterator_sc_entry = zend_register_internal_class(&ce TSRMLS_CC);
+@@ -1114,7 +1114,7 @@ PHP_MINIT_FUNCTION(imagick)
+ #endif
+ 	imagickpixel_object_handlers.clone_obj = php_imagick_clone_imagickpixel_object;
+ #if PHP_VERSION_ID >= 70000
+-	imagickpixel_object_handlers.offset = XtOffsetOf(php_imagickpixel_object, zo);
++	imagickpixel_object_handlers.offset = offsetof(php_imagickpixel_object, zo);
+ 	imagickpixel_object_handlers.free_obj = php_imagickpixel_object_free_storage;
+ #endif
+ 
+@@ -1136,7 +1136,7 @@ PHP_MINIT_FUNCTION(imagick)
+ 	imagickkernel_object_handlers.get_debug_info = php_imagickkernel_get_debug_info;
+ 	imagickkernel_object_handlers.clone_obj = php_imagick_clone_imagickkernel_object;
+ 	#if PHP_VERSION_ID >= 70000
+-	imagickkernel_object_handlers.offset = XtOffsetOf(php_imagickkernel_object, zo);
++	imagickkernel_object_handlers.offset = offsetof(php_imagickkernel_object, zo);
+ 	imagickkernel_object_handlers.free_obj = php_imagickkernel_object_free_storage;
+     #endif
+ 
+diff --git a/php_imagick_defs.h b/php_imagick_defs.h
+index 2c5f990..9ff8362 100644
+--- a/php_imagick_defs.h
++++ b/php_imagick_defs.h
+@@ -273,24 +273,24 @@ typedef struct _php_imagickkernel_object  {
+ #if PHP_VERSION_ID >= 70000
+ 
+ static inline php_imagick_object *php_imagick_fetch_object(zend_object *obj) {
+-	return (php_imagick_object *)((char*)(obj) - XtOffsetOf(php_imagick_object, zo));
++	return (php_imagick_object *)((char*)(obj) - offsetof(php_imagick_object, zo));
+ }
+ 
+ static inline php_imagickdraw_object *php_imagickdraw_fetch_object(zend_object *obj) {
+-	return (php_imagickdraw_object *)((char*)(obj) - XtOffsetOf(php_imagickdraw_object, zo));
++	return (php_imagickdraw_object *)((char*)(obj) - offsetof(php_imagickdraw_object, zo));
+ }
+ 
+ static inline php_imagickpixel_object *php_imagickpixel_fetch_object(zend_object *obj) {
+-	return (php_imagickpixel_object *)((char*)(obj) - XtOffsetOf(php_imagickpixel_object, zo));
++	return (php_imagickpixel_object *)((char*)(obj) - offsetof(php_imagickpixel_object, zo));
+ }
+ 
+ static inline php_imagickpixeliterator_object *php_imagickpixeliterator_fetch_object(zend_object *obj) {
+-	return (php_imagickpixeliterator_object *)((char*)(obj) - XtOffsetOf(php_imagickpixeliterator_object, zo));
++	return (php_imagickpixeliterator_object *)((char*)(obj) - offsetof(php_imagickpixeliterator_object, zo));
+ }
+ 
+ #ifdef IMAGICK_WITH_KERNEL
+ static inline php_imagickkernel_object *php_imagickkernel_fetch_object(zend_object *obj) {
+-	return (php_imagickkernel_object *)((char*)(obj) - XtOffsetOf(php_imagickkernel_object, zo));
++	return (php_imagickkernel_object *)((char*)(obj) - offsetof(php_imagickkernel_object, zo));
+ }
+ #endif
+ 
+-- 
+2.53.0
+
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
