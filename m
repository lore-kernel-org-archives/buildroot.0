Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6253E606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=M7OMr1r1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=YC23CDNb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EECF60668;
	Thu, 31 Dec 2026 08:24:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jSWiFORCiyeZ; Thu, 31 Dec 2026 08:24:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 492D660707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798705487;
	b=ZS7i991EwcFpeEH4GegNWHYMJzRavAxl/ZY3MsITk8Rq7NFXOjNdb71OO/kkBgC9L13c
	 HBslOB6yV4yx3uQoH5GD1WNIYPtXOLVv3SDZYzKvmU6PRiVlBq9SEjIpzppHrOmcxHClK
	 /AD5sH7/58CtRMpNkvNTYfb6lPYVp5eJHVLxEcCDeOo9/jI6UsWlvInNaPIxw467M85w2
	 neSOUcOZW4cF5E4z7PQi7MQHmklWsqPMyq3D2tJSrhxN8tbj59jQTNC86UxsdWRO4E6WK
	 TyiCSgfoB5rGeOuP6mAFneGFtZmeKDx7hZw5cZtGG2XHHoK7I5ZbxCv1EA3bOyt3GtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705487;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=VV4IyblqVlEbI0/Y3aAXCxfNDftKGXOff+IfqliNOzw=;
	b=AsCj2OYyCOeuGnVrr34HtBKxg+xK7iQ0vHg1foquuZEnLGX54VpF8h7orhHk/vMm98gF
	 scwyfZEv9jRUL9dWMjjIecNCQI6vDFSh6dd5P0E3YwGv8aQQTXzQhP3ZdgDbduon6POHP
	 dB2YUVYISSzbvJjrgOBgsEZzsbQ4XRCY6SiUT2CvUNtAyLb7kmSKaWM1KDAXbTE3BN7tB
	 GYRsbuMOkjJqznUXQcgd5FP4CaWI5d16phWiVLMaSkB81pIcikGPpb3LqkrROiNK/L/da
	 PrmbnOUUPKOTspMRrsWjYwQEQd2jvoLWr0u4rQjx3e4hdR5zoxMWTHLBix+sEizzBeg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798705487;
	bh=VV4IyblqVlEbI0/Y3aAXCxfNDftKGXOff+IfqliNOzw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M7OMr1r1u6uLhnxYtL3fif9bsnAYZ7gvJ7hRMYBgtZ+6QwLBekc1XSk5mQs6w9vNz
	 PZB4P8vu1/YPi3wYwymeiTsjlN16azwhH5njse1xpc52Gu/pLr9qSX/l5M+1Y7PeZq
	 4JwJOLliCDw2sja3KvY397w0rx+8Gzo/NHC6brGbKyCaefuKgZYD+s/fJTu+xVrvLO
	 MtNcPBHa7MTMKIpwbux7yIwersKvAkBnIFwtcnUFrwm1BM4caeF/OdKwuW+4cbIvXT
	 zUUgffHqTrq0L+8alQ9uHTHZYMRuzxW9Ti6AEF9yUmz0VzaNC+6qEuZNG+EDtFfhGK
	 uS63Ik0gBoLKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 492D660707;
	Thu, 31 Dec 2026 08:24:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4499D3D9
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2AB134035A
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Di285QqAbT5G for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:24:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 267AA40359
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=YC23CDNb
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 267AA40359
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798705442;
 bh=aQaXOOLFsEEf/2zIuUYxlj5SHO7U5fPgjuNJB93LEm8=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=YC23CDNbBJMDnmO2Zt9O0ncN9EauhVDH5xel/0BUmHkUnhWNWVRYviWsE0hNmX3F0
 S94J1BXt/ZZNpOee1Z+6HTXTOvZ3Igb12Txv8xMkR9jQLEWxOM0+RHcRCx8HbdCt9+
 9Tql8D1kML+ebxXytGA7GnG6dvuWGIO2XnfcECv94MRNCL3b5jN+0KNodUh+68gqUy
 q7EspUZQLzDNnrKoUJVEs8hNms1knMpYtT7n5+hL/WsiZxmHTKKdholXdBvvDmRNKz
 gQOyg+Fe9R7vBzDmsJJm/TB3eH0BXn/0iF7Q+dS3s1B9fGg8gh8EJmK8lRfxEiAuGF
 VzpO8lVCvF13g==
