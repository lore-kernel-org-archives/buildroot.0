Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20322606A68D
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QQg3Knkz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=RO9jukLE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E57EF60651;
	Thu, 31 Dec 2026 08:23:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q5WsHCvOO5KR; Thu, 31 Dec 2026 08:23:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1039A60663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798705439;
	b=JVj7IlYuOtrSCPv96T0QdxK+filQzpIiySjjjxFF4v/SlysUIZBYFOD074YrzA+1Il2+
	 nZu/uGR+w788vkv2P2uXzkfdBoYOo8v9S6qTTHIKI6gJIz31dhHlFDOhJas5fMLu4YADR
	 lkUqAMJmf/8atl0ga8hAJ/2dfIVzOxGtMwKF9jZ98P4Ir9YIiIHsefveLByUxzI2Pquvx
	 uW+28jdp7AR7d5SsQ3JFtVZPur2J+uthV469b01wYySG2m7bK91VBR4CRElgqWqQlD+rx
	 yf6tWev6fh4s84XfYz5S7/6PbKv1sbQSJg7oycCVYY86aHjt4ZoK8OJH46TEP2Bx4OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wKjU7JgnAB5FmFFg9rrnfF8K2jA9MZmx/bZjFNWm1hI=;
	b=eBXBokRaVoNfNlbvuCAIxymOvSC6DWCnVdKeCrPAx1CnJZ4yiYhPTFX44C5ehd736O1Q
	 v+/YuNbnbXW1mRIzdrtU2DezLpT9Pr+8PshL97PilSdIIdZkzV+h9G0rDy4D64uGL3Wox
	 ZLWiWX0P1F3fodO3otBKy1HEfOHuLRy36bwOxFKmzrSFFUR6vuGXd4FIcAW1g0ngP3/0A
	 Bn1Vvu1ixT0zp7EkKXNHXdeNAeO5IM1soG8aU14W5lgkNla/iovrmvSDrTRPUt8zfscMQ
	 xG3TOpS3AKoAsL8T6Fs+d+wJPaNFnsU3KfQvt/XYAfb7N+7vvnYfYyf3F33KFcRjDfQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798705439;
	bh=wKjU7JgnAB5FmFFg9rrnfF8K2jA9MZmx/bZjFNWm1hI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QQg3Knkz1/VSHCmcG+XRWDESyUEw3Srvoj4JIL1jVDyU0eRKKJKFCI0jq6MDxZ+++
	 QFeEECO0xnY8ntKznwZRpsgNSo9/+ERnhjFJOOEVBwgFr/z5JoPGskqFzP6HbyIfTm
	 8js+SLuU5oIe5x3WZ3HD3q3OAhaL+oPUhEw0Yu28zOgsoR2rWkGvhHfF38/lPG40jR
	 Ktksm+jw1jZXljn734doSI/5AKs0deX/1HEfN++FQoOjaza3w7al2pGVjfFiiIcjdb
	 9yQfxvGiwNb3JcwuAXvwMPRN1hgWUqQV2YV94vNoRDVLI4bW+2jExr5mS7Khi5KMHP
	 ejK214mYgWC2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1039A60663;
	Thu, 31 Dec 2026 08:23:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B79B2DC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:23:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D23940359
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fY_aeeYo47Dj for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:23:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1227640346
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=RO9jukLE
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1227640346
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798705432;
 bh=L8iZad0ZZPB+a2t9ekAHNp6Gc/SjtkPxOYJJBgards0=;
 h=From:To:Subject:Date:From;
 b=RO9jukLEVhOiQP9iBqUrysfTmFGFLRG+2kGIwX2BuNkNuI0UDHB50adDtsZHwINKf
 v+8Y8fv6Ww6oCMhphpVpWbw7r6gDPmQVQG+aO7+UD6X0k0kgmxiG09/oNn8Jw/Uoc6
 RmPvzpzKIC4FDutxdgpjBk+LgmHe/XAlOHl04uvAmNfzlnvpdZrEK7L0Xeyh+puGL0
 ed/bK5CBc+Ii0+JvlNKWjXNdFV5lfss5jz+Wp+lO5aoIZQ379Q2cnmjMkww7XZZ4Yl
 yXTv9IQxTwA9Ye/z2PBZ4rN265Z1ti5Yb5Ukhi99/y/8/72kZdy12I29n0vJzg70Xn
 QMRcc/1a4TLyw==
