Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A79606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L2KkxgkL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Wpcnx08h
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADBDF60622;
	Sun, 20 Dec 2026 21:29:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u-5AUj_SZZvO; Sun, 20 Dec 2026 21:29:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BD55860615
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802166;
	b=j0Q+LjlY3qgtseAYWf6wEa3QgBII+4/oyM0xlohcaBH7LT7xCIeJUH5Qix+oTEaDL4p8
	 rf6aczbe58kuci+m02JfqrSa8W1LVggyyJlveLWMNKPhZ3ZQeOY3cBmCMbg3H7OFfowH0
	 889/o3tjpQYOFybXa+zlrdC4hPtoCspR6VG/3mrTKfo4qru6TGI4LqEvDBtZtIllwI7Lx
	 FE81jc3mmgtK231pS4Yc2mj0lGTKsX294e4HXLKisawHat2NUVZcKDcyqCuSwL8OEktGM
	 9qr/ySXNhw61n7g5vieObwMOtwBgHNbWSauzg+HvYm4Z6SW/wnqlLb5iiYXogpaQHPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802166;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0toORAhqoO8bgGu35OazesKawm1gj1bRSggwPGNov2s=;
	b=tL09rAFIuXVKrDvOH3pLsTK+7fmyku39NN3NNzTOWmAqN81I8MAvLrLMK63O7G4vKaqO
	 RI0yLj+laKWbIkBkWDJHB6LV1Ev7lPhiU8JJKQgOMGcUKB5BWYonsYmFhLHDkK3nmhV0a
	 M5OIGmf+A4tDd1LZsEC+yEwoaUGHsNhYVqpxlkvGwg/BkqcmCpmAPddW+WgE9j3NuPWaW
	 Xvgc0Iyvcvg2TX5BrW+jAtdvw7XwROdXK5ELs0GaxUrtWNRkI+82qBsk0VohSwCQYAZUe
	 PNPnrJoqrMJfSu87KLTpaBwIZltDZmRwxSn4j5WuOwehD54clAae3TVx3RV4QhrXqKw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Wpcnx08h;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802166;
	bh=0toORAhqoO8bgGu35OazesKawm1gj1bRSggwPGNov2s=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=L2KkxgkLM8Mh0zHd0llYlLJdApogSVxDNpVfy7D1g/z7AG58olkp/Ofyx+6k8qebP
	 HG2CfVDxVUsLOCRGuSC1aPIaGNBpT0l2GopvRpUVgRFBq/DOyVEheZX6l/68bKQeza
	 9mcukfcTzWV3X6wHbuM/0O3phoyHwcjFdXF565AnkcoGOb9JIEF7PE0htsv11cpFxJ
	 QEtfCyDdV1FGEYe5nyY/o/FDujsbv1f/onbv43xJW9/hHtTrtQM4fUGclVNRpgHMXj
	 OIMplJZoCgiBfnmHHVxNjJrnx+hSUp8pJOt06Y6+GItBVUc2vlZo2qgpmI+/Mze/f1
	 84d5JSf+PjNsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD55860615;
	Sun, 20 Dec 2026 21:29:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F1F72A8
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 80FBF60615
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id poze_iWcdPA2 for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:29:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6E5BF6060D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=Wpcnx08h
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6E5BF6060D
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802136;
 bh=Mtb+zlxkK+DPQEVZjbeBi+52I2ddMrdStmFeZcaZWmg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=Wpcnx08hdxrpMdETKHLpGrVjbnKP/93LXA2WSAwcJ84ilEUVvMsKTyyIyiKWerarO
 3Reogn13Y+DjCwTysp7J5fTy+xdy81MKTbvnCqxpl8dGY/j9brZytfykgm8dQxyHbv
 09ADN6CmnG3jx9IvbU8+6gqC2u8a7d5rqOqMgG1S1vy4bc1Z9Y1mX4D4jhTMFXH7d+
 nIidT6PidTjRoQM02yWrRqN0zByOP7J8CxfLwS/bhC+skqy39xNjmKRctPkZP05SKb
 7XyMVVO/KlB2RKZW9UGnBFeA9mi92MXNHbxGGQxYFiYMWVDapgDnXESkkkdPlhgyE1
 YtDcRoLKxeHiw==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 /lRu1jOHqa4zXPTDi1MCKYfSi3reihblCSulv8pVQyUlPQ5uYkXwIA5hKaIPaDIu3sdbcblI6Ut
 FxJh02YBnPayqJGmoeAj9KrVVfDMqvuyeg+pntlAcUJcCbSkRxx+ACI+i9y50J3SiJ4ngfzZd4L
 gcgSt9IE/7J9WfnDGHNUnBdbQTA+R1154yyFWqdp1KjIKmiE6/phJhqCHC81zUroid+7MX+OrmX
 Qgd78cI+kGH+gwxViFWXBgwIy79vNWZyST9N2Ple0n3iQd96KDw0WQg7IrSTZaLgdiP71mbY6My
 O1gAoYsKID4wSFz78h5xkPBdjSdX3CaQw8S53esPqnORpHsciTxHpbFS3mRs4I+r9UXFh8oXoF5
 1lTv02HAbeZu4faZ8XYJSPCgtRtduhZBFqUVHz2Ad2Kkd/QP14pkN7tWIvcaoIx1qzZ3URAPSZu
 A1ImjNgsmboXLf6FYORnIg9zj3ZVMxBrxCh6N+8jLqv6EqYhBYR6xiuFVImSPv1PkxIZrK7zYzX
 lA30Ew9qFrJBddG/UCPv5DCi7uKWZXER3VI/+M0L2PM8BdSrV/kQY8ZjgMvUjo6JNpoTBRpBWhw
 sUB0jqY0uurdmhL+gk3pQzUpsArjNkYTrppq/UunZUbSpssMXt3MHSF5Fy4Pl0oo/ctiR9IhLMM
 wfhxiLUf0kJB1cyRVRnbnxSV826DFhG2KhL/3IecdkYTOnYN7jMxpva35PoBl3PQ=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id C2FC9A4C2EC4;
 Sun, 20 Dec 2026 22:28:56 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSe-000000006Fb-36Xk;
 Sun, 20 Dec 2026 22:28:56 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:46 +0100
