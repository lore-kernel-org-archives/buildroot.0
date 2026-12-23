Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C48A606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JIIxJgsV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bJWki0Fw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EFC8440AE5;
	Wed, 23 Dec 2026 21:51:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A7d730IudhQ3; Wed, 23 Dec 2026 21:51:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 18F2140B7C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062718;
	b=Do77QDOtvZrKmzTlkTENZ14Fdnb8sqWgADNZ67GYTA7TD+vvsligpIN59btrwqTtpr91
	 LU+mWjNAToQmVU71JphUscKh/4VgOhZ+6ymOenxGB+96dxiUkG/vHVgoZVmmbR/Qi60Im
	 WGbcOODr02scf0OwRckbK20/kUBK5k8aVqGOktPUGhkpZqQJcgSK2KyvdZETahFArbr82
	 wRY1lEZm2HpUG95YMGVJuaG8mg2pFDHpv5VxuUXrlHMBZBvOlY8XqxOwWEOcekNfzMWIj
	 RTPXjt3tbNXYZ1SFyp1HBCRbtHnvtecUTaCcNA3YrYdmjsl+qs1BYZSrBIzOjfu3sqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062718;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8vfl5b7oAU7LQ0+YHeXgVRlISdlOe63Y/zylHhs/Mvg=;
	b=tOokjWZsX65jPK38h+FEkwR+r0wbBI7p4DnjL9YV2kmu98SP7hjdmMp9g1W7T2i714AM
	 j6w40izywzXkyE3MU0YtjHXSKbQBUUfiPW6enn1ovFpEgldqlTsuEvyrYZpFCjveG8Fxv
	 O587e496vnr/RhekwEcFnaLYUwjHKN60mHnXSCjrO9qQkkjuKsgh3jcUDnNflXEu0u8AD
	 o1m8IEsXGwKa/MJqQNoSvg8mM5mavBLZMJUuZv294iGkeNFReF7wH1zUlV9PNjAmnetYs
	 q4tf9NiSrZsI7iFpw93z6ZWk0HcvhQOC3hWlQr+d8Ndy49GICbGJzsw9ayhIy3wHIyg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062718;
	bh=8vfl5b7oAU7LQ0+YHeXgVRlISdlOe63Y/zylHhs/Mvg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JIIxJgsVpKrb7JFwoPzIYhjjJz05HzMwIyJgXkJ1AlM0odgWFLzBuggsWlD9+C6cE
	 G15p0Ewlk4uSd3TJyMDs5tnvkGesE5lho4rdcR48rm90lPAhNywzDNezpx66EZDxuz
	 U/wL54JA12q4r3MLM250jIh9ctbWeSUHr0ucGJsERYNCLv6gd7msY5SlWKPvjvxWr2
	 zxFZEX7iThGeJSCKElUhELfmFEgFkoEz2kKfSDsNcnxnX4p9ikoEwB1d2lWwWfFnCR
	 ZoLbIeUcA5qZomOB6wahZ+ocFrj5QZyhFCfGMJovnguSodaaXdzARzcgRxNkiochWy
	 uHJpUUn66rtrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 18F2140B7C;
	Wed, 23 Dec 2026 21:51:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C9C61A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 53008808C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CyvK6EGfwU9r for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 42C61808C1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bJWki0Fw
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 42C61808C1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:52 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFTxpew9kTaPgUFTxQkcz; Wed, 23 Dec 2026 22:51:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062711; bh=K7snLmI152J6/b9fimuy8L9ZgyJHHs3ami2lbT+4pJo=;
 h=From:To:Subject:Date:MIME-Version;
 b=bJWki0FwxD42076rpvgzjnPKaWRCBKOPlTGCmTliXnA447bxqDEOItn8wSnpC6uhI
 umGyzQwmtVq3sX2IiwCpktZWTRjG3wHy3mgqqgjD+pow2i2azB1wM3wK/y8fIfAqde
 MZI7uuhacC3G6fKG5mW6K5WeFM2qAMVXr8zYu69c+93DHUZ+IEfQQQl7/Mu6jb5o49
 q30CYKoxDVCIxgNL7+R80rCC6cB6vbBZMRdGwJBXV8uETvQG+89JpCwpMXM7y33Dcc
 R7Ko3NSwxX5q/q4jeTYt4uGJbp5VuQ7j3CBIFl6CvnlEiXbt3/hdH0ebT8HWYxAd3H
 ybn4V4JObkq7w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 22:51:45 +0100
Message-ID: <9630d34a20214b8681967eea28013246ff733888.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBKYpi5x5AcVNx4TzZTiLpHp6+578ESOsTIxuTlx6haulgTgNAwNl7kCmQEAtw6jJVRJUJV4X8oKpFx2Ux5jw0iYpoGjjab6rllgDs54j1KBp0t4SJ1E
 su2122sIV1ToR+Fndfrka02DUfHduoaQAFDwO7wuaJgl6I8/frrdPzR+RGoi5f7vTwdiZ+Kr4xMZ9uZKCkXdDmuO/AcSPLE2uJwdfBD0u7n8Vad6rNyHJkOW
Subject: [Buildroot] [PATCH 07/10] package/libmemcached: fix build with
 libbacktrace
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On systems without execinfo.h, CMake's FindBacktrace can pick up
libbacktrace when it has already been installed. This library does
not provide the backtrace() and backtrace_symbols() functions used
by libmemcached.

Depend on libexecinfo when selected. Disable the lookup otherwise
unless the toolchain uses glibc, which provides the functions.

Fixes:
https://autobuild.buildroot.org/results/5712bca9275db3e991de389e5355ff7ce0e15a7f

Fixes: 7205df8a4f3c ("package/libmemcached: bump to version 1.1.4")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libmemcached/libmemcached.mk | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/package/libmemcached/libmemcached.mk b/package/libmemcached/libmemcached.mk
index b72f127a1d..1ce7d0c939 100644
--- a/package/libmemcached/libmemcached.mk
+++ b/package/libmemcached/libmemcached.mk
@@ -21,6 +21,14 @@ LIBMEMCACHED_CONF_OPTS += \
 	-DCMAKE_C_FLAGS="$(TARGET_CFLAGS) -std=c99" \
 	-DCMAKE_SKIP_RPATH=ON
 
+# FindBacktrace also accepts libbacktrace, which does not provide
+# the execinfo.h API used by libmemcached.
+ifeq ($(BR2_PACKAGE_LIBEXECINFO),y)
+LIBMEMCACHED_DEPENDENCIES += libexecinfo
+else ifneq ($(BR2_TOOLCHAIN_USES_GLIBC),y)
+LIBMEMCACHED_CONF_OPTS += -DCMAKE_DISABLE_FIND_PACKAGE_Backtrace=ON
+endif
+
 ifeq ($(BR2_PACKAGE_LIBEVENT),y)
 LIBMEMCACHED_DEPENDENCIES += libevent
 LIBMEMCACHED_CONF_OPTS += -DENABLE_MEMASLAP=ON
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
