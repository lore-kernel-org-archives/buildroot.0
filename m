Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC00606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZNvIIuiI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=iFvU46Mj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDFEF60663;
	Thu, 31 Dec 2026 08:24:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G6SQoalKfIE9; Thu, 31 Dec 2026 08:24:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0724A60702
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798705475;
	b=hQJQaYoTd+iyNgKR4o/H2R0K7m1eVlxxQalzQDEn9u/s/KCK6Fzs9bWGygy+qK26uD3S
	 DAwGLzBU9B/Mp8qEf3mYFbIQzOv/ii8t2MNV2YZOAFw7RfgVptvDclkM3kBjP0ifRH79r
	 y4lfX0PlUqW6zdbnIITVIaM7GLacqujvE+aT6tyPINMG0nWhxqh4EhxlUSuB0t9cdejUJ
	 3paWNH47IEGhqJLSn/yuExqCFIgc60WsyoAY/1W1DpTa/LvDlcfKeRU44sXuRr6be4D++
	 KTh5LjvFXDz4Os5j2u7dNY1F1eZjnb8+LJB4NgRRazDhSvFwKZ9jGQWf9elCxvMWkHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705475;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=KqgCHLBGjwH5dyzJUhg2VGhGU3FXu2ALY/iTjsCGyjc=;
	b=HhO/UaQwfCrs5b66kmG7gtId81wPm7qXA0tukgLMEjR6XtbHnuwyy7SKPQrZAN9v46/Y
	 0I/Xg3q283x8aw00BRSt0AgK9CA0iw9IurVlutwo3SJKGI0PPVwcWkd4z9FB/5hi3Jz6F
	 8f6xuFinnqL3EW5Yy5JnnTqBotw/jqRGmqM5lbkP9QCnBhxMqf+EO+vxLHAn3BHIoApYz
	 u8rbYFvyXna9Gg1MnoB/J+U78iNC4Mk9gzb/NqkCTazltmDxBlhK4nnwYcSQer53Z+quV
	 Nf9tt10rHlDGhAu/FNT72WQj6k6ZLNfRnpAS38uwt2cnQu5R38/e7UYfVvO/Q8jSBIQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=iFvU46Mj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798705475;
	bh=KqgCHLBGjwH5dyzJUhg2VGhGU3FXu2ALY/iTjsCGyjc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZNvIIuiIDZT8bkUZhhWPrY6AVS0wJIpq2ZrBo2aydWAEb1hV7nxKRWXuzk6l6cjnL
	 jGMIhE+lY8GJDuvm/x7bUl/S1binyOueIX4YcVoL5Tz5sGczaWUmYqdaSBS0ostoxv
	 Q6Zxw4MPHmr0wzkvo6wIixkkPhL+mPchQHMpNXrepdIuhMWxgxdUcGeC69UEWvNAyL
	 XR4odDvRHslib+imD0T8088NzKLex+iDu2juoMcah9Sj1DkV/dLmJk/UiJtefwYYGH
	 394Iv7aKwNMCsTjOabfW/EZfZU30MaExiAO/Y2ZLeuQ9eDpQ+oZdEJIxANUoejViwE
	 uIaqICznVuGbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0724A60702;
	Thu, 31 Dec 2026 08:24:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E13E92DC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DED2560702
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZH7xZykQx_YW for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:24:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 030B160663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=iFvU46Mj
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 030B160663
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798705442;
 bh=olsCnkGC+yY9gQdn7YquOoQFzQ3bXB7LGhoWC7HJ7Ks=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=iFvU46MjMBC5oVwfnUbemR+Ow1fruCxxVkMicq3HZhQsZCMmLu9Ylf7lX+eacIiHg
 c7JDD6Qij9Y9nIrAAvjVkeUEec4/zI/BxO8gS9ns9/37Ghe+xJVw922L4TMcTJDGT0
 Mz0c+rN+Rmyw51Pyg39yhuA4TDF/+tO0/qIrRf6ggm87q5uJbKWeGETK4Mli9C3nBj
 PlKjVb30sVCJxEqlD7ZzRuIgFruISoosae9t+5UaHLaFkw5FNPVyFCJUdSoeDL50q3
 YHQH1dfHR9Kq5YEM9IdEU3cZSuVlDTKqcKlNK1H3PEQYK20gd5z6e3eJ7itEXVwNJj
 mmXz+q0FQwIdw==
