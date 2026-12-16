Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BD7606A31D
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 17:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=INpMe3Tn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=aemwGHj9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B063B40E0B;
	Wed, 16 Dec 2026 17:04:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z8VUvIA_0ocY; Wed, 16 Dec 2026 17:04:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 70EDE40C29
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797440688;
	b=h5HfMBq+r5skvztKXd5EQVywYQrAkqrgvJz3tL4gHAzXfcYu0KxJ04JVyxb5QeIyyabt
	 5jKbn/JTb6tl9rGjW4NVnFCq6ZO3f8LtWjLSiia+JclwbJvxWof/6eWUKUQKW6hqvuNsD
	 8oeTRa5tUadiSpza4GC1EihwxLPQEc1+nycsMZQhmNnAR/OkwavyQUqbWD5m/eZMp+Gpn
	 4+fzS6HFTkxnCuZA++mNP8xqgHAfbb0P/Z5EqQRM1Ctud7PNZUCdupLVkz+OkLQhGTDYz
	 qyIFEwps9xF9ojwSRGmZ8VDPv87GUke2kRMT8qO60o43oVMfKHzwEt6TpVJtR0XnQdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797440688;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eY//CiYzQAYePWqXkSoL67nZvgsZj21QJ/3tZgYAAOo=;
	b=O21XiLgTppxBwTxVQoSlAkuKiFSCiJwxdVbKR414ek+8rbwEA5jb5vj4Lc9g6EFUuwqv
	 WksebRQpVIyDi9rqbFnDJXNpz0yTBn8i0citFMwPLcFiQzFG2LecSbg6GaujfBYTeJElR
	 c2y2NP5ygCmUwIsfWNQ/Z2Y/szzJZ8M4oXPNfO9vhuYhEDI0V4raijL/QJhQbiaLnbHhP
	 r68yGzZ+M40s42bp6v/J1U+habW2o7UFkalcRKuumnCTUXyNpKZL1lzTZJawxj9WjAybL
	 i1KhPIkFPIM6qAzB3vEZ2sergLo+QctXZOpHYWhYljSueNtuD2Pf0/+dfo4InlmlkBw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=aemwGHj9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797440688;
	bh=eY//CiYzQAYePWqXkSoL67nZvgsZj21QJ/3tZgYAAOo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=INpMe3TnYCuREHtK/L3lc7j3uq7TdGrYe8Cv3rgCUC2+tztiFd4qJIRxyMJrKvVqu
	 +pACamma72FjWGotCbCeJ6EjkOTZ6vx3yroCPBQKIvuCQLquXLFBdFgnmD+GCAKuot
	 xOG2s0C+MkYvuHeeEYHSpEwwz4hxxN5kqFp7J66tzK2BBZj/pU8kGoFlBZTgA2BGQd
	 wvoL4Ai320IDgDEp4pJBO/zaUKWEndOLZuli9gmOXEfoWT/z0JqU+WkChJ4CqxAhFb
	 vtbP5fquunlGsJbqjE5Q+H4tbqnbofO1il2cvS2VNpVdKgERcQNco8kCHSTtpl7+C3
	 9n6fmy38UpxVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 70EDE40C29;
	Wed, 16 Dec 2026 17:04:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D550425C
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 17:04:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C76F640B3E
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 17:04:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jKmeyYxTSyyG for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 17:04:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73A0340954
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=aemwGHj9
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 73A0340954
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 17:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797440667;
 bh=6ztbHkrTgPgdUn8kzhoTuTwXLuDn8TM02TgXiTZvRsM=;
 h=From:To:Subject:Date:From;
 b=aemwGHj9fJUd09Gy8v2XK5iJTSb6rT4ZKyfWaZpokroeCs854X5g1FCJcxUqaq+YE
 Qa44X2nGmyY09OolHiup9YxGzijF5ljXheiZnIjSC2qUN8N+O/Zd3Iqc9gerKSqckl
 sCxU8RfEdlIxDbJFq8JSe39fkPPpCZGG0XcWnCWKoYIDrf5urUGqQnG5z/v4XcTJPo
 L/PuVPxptDHVxqnOPQp6YsKYtbc/ezsORITGQJk7rcT9HggptO35rf618/vyvx61nQ
 BVvYAL/ifbBczahzuEsbiZcPCSxg60c/UJqYs4ytgf+DnX/sESx6wS46R3sn4os7Iz
 fYqrDZxmoe9tw==
