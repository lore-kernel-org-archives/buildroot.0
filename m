Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCE9606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GxoXgnzb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=d5R3jk1L
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A57EE60AE4;
	Thu, 10 Dec 2026 21:23:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IIS5RobxFIlG; Thu, 10 Dec 2026 21:23:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 630D560B1C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796937820;
	b=HCR76dCv42xyUNYhNMJyaNdYtviPfs3PZlsCEW/hrghH2nW1cxado/x9YTaW6+2pxF3q
	 UlDnwoGDFwZDI6R3X2Sn/mf9vOhoNJHlTq9HqTRJ/AZYDJnCAqJbRcv14MIsQqzIljbNd
	 5EX7h/g+GvL32R/h4+K2/W2vlB94YaKznnnSSVLSgmUDg2YRh4sDpJi/VIryCK9BYIzri
	 9C4z5+JSREJztYeMZrNlB4asgJYbCCLNW+ZzwT5tZZG4HNJOS0hPG5o3YsrH+0TtMsZef
	 5SISJWQ0KKL6cWTs9qLvVXrXl2JCytDRHZR95xQnodHbhUJ0MFfAA+Zwx49gWJBqZXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796937820;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uTa5AMqMUh0Xulb7xr3bwQpuEqVwdqsSScbFFLfpiWw=;
	b=QBXY4V4dE9ceS/IMMmatnBkOkPUK0NuYVHtIQu2vkLkv0HGSIgnP9O/Md/i4e0pSR8Xf
	 YWqTzwJwrXxZLBAsobRxHFM8vixp+06mpvn/grVOxY2DVtojEzF7iV0w3qRR5f2ssWpdW
	 oQCBMCn5B303UXlePkXXWI5l1X1hL8Y0GTo6ActLB+H1KrC+LWXESVBCxc9CdToZNito+
	 I/AYoSkxkdbrGfSXKXlCn/nSV5jNq1SPBKa+23TDCHSPboA7iCsE5e9DYQnq2u4YdAnY3
	 Rp1xQnaGfC2k7kgKVKDWsmTXmc+GAV4BtjDqdXuVx7W7DW2Ki1nSEdrYuWxZa40F9Yg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=d5R3jk1L;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796937820;
	bh=uTa5AMqMUh0Xulb7xr3bwQpuEqVwdqsSScbFFLfpiWw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GxoXgnzb+mSnPYSf/T7H9xFnqtbk7UNQCVtwE5V/YS66zO7oqRBndnQpS+BLQ5hkV
	 cb9PoOoyJjqkw+OkzYJ6kKBTo9UqGIktv/ljfQhhTsS4s23u8eeQhs6I+C2L/crBAe
	 FyfKycmAzyy4KtblI9fX+boyhmxj4VDN8veJg/Uua37oNR52dzWtcH8OPXGUHYOewx
	 NLzJU/yhJbj6pzjxHhss+yiX4XuEvpP0d+QeABIIrFNN9eskJ9gbeKsIque1MPUHHo
	 9w0K5A+6+FzL1gyyl2Ol5yx04tT+Z4l55NU9baJS/VUNLtxuTc1uOl6QsD/6TidHce
	 syP2YA8nGY0Wg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 630D560B1C;
	Thu, 10 Dec 2026 21:23:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A16D364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:23:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0C26160B1C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:23:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IAy-KmjgIElw for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:23:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 31E0060AE4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=d5R3jk1L
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 31E0060AE4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796937815;
 bh=WpQ9im7stXGa5uj0Y3OabGpRpho2cMOH+G96YC5ClNU=;
 h=From:To:Subject:Date:From;
 b=d5R3jk1LQJyxlpbCnOb40IpjifF2aRrjAiFwMsEFMoolPwqmugIVhxb1Mhlmm4h5A
 VIM17+1Q8bnmvURtbwBaJLHn6Zf9fE84WUoTurtyD0AZ1Zn7f4TA9fTSie3goVTOCY
 0WOmKn6fPkmW99wnn6uFHM+kIFfrtEnJf/g3M7N0Sktvml2v2tFBUMI3kPs2mUtl6Y
 IHVRAMxqso1uuAKYvAGM3Re9AZ8WRu+FWTzU5FZjF1exGpXiO6PRYdtyqalBrDYSm5
 SBYPXq2NvrBN1QLZ2HqseryMCgtUgOvGCkq4HGh6Ql3n8sHAFhVt6P1+1ZmgExBxKR
 ++E9TmE0mI34A==
