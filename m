Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32954606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V/hvxSZQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mSmzuIpd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F0A260A3C;
	Thu, 24 Dec 2026 18:01:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mtkQiWWfrDAX; Thu, 24 Dec 2026 18:01:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 08268606CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135306;
	b=aZL7S6K++gdkK01UwnbJP9XwibMEloEan0uunCGJ106IBnpysQmsOrxOpXTeCagbxv0w
	 9SDdCjUAQLQsIw18atX7NII9I87iUBkm/K6QQUbMTLeFJcgv0ZDX8oOZkMxzX+fv/KRbg
	 KwVCl1ZgOjZwpxPhb3eScznleiAzfv1RSDFCn4H6ggn0dv08EX+0MBMfKr7OPXbXRSBoF
	 o/uhnkofkap/TI4Zn4na+ZDpQUezZ+j6/CnOwlTaIA0SX+MLUElxCoiwMWcs9BqkdEAEC
	 FoGxu+S5daRLt7h0/2K1yqqgLs+SJHHOLRpz6gEuMSho4jEqWG7TQ8+KAZYZ0Pe0y/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=gFX30IwkmDaZWwT0b2BlmaotE1hWWcLGangyrClh+SQ=;
	b=ExMPCQJxUbtiBqSaKmDQzZz8jze3jpjoPvEP25CtTuuhpklPb08pIlM28VFYUx4RGGMO
	 XT3K+EnndcyG/CaWWimhdQ3ncVggt400jvNk8zvDosABGeLX/RwPHaeJwMhLMjayglCkG
	 ZOaUjAmSatPSkz0t6cn3j1ZaLHxJdY+2uXHuKuYsEKcAbjgGJ0HgDp1YncAw7dfx7AZ6u
	 TKKyvU/DiD0W5gWa10GZRklbdudxHTYRFeuu/CjwvV8sT0upCDIUs7V8o7/AmuOwIyeVw
	 kAZaFOO8yiYaL7TOZsX/AblrUuAskG278OyNmDx6M+gzXtTEq17VAsc6HnG8Jh51q9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135306;
	bh=gFX30IwkmDaZWwT0b2BlmaotE1hWWcLGangyrClh+SQ=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=V/hvxSZQYAVHm9dnpI/prCC2NoMPUNksDwA2tlr5oLTc2MV762p+Q1724+k1LSBf7
	 vxDhUOt4+tQdlqActuOzoNHOc0OQuIQxrtCMx4Ai8HchuzZpxMUQKIIHos+IBYBtF5
	 bwDguUMZPyrngj3wIp7DpXcC03Xu4FIunkjaVwfRNY8i43m9Mw0QveFsqVTDcrOhfY
	 d7a8VWYSSrzSp42RPjfVXvhkHVdr+rcolmxRS+0hSbBeHd5sb8ww2Ei7v9jTFSM3KB
	 bw4Pgb/pTuv8ZmPkSlScAEkw3P1e1LwIyKpUkVATq4kKE1sdOwALdLK2do3buwPJcD
	 mZIjEyY+zPNug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08268606CE;
	Thu, 24 Dec 2026 18:01:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DE26575
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C4987408A5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ZW5WbEJ3mmv for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 956D34074A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mSmzuIpd
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 956D34074A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8IxRf1JFTWRgn8IxBSVo; Thu, 24 Dec 2026 19:01:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135302; bh=RJ3Mja7dx/FQmwoaRIWYXxktpXDbd/hMVMMfRrB8U6c=;
 h=From:To:Subject:Date:MIME-Version;
 b=mSmzuIpdbfSk72V8HB0RKvq0eeuD+LqvmKfl6WWKmv4ZfIkxJG0DzTH0BCgP3EKwl
 3Bys+23CUGorAnWwlVbHeEf/aFQdvDb4XNSGxurooZ0j5R6jm0Q6Hbo4BUO2Y/x4lq
 RqQYrcCcyxQTwjH68rOT4Y5Nk6YlUs1ArgeutO+rvdn7xbarQ1ycpqQJbTk9RHAaYe
 etWxZkugE56oDXbJ4Ome/0KsJTZA212CSX3WXeSwRfjoQi2A0daBRtau7yaMb/Tr3k
 /MpweO8UvgAP0Hbrymh4+OYoFq46/Q+KC4C5/RniML+0PZDbvwpXxqym/9Zb8I6rff
 asCIsHD6Ystwg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Kurt Van Dijck <dev.kurt@vandijck-laurijssen.be>
Date: Thu, 24 Dec 2026 19:00:49 +0100
Message-ID: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMLNxidW9fmA59ngGgm69asMlLM71XFNSNLQNfWf6iCd0QvKM5t1uvZJcKbHcd5n3RWi+Wstu5XaH8NlPZjLy8PwSgexV6B0epUMDT0tE7Qmu6FwhMGl
 VlIvn1FIAj1unaHhaAKpWQUnmxv8pFAO/nLmmJlhdiOCJkp9ZOk4TNXMP4jQa2RLh4Yrk5Pfcw17W2Co8jG+smfnBrsmWHLdDWv0dl2D5O9dm/zVqFDt3vXe
 dNCW7qjgdvkFxsVzraLkbcJveMLPZg+ykltLSJNWSB6AYp9goCn/xNolpaPlPEpz
Subject: [Buildroot] [PATCH 01/11] package/bcusdk: fix download URL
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

The old TU Wien URL redirects to an HTML page. Fetch the same tarball
from the project's SourceForge directory and update the homepage. The
existing hash still matches.

Fixes:
https://autobuild.buildroot.org/results/4de14135a7f30966b2e3c1afd474def1403f178d

Fixes: 94e147012bd4 ("bcusdk: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/bcusdk/Config.in | 2 +-
 package/bcusdk/bcusdk.mk | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/bcusdk/Config.in b/package/bcusdk/Config.in
index 7131577eb2..7a5933cebe 100644
--- a/package/bcusdk/Config.in
+++ b/package/bcusdk/Config.in
@@ -18,7 +18,7 @@ config BR2_PACKAGE_BCUSDK
 	  microcontroller with an implementation of the EIB protocol
 	  stack stored in the ROM.
 
-	  http://www.auto.tuwien.ac.at/~mkoegler/eib/
+	  https://sourceforge.net/projects/bcusdk/
 
 comment "bcusdk needs a toolchain w/ C++"
 	depends on BR2_USE_MMU
diff --git a/package/bcusdk/bcusdk.mk b/package/bcusdk/bcusdk.mk
index 4defd29ba1..702eb420e4 100644
--- a/package/bcusdk/bcusdk.mk
+++ b/package/bcusdk/bcusdk.mk
@@ -6,7 +6,7 @@
 
 BCUSDK_VERSION = 0.0.5
 BCUSDK_SOURCE = bcusdk_$(BCUSDK_VERSION).tar.gz
-BCUSDK_SITE = http://www.auto.tuwien.ac.at/~mkoegler/eib
+BCUSDK_SITE = https://sourceforge.net/projects/bcusdk/files/bcusdk
 BCUSDK_LICENSE = GPL-2.0+
 BCUSDK_LICENSE_FILES = COPYING
 BCUSDK_INSTALL_STAGING = YES
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