X-KAS-Sym: v3:f51bdf72230551df:FdxBzZFCY+YFLgNSKva+AExbxPKPFu6UMX0NjhX8j7TDx
 7jxQ01aK7z49mfHMkeTJW/caL2OLeXAHm610YSlHuhSbewm2baQSbzoL7gmGuyJdH5FRUnpqbo2
 QlLkYfiGf0/Hn5Cx9eaAfgY2HRfqMMlGappQlCEAwLO4dxrUTHjnZL74Razn5+5ZNs+sstOGl40
 BTY1Lt7d6F4KL1oS3G5Ga2WbhD23hp0cDmGly78pc68jy9CEeRthZgdWWqw9/2MRjhDI+UL8JhO
 XSSlfGDksPrhnweNHITakO+9/ITbvmxGiksJmbsCvGQjXpX4qirNtQcN4PafshgpaXAP1c6g==:
 vt3hj7BPKBInk9q7vEPJJRelqdOVOri6lv/la8h11hbJwc+TxP6p3S/dsJU5C0080AooH5hLyy/
 kffptMF19jtY520NAHQDXgBNHZq5wzarX73F8WVyERJ5YJf2gkC/3uLxR3zM84GImI9gNdmC1UC
 epIC0UEYSEuNnP/HgPDHdUG5/MZc6okylim60qhHY1vnPMGasacqdhFLF90zvAjw6w8pPIZx/Wj
 BZ/cTiC3j6t4yif+i0tqaA3xOqpE3XLZnhOpZL219SXz1l8py7vlIWWvogMI9HgyqP20JPdAeUo
 LiU9LNXaV43e2GCaQJyKFOfidH2OUChFChOvaWnQCQyxuzJE0RjJDnMUlYyBnESRNylZJ482b4Y
 rBJRdedYjirVquFeIElsPOlNYbKa87LOuTDkiaXoWy9eaeja90qk7RbNBKvw1X2ZKy8IpMW77WV
 vRo4Sz2njSwHGP8T3tRloIDgNCTafDiJDb6Uyn4e0pWNW+52Csyv65Dn9/2G1PlBqVjfMSJOWHi
 /NipskCamF6jtv8cQJGfgMTP3PoQpkWEHwHaCKODmXtEmjyonbpt0koAtbjSOXIMkM6iy8VDTP1
 HuAd
Received: from fli4l.lan.fli4l (p5b3a0457.dip0.t-ipconnect.de [91.58.4.87])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id D7735A4C2499
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 18:04:27 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:56774)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xdsQV-000000006Pk-1lnf
 for buildroot@buildroot.org; Wed, 16 Dec 2026 18:04:27 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 18:04:26 +0100
Message-ID: <20261216170427.105229-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 1/2] package/kodi-pvr-vuplus: bump version to
 22.3.8-Piers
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/kodi-pvr/pvr.vuplus/releases/tag/22.3.8-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-pvr-vuplus/kodi-pvr-vuplus.hash | 2 +-
 package/kodi-pvr-vuplus/kodi-pvr-vuplus.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-pvr-vuplus/kodi-pvr-vuplus.hash b/package/kodi-pvr-vuplus/kodi-pvr-vuplus.hash
index 6cd687574d..9af576ae04 100644
--- a/package/kodi-pvr-vuplus/kodi-pvr-vuplus.hash
+++ b/package/kodi-pvr-vuplus/kodi-pvr-vuplus.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  2c677b914be2262fe3114a01066efabb3d3450d4bbc76eeaf942b77f31cdc3c7  kodi-pvr-vuplus-22.3.7-Piers.tar.gz
+sha256  f7180d49874eff1ac2ee3a21c18e606041e81a578c81430862277389a73495ee  kodi-pvr-vuplus-22.3.8-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-pvr-vuplus/kodi-pvr-vuplus.mk b/package/kodi-pvr-vuplus/kodi-pvr-vuplus.mk
index 32e74a4f0e..52ea564e52 100644
--- a/package/kodi-pvr-vuplus/kodi-pvr-vuplus.mk
+++ b/package/kodi-pvr-vuplus/kodi-pvr-vuplus.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PVR_VUPLUS_VERSION = 22.3.7-Piers
+KODI_PVR_VUPLUS_VERSION = 22.3.8-Piers
 KODI_PVR_VUPLUS_SITE = $(call github,kodi-pvr,pvr.vuplus,$(KODI_PVR_VUPLUS_VERSION))
 KODI_PVR_VUPLUS_LICENSE = GPL-2.0+
 KODI_PVR_VUPLUS_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