X-KAS-Sym: v3:f51bdf72230551df:fdEC+H4Lsu1cQdaCAqLVnzxHL4qJelphsy/seghxYTA4G
 PpZn7Krd0BbbV+2d+WswdltMJ++HYbPvV+S1ugu9iw0L+WFX1JegdLuUp/OiiCI935Fcc+TX9D0
 YTqTCZvI7u5w45UXAX5MAGx/V+r/mWlTlpzl68NN+Y1pXWpKOPRggfOdhx0mpgLEnd2IajUQThy
 +lpZPXmsvlGrj38+4TELmN59wWkeBBklOviMpWX9GJm3rEmghbKtNrxaNV1uH2yD7FitwbZbZNI
 dD9EWH88EqApmH9TN13O/4Y+HRrGkwU6u2sQ5aDwrIBU5evcYIj77Fs5ZH6bvXuOvo5Vnsyw==:
 X2olbJEPGIwrYjSWZ2XAL1HutAU03zVF+R2SNmXtPyJQopjN8zWcvgI8mYyvrhA7AvXwxulIWzy
 EEb+8DC6rwF56nFeWg//2umQADnNSNpCWUuLj/RJAobHTBWxH38FrYo05xi6cG6YHO42YSzgwFT
 vF+YtH82aKY+wbDIDLO/zQAMaYW/r9K2S/QgixU0e4RgMkKGFVmEzqHWOkL4UdHnSEp6jWEY7lO
 /oxPkkGzJeBhzp/+pVHuZunFknpCWzDpdl4YX5D7+oII4pWrqFZz2clfM7uTSAfanlu+77ziHJw
 DojqtvleWwZOzwVN4Ae8jvl73T3MZ5t6mj7yFVXWN+1iGeyIjsHPoh27xnD6ZzcRMS7w+ddclV6
 OgYnSr22biOlgDVJm7WQ/32CMtlsKu9DNW2jMiKU8h7kjF2jVqRNRqqxOhMWa2zMn0SzbfmgTns
 BWckAzlBlBv2OpMYVhSK6ZDyu7tC4+lMt2i0ypTbGMpU3bbrCizjod+I+YwyreTsBOdPBwgeteI
 BEvVxrqBtxTane37S8VX5zfxc4pXRjI/ZJtyVo9+4aKZRX+lusF/Hzc6wgwCaGK4icaeEnZ7fs/
 jOD9Dg==
Received: from fli4l.lan.fli4l (p5b3a086d.dip0.t-ipconnect.de [91.58.8.109])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 54E9EA4C5AFF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:23:35 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:43912)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xblbz-000000002MN-0HAq
 for buildroot@buildroot.org; Thu, 10 Dec 2026 22:23:35 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 22:23:33 +0100
Message-ID: <20261210212335.3704708-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 1/3] package/kodi-inputstream-ffmpegdirect: bump
 version to 22.2.12-Piers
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/xbmc/inputstream.ffmpegdirect/releases/tag/22.2.12-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 .../kodi-inputstream-ffmpegdirect.hash                          | 2 +-
 .../kodi-inputstream-ffmpegdirect.mk                            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-inputstream-ffmpegdirect/kodi-inputstream-ffmpegdirect.hash b/package/kodi-inputstream-ffmpegdirect/kodi-inputstream-ffmpegdirect.hash
index a347fa9942..1b81b48377 100644
--- a/package/kodi-inputstream-ffmpegdirect/kodi-inputstream-ffmpegdirect.hash
+++ b/package/kodi-inputstream-ffmpegdirect/kodi-inputstream-ffmpegdirect.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  969295fbec985a940a32ec94cfcd224d27b54618e98fa84a6ee29f5de12c8f7c  kodi-inputstream-ffmpegdirect-22.2.11-Piers.tar.gz
+sha256  f778608cca935c6c34c49e39145dc8a5842dac64078e7cd963f4b2860aa0d89e  kodi-inputstream-ffmpegdirect-22.2.12-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-inputstream-ffmpegdirect/kodi-inputstream-ffmpegdirect.mk b/package/kodi-inputstream-ffmpegdirect/kodi-inputstream-ffmpegdirect.mk
index c0c99ccbd1..946c50d6f4 100644
--- a/package/kodi-inputstream-ffmpegdirect/kodi-inputstream-ffmpegdirect.mk
+++ b/package/kodi-inputstream-ffmpegdirect/kodi-inputstream-ffmpegdirect.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_INPUTSTREAM_FFMPEGDIRECT_VERSION = 22.2.11-Piers
+KODI_INPUTSTREAM_FFMPEGDIRECT_VERSION = 22.2.12-Piers
 KODI_INPUTSTREAM_FFMPEGDIRECT_SITE = $(call github,xbmc,inputstream.ffmpegdirect,$(KODI_INPUTSTREAM_FFMPEGDIRECT_VERSION))
 KODI_INPUTSTREAM_FFMPEGDIRECT_LICENSE = GPL-2.0+
 KODI_INPUTSTREAM_FFMPEGDIRECT_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
