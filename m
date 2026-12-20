Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C4A606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JqfAtdb9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=hnHaQTil
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C566C40623;
	Sun, 20 Dec 2026 21:30:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q8wBwalt2Lje; Sun, 20 Dec 2026 21:30:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E875040626
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802230;
	b=s07MuSbQokrMWjyVQeOehC2qlMJNKjJJVzlVsvQmr428eAE8FjW6T8J1fTo8yekbVbTO
	 r+z3AhcQVQzU7YdG9LOhUgh5A8dHL/1+DVZ6az37smkBNxnoJ8KqcIqKsUYPpC16/D2uH
	 230Vib8edoFOlTYMHqqEi3/J6WWZmZ+CjnBPiGq0s/GiQD4xliYbOv9fSPCOBGiw4BJ2G
	 TrGpHNi6dcX+lxeDQJn0Wkk3UIXr/GSTk+ANGZW+JRl8psntDV+bvYkgu6u1rV/geekF4
	 UZuUmfrjHBNMsF1pOOG/Zg3KpxsWAVGJQD/CyYTZPlLfalb5Cl1HAqqQzrRVVyyyNiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802230;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=HhZFdZ9EW1KsHrWaRKefoYyvfQG9ysihbotpl+ma8+I=;
	b=HNkRtnYto30LIQGszIO+QASxMMsmeAvlN7jzIBcdLJfZsR7CwePqzOC+e5Jl2KBkhGVH
	 NQFL7sf/Gxh1X4CoKIHKr2UKCbwr+0P9zfGRxhoHKLe9NPVaGjCh1F6ehk9SlSXqlJFP9
	 YrGu/T/SNL8udN+Gb8wQICMR0mFlwCKVhaFWc4wCBDNVWWEhRAVbaC68U3VcP4rMznQ3Y
	 5p175XHgzI9Z3Fs2zODnWOzLoXZvMuiFMrTKMz12FRWkymzZuTp3A8iK8/mdYZQOP7gOt
	 29bIU/ywS08RbyMiny55s1jdgA0tpMZshczA07akGCDPnyzXFUIUHNMVDJHZ8vd+gEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=hnHaQTil;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802230;
	bh=HhZFdZ9EW1KsHrWaRKefoYyvfQG9ysihbotpl+ma8+I=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=JqfAtdb9zl7WEH2qrsk98ZpxCoiUVkCxjgpp44m8Dr+anjcA2H0pflbd+mr+vFwyv
	 ikWcZR1/hZccpQXsZNStb5lbtHS4XqtUsbDr5dcD0vfkGGhg/KAe3xWBq6c6vjH0iE
	 Brd3+0d3TL1oX3svG9gd0fo8w8GAouUUfilMVITQgCd1WFj1HOPcHBxQUCaWxz/alP
	 HJDnrCwmt3NmLI0JyJ7iWDtSkZySEkbvGdVEoHlwBnnvfJCLh+xB6c2HedtwWUQclB
	 nCXzeFOYUhvJZ4c/Hm2Mp26b/a0D4yg75dgkBhJyNlLRFrlvPETensZR1MYDVnacIx
	 Aj1c97uT+yn8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E875040626;
	Sun, 20 Dec 2026 21:30:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A98E59DF
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8FF7740626
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pVfCPpneLRm1 for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:30:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B31EE40623
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=hnHaQTil
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B31EE40623
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802142;
 bh=dbonBRcA4seJp/htTkd9QDwP29iGXpa+bxJIoS6PfRQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=hnHaQTilVQ98y3vsNd4tltAKvmyX2hCjecrZfEpCPEDcw4xDFwdS/4V1ys7bUYkCy
 GL0q47XgtacmpkmB+qmQh4Rxne2qTnYhrHvDM1PxgBelroUI4xY0ZlJWQRlZNYTcku
 zJTQqJdk86zWik2HtCH5k/Z6h7+d8+VrbEeSF8nwbnD0pDbtuPOB/TJobFpBa+Mys/
 /kv0MgDuHIFj38aKD3Ch/PH3BwwxU8FtH4uE6RI/qUlIbNK8bK2Y8YXi9ysAka4UJ7
 MP/7tL6GEX0HoevdN1Y9MOqmdrvLUcFQIutKYZO7lr8LULjR/J14fT08bKiXdXJKcy
 4abOVsTeiZe8A==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 73tYKt5c4ozfp6nH66VJfW6z+P7KKNNZ3eZIS3JEMgD6rlNvPrKYA8KE+SUnVroUX39nXtxGa2W
 sIKdfryz651alyFlf8xb4FB1JU/RDW2t1ExENFw2yEDyDLP+jIF2R7l9jOI5qbv9Q3Hsl+o+c7Q
 nZ+QfLhWqZGh/rvxHbd9o3i0cj0p0xeCH3ibSiIXy9n+U7W+jxCIYdaBuuiya+xxhWsncxmX14e
 C2lQc8qQlkMjDAVCrsvzhyHFA67ceufRp4wIjylcbPrqR0IQTAMpaLnMZK7uKl5DLAG/XuZR51m
 fcpMPceDZPSxuJWYSUy9qumToLc7xP1C+zMoIsFWkHhnsDqJkfrz+7EaT+m6E7M21mSTpa8dude
 31X4DTTLw9YJkONmM1uGFJP9uo10t1U8g7v/R4rWuGakOAjM/42mQkiGbcA1au1irCF1QDa1EzN
 AFnccnf0fTyjLZWHjPzQ9iO7WTeKWs7nuCwrA5I5A+ZYOtanalkS+VOdiXUGLuI5Hc8DUxbEo+X
 Nj4SW2bVl4mBCwfsaI0TKTIXC0Yu3R6j4JrY9EsSK6CxQEUKAbKi0IV/byscvxAOa8XKuRw7HgE
 1Vw7bT8goDDyGCCs406N+kkHyyGtnxItsrbBD87+muGR87DCFnkD/VaiGixJV+QAb2q8Z5Xltf2
 BVPWpDvy7t/p9dCLdQ0yeSNqAdAr+zPX4xlW2YVhWuLt4gnc/3NgyUbxYbF8kxMA=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 3E406A4C2EE3;
 Sun, 20 Dec 2026 22:29:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSg-000000006Fb-2Stv;
 Sun, 20 Dec 2026 22:28:58 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:51 +0100