X-KAS-Sym: v3:f51bdf72230551df:p0M2urwCzrjz26a047iYzcpSxqYcgvwPo3nNSCwafarlx
 EII8/lnsMclOUkW+2K11F22Z0XPwn8K2B2VRYyd+DxiYSr9VzhKN5UmVlAPk5RtIg6GcerymIRP
 iuSMB+/Rcbh9T0nlZ6KGwLClM4oXmnGiS0BTFtY7RdHcSC0tfe+mrS3KWZCcKBFEgYZZVrp5kGp
 VXIZct9seAI89CpbVBfrzB4GiKc1hdYBHXp5dV++lAC8PStrQfj37jpJIpRZ4EecAY0Aylb6Mom
 2/PtCZWrYehnXhcnl+0dJ2bAM88BlUpMGhIp/kketI9TVbaS165IpxUbC2ktu5muXcyk863w==:
 FqY3eJZ+jLEMOGmS9NkXKhLDFGQmVJQF/bSDIqIu/1MiG0TEOjmRumGDBVkhJNNSU/U/ad8ypQO
 aWHPQs59/iEmg7mK9yI22SYvrfkMiiUCD5a20/UtTHAt+QRnYuKe0FPWmcKh2NG4Jlpno0jXYYs
 teVueh2CbydGPgEnTxuwanCsGB5jB/mpYrLtnzrMV4MMuG1ow47BR33Eke1l/Ebfjh3Klz7KD7J
 y9zUoQG9Ney44rGVtHw/T9gfNeD+sp2tlSSxicWO3h0RfTYxYh4xoOEXBxD4G4ANfatvAsAbARl
 fuaPQdFbl5cjApQ0B3expPSFxv2OCLws6cxNN0E9XpEfH7BOBv0YJFWM1nVGTEw/MdUnuB7wT3R
 4tYAgrVk3mYhFCIsVGq6o5GyuosrdBK3/C5OTovPv2+NrYDwxMEnK8OHrZr1/pv2HuClwjA9Xol
 KRgp+1iUiR2xuYuk4slx1yohLlF28C/ebnmbZSK/ShCR0YbVa3VqY8SUhW7ry9lEFUBW9Sv3pPk
 61qmRsfF5eZSvi0GLkJSV3C++H5GnNtPIipo6O0sZkzcJrMx6YqGab8kiq3t49vPpG+aU175T4w
 tXTidA==
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 02988A4C01A2
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 09:24:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:52348)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjBRw-000000002OS-1ujo
 for buildroot@buildroot.org; Thu, 31 Dec 2026 09:23:52 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 09:23:52 +0100
Message-ID: <20261231082352.1181326-5-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231082352.1181326-1-bernd@kuhls.net>
References: <20261231082352.1181326-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 5/5] package/kodi-visualisation-shadertoy: bump
 version to 22.1.2-Piers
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

https://github.com/xbmc/visualization.shadertoy/releases/tag/22.1.2-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 .../kodi-visualisation-shadertoy.hash                           | 2 +-
 .../kodi-visualisation-shadertoy.mk                             | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-visualisation-shadertoy/kodi-visualisation-shadertoy.hash b/package/kodi-visualisation-shadertoy/kodi-visualisation-shadertoy.hash
index 6de80abd30..365db34fac 100644
--- a/package/kodi-visualisation-shadertoy/kodi-visualisation-shadertoy.hash
+++ b/package/kodi-visualisation-shadertoy/kodi-visualisation-shadertoy.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  ec4881e0a71ef4a01ff33a0704bb0e53acb573d49cdeb5bd67a4948b85659e1a  kodi-visualisation-shadertoy-22.1.1-Piers.tar.gz
+sha256  460a1a0af74dea3bfbcedb5cb8fe2b95a2448d64c54dc574d4e7e11e4073b438  kodi-visualisation-shadertoy-22.1.2-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-visualisation-shadertoy/kodi-visualisation-shadertoy.mk b/package/kodi-visualisation-shadertoy/kodi-visualisation-shadertoy.mk
index d095247c2a..eaa7781f97 100644
--- a/package/kodi-visualisation-shadertoy/kodi-visualisation-shadertoy.mk
+++ b/package/kodi-visualisation-shadertoy/kodi-visualisation-shadertoy.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_VISUALISATION_SHADERTOY_VERSION = 22.1.1-Piers
+KODI_VISUALISATION_SHADERTOY_VERSION = 22.1.2-Piers
 KODI_VISUALISATION_SHADERTOY_SITE = $(call github,xbmc,visualization.shadertoy,$(KODI_VISUALISATION_SHADERTOY_VERSION))
 KODI_VISUALISATION_SHADERTOY_LICENSE = GPL-2.0+
 KODI_VISUALISATION_SHADERTOY_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