Message-ID: <20261220212856.356252-3-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: ----
Subject: [Buildroot] [PATCH 03/12] package/php-gnupg: fix build with php 8.6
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

https://github.com/php-gnupg/php-gnupg/tree/gnupg-1.5.4 contains
submodule phpc/ which is broken with php 8.6.
To fix the problem we add an upstream PR from the phpc project.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 .../0001-PHP-8.6-compatibility.patch          | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/php-gnupg/0001-PHP-8.6-compatibility.patch

diff --git a/package/php-gnupg/0001-PHP-8.6-compatibility.patch b/package/php-gnupg/0001-PHP-8.6-compatibility.patch
new file mode 100644
index 0000000000..2008f520ca
--- /dev/null
+++ b/package/php-gnupg/0001-PHP-8.6-compatibility.patch
@@ -0,0 +1,37 @@
+From 6a1ab74c063812b76e23f4dd2e06030313b73d59 Mon Sep 17 00:00:00 2001
+From: alvin0319 <alvin7810@naver.com>
+Date: Wed, 7 Oct 2026 20:27:24 +0900
+Subject: [PATCH] PHP 8.6 compatibility
+
+Upstream: https://github.com/bukka/phpc/pull/6
+
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ phpc/phpc.h | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/phpc/phpc.h b/phpc/phpc.h
+index 978902a..5d0bef1 100644
+--- a/phpc/phpc.h
++++ b/phpc/phpc.h
+@@ -992,7 +992,7 @@ typedef zend_resource * phpc_res_value_t;
+ 	PHPC_OBJ_STRUCT_MEMBER_LAST };
+ 
+ #define PHPC_OBJ_FROM_ZOBJ(_name, _object) \
+-	(PHPC_OBJ_STRUCT_NAME(_name) *)((char*)(_object) - XtOffsetOf(PHPC_OBJ_STRUCT_NAME(_name), std))
++	(PHPC_OBJ_STRUCT_NAME(_name) *)((char*)(_object) - offsetof(PHPC_OBJ_STRUCT_NAME(_name), std))
+ #define PHPC_OBJ_FROM_ZVAL(_name, _zv) \
+ 	PHPC_OBJ_FROM_ZOBJ(_name, Z_OBJ_P(_zv))
+ #if PHP_MAJOR_VERSION < 8
+@@ -1054,7 +1054,7 @@ typedef zend_resource * phpc_res_value_t;
+ 
+ /* handler setters */
+ #define PHPC_OBJ_SET_SPECIFIC_HANDLER_OFFSET(_handlers, _name) \
+-	(_handlers).offset = XtOffsetOf(PHPC_OBJ_STRUCT_NAME(_name), std)
++	(_handlers).offset = offsetof(PHPC_OBJ_STRUCT_NAME(_name), std)
+ #define PHPC_OBJ_SET_SPECIFIC_HANDLER_FREE(_handlers, _name) \
+ 	(_handlers).free_obj = PHPC_OBJ_GET_HANDLER_FCE(_name, free)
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