X-KAS-Sym: v3:f51bdf72230551df:p0M2urwCzrjz26a047iYzcpSxqYcgvwPo3nNSCwafarlx
 EII8/lnsMclOUkW+2K11F22Z0XPwn8K2B2VRYyd+DxiYSr9VzhKN5UmVlAPk5RtIg6GcerymIRP
 iuSMB+/Rcbh9T0nlZ6KGwLClM4oXmnGiS0BTFtY7RdHcSC0tfe+mrS3KWZCcKBFEgYZZVrp5kGp
 VXIZct9seAI89CpbVBfrzB4GiKc1hdYBHXp5dV++lAC8PStrQfj37jpJIpRZ4EecAY0Aylb6Mom
 2/PtCZWrYehnXhcnl+0dJ2bAM88BlUpMGhIp/kketI9TVbaS165IpxUbC2ktu5muXcyk863w==:
 A+gSigTClgIc7E8hu8MQaybWZ3cAmWXW1KziS3is/ZivAzi7qgzayixmhDRqptjpSce/2JAF3WY
 0P+ceKrC2RfqYcK1gzoiW9R36tIj2E8pxVRpSYwUh/AuzjSbbzyFVRnd8Zv3yoEDjCT8hSI8mVt
 sTQOQPPFU/eoQdbfUCJ0cZiQllSeBUM8rJ5Ly36k6EAEhOY9/9e0lb3yYxJwArjNK9GR0YHWkIG
 BfD+Q3Ob0Ku5yy5nUQcrXyozvbgjgvXYY7D7XQhOi9V0VFQWFfo5FzabVun4pjbR3N8WWFsl4gv
 Ope88OTBrGyYU/i+VnZvs6VCFSS6TvlKiY57vf4+wSAo1JQyzxEeRQluhd5X3Ig3g1m+ikXveQc
 8KwVkQLTXJT5AfCCxm8jGYpfZO7ybPUW1ZV4w0Q63T2GjvhlRhQCkYR5mZJ85r+Jwwpk7sB/Fof
 axoOKxIuvPn2OINcfRkl5+2hKTIYbgpsEMND/r95T95zstiAMgZOE3dfOjIydy06w6FIJHG1mYw
 n6i7dQoWkIw21A2OjNx3YxGaK5Hh6kEwOGUdsacbZm+yM3JuZf6EA5ZqDS0c3V59xl64A0ZWqUq
 GXQB7A==
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 2F4B2A4C01A5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 09:24:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:52348)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjBRw-000000002OS-1ayt
 for buildroot@buildroot.org; Thu, 31 Dec 2026 09:23:52 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 09:23:51 +0100
Message-ID: <20261231082352.1181326-4-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231082352.1181326-1-bernd@kuhls.net>
References: <20261231082352.1181326-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 4/5] package/kodi-vfs-rar: bump version to
 22.0.6-Piers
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/xbmc/vfs.rar/releases/tag/22.0.6-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-vfs-rar/kodi-vfs-rar.hash | 2 +-
 package/kodi-vfs-rar/kodi-vfs-rar.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-vfs-rar/kodi-vfs-rar.hash b/package/kodi-vfs-rar/kodi-vfs-rar.hash
index eded39b35a..feb6e8dc33 100644
--- a/package/kodi-vfs-rar/kodi-vfs-rar.hash
+++ b/package/kodi-vfs-rar/kodi-vfs-rar.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  b640feaa5579afbf1ae911eeb47abed78501d2bc2bb177ecc06022da04707181  kodi-vfs-rar-22.0.5-Piers.tar.gz
+sha256  9cecb18e274cd4371c80b6af65958e22fee821412dec0bd6fa261430177ff722  kodi-vfs-rar-22.0.6-Piers.tar.gz
 # License files
 sha256  6ecc1687808b7d66b24f874755abfed7464d9751ed0001cd4e8e5d9bf397ff8a  lib/UnrarXLib/license.txt
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-vfs-rar/kodi-vfs-rar.mk b/package/kodi-vfs-rar/kodi-vfs-rar.mk
index cc96dab863..6f70d7393f 100644
--- a/package/kodi-vfs-rar/kodi-vfs-rar.mk
+++ b/package/kodi-vfs-rar/kodi-vfs-rar.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_VFS_RAR_VERSION = 22.0.5-Piers
+KODI_VFS_RAR_VERSION = 22.0.6-Piers
 KODI_VFS_RAR_SITE = $(call github,xbmc,vfs.rar,$(KODI_VFS_RAR_VERSION))
 KODI_VFS_RAR_LICENSE = unrar, GPL-2.0+
 KODI_VFS_RAR_LICENSE_FILES = lib/UnrarXLib/license.txt LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