Message-ID: <20261220212856.356252-8-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: ----
Subject: [Buildroot] [PATCH 08/12] package/php-pecl-dbus: fix build with php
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
 ...moved-in-8.6-use-standard-C-offsetof.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/php-pecl-dbus/0001-XtOffsetOf-is-removed-in-8.6-use-standard-C-offsetof.patch

diff --git a/package/php-pecl-dbus/0001-XtOffsetOf-is-removed-in-8.6-use-standard-C-offsetof.patch b/package/php-pecl-dbus/0001-XtOffsetOf-is-removed-in-8.6-use-standard-C-offsetof.patch
new file mode 100644
index 0000000000..eb9a4a4eac
--- /dev/null
+++ b/package/php-pecl-dbus/0001-XtOffsetOf-is-removed-in-8.6-use-standard-C-offsetof.patch
@@ -0,0 +1,37 @@
+From c5aa2292162d439b4aa5789dfcfc2f2ae2083df3 Mon Sep 17 00:00:00 2001
+From: Bernd Kuhls <bernd@kuhls.net>
+Date: Sat, 5 Dec 2026 23:58:01 +0100
+Subject: [PATCH] XtOffsetOf is removed in 8.6, use standard C offsetof
+
+Upstream: https://github.com/derickr/pecl-dbus/pull/19
+
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ php_dbus.h | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/php_dbus.h b/php_dbus.h
+index 83a038d..a7b136c 100644
+--- a/php_dbus.h
++++ b/php_dbus.h
+@@ -70,7 +70,7 @@
+ 
+ # define DBUS_ZEND_OBJECT_SET_HANDLERS(_objPtr, _objType) \
+     do { \
+-        dbus_object_handlers_##_objType.offset = XtOffsetOf(php_##_objType##_obj, std); \
++        dbus_object_handlers_##_objType.offset = offsetof(php_##_objType##_obj, std); \
+         dbus_object_handlers_##_objType.free_obj = \
+             (zend_object_free_obj_t) dbus_object_free_storage_##_objType; \
+         _objPtr->std.handlers = &dbus_object_handlers_##_objType; \
+@@ -93,7 +93,7 @@
+         } \
+     } while(0)
+ 
+-#define DBUS_GET_OBJECT(class_entry, o) (class_entry *)((char *)o - XtOffsetOf(class_entry, std))
++#define DBUS_GET_OBJECT(class_entry, o) (class_entry *)((char *)o - offsetof(class_entry, std))
+ #define DBUS_ZVAL_GET_OBJECT(class_entry, z) DBUS_GET_OBJECT(class_entry, Z_OBJ_P(z))
+ 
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