X-KAS-Sym: v3:f51bdf72230551df:p0M2urwCzrjz26a047iYzcpSxqYcgvwPo3nNSCwafarlx
 EII8/lnsMclOUkW+2K11F22Z0XPwn8K2B2VRYyd+DxiYSr9VzhKN5UmVlAPk5RtIg6GcerymIRP
 iuSMB+/Rcbh9T0nlZ6KGwLClM4oXmnGiS0BTFtY7RdHcSC0tfe+mrS3KWZCcKBFEgYZZVrp5kGp
 VXIZct9seAI89CpbVBfrzB4GiKc1hdYBHXp5dV++lAC8PStrQfj37jpJIpRZ4EecAY0Aylb6Mom
 2/PtCZWrYehnXhcnl+0dJ2bAM88BlUpMGhIp/kketI9TVbaS165IpxUbC2ktu5muXcyk863w==:
 +V8Ag70TM7VfjWtP+pY7IkXogr7IdO1CMSuZGr7qt+42l3xpLd+/SV+NP5eDT+ox4TQp5CeMaxH
 1SXSN0GRuOcGWDE4naHUu/BM04H6VngB6UbJJKT0YlYt5vI9COBj7sirBHcNbK5AKbWBGguPQoy
 sGLjjV0hpQA54fgWMVS+DHD6Itkg8oBsYiZ5vQu0gEIDkwl9PWqIt/g145hahJ2KqM3t/iaoxfK
 DImaORRwCgcGfGB0J20R1sCnMn4rTLp85QxLDg9L8KV1pP3G6+crxCmEFdK6bAMZIPt3AfGUX4v
 ODFjNxVmk4Uxwtlv4H2q8wCtJzy+mq0rOxyP+4UKKoeqzD6fLe0Nc2B3eQtCc33nBR2tsXxv8Ej
 lLqSJWmjU+yX5kxayMrr3WfCW3EMEZGbNgqpTOUiliQtL80MTdvHtdznQLEhL+hiV9f2xsxob48
 CgfXa8/MmAx1i6XpW7auD8liPJGjmm/94O6IYoxGZXa7B0zR14NuIOc7QAfRmri5WN97cdaOdMm
 arLo9ydDr+Q6mw/6dpAxgbzYEmMhYnrXmYXfxYG/M1UPnY4m+v/h2hFOd+s+4EQpb9zheMkXoqb
 lAQHjQ==
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id AF872A4C017F
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 09:23:52 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:52348)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjBRw-000000002OS-0dku
 for buildroot@buildroot.org; Thu, 31 Dec 2026 09:23:52 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 09:23:48 +0100
Message-ID: <20261231082352.1181326-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/5] package/kodi-inputstream-adaptive: bump
 version to 22.3.25-Piers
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,TVD_SPACE_RATIO,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/xbmc/inputstream.adaptive/releases/tag/22.3.25-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 .../kodi-inputstream-adaptive/kodi-inputstream-adaptive.hash    | 2 +-
 package/kodi-inputstream-adaptive/kodi-inputstream-adaptive.mk  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-inputstream-adaptive/kodi-inputstream-adaptive.hash b/package/kodi-inputstream-adaptive/kodi-inputstream-adaptive.hash
index 26352262e0..3b2f225530 100644
--- a/package/kodi-inputstream-adaptive/kodi-inputstream-adaptive.hash
+++ b/package/kodi-inputstream-adaptive/kodi-inputstream-adaptive.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  374403df391a6a6053667653dc9e032622da4ccdebc908c8ec1a3853b51e17c1  kodi-inputstream-adaptive-22.3.24-Piers.tar.gz
+sha256  cec6f7ca08dcad79e6b9676b0960b80c71d757fedab268b7aa2d0705bb16089a  kodi-inputstream-adaptive-22.3.25-Piers.tar.gz
 sha256  48632d57fbb6ab8f50cbf4deced5c91e733fa7ff292687c4816b77f28e483df9  LICENSE.md
 sha256  02f864f3e07456785625968022ce811c5640301bfd2ae70963efea89d306790a  LICENSES/README.md
 sha256  0b7f5dcb3d2c28ff78d999786028930e762df0baa2f52955782e378ec5b636a8  LICENSES/BSD-2-Clause-Views
diff --git a/package/kodi-inputstream-adaptive/kodi-inputstream-adaptive.mk b/package/kodi-inputstream-adaptive/kodi-inputstream-adaptive.mk
index 59fc228e4b..d8492e38b1 100644
--- a/package/kodi-inputstream-adaptive/kodi-inputstream-adaptive.mk
+++ b/package/kodi-inputstream-adaptive/kodi-inputstream-adaptive.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_INPUTSTREAM_ADAPTIVE_VERSION = 22.3.24-Piers
+KODI_INPUTSTREAM_ADAPTIVE_VERSION = 22.3.25-Piers
 KODI_INPUTSTREAM_ADAPTIVE_SITE = $(call github,xbmc,inputstream.adaptive,$(KODI_INPUTSTREAM_ADAPTIVE_VERSION))
 KODI_INPUTSTREAM_ADAPTIVE_LICENSE = \
 	BSD-2-Clause-Views \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
