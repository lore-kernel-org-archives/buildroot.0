Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC61606A330
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 11:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MZTPY5D/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F3BD80CF2;
	Tue,  8 Dec 2026 11:53:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JObDm-JtF9aC; Tue,  8 Dec 2026 11:53:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A42880CCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796730826;
	b=aFB24H0XD1yG4zmDfXuhxK/ugl7oOs4MBnZRBUurcoiVVOY2WsN6WE2Ew06ZoMe7OF6D
	 5NN03+Ri9p+PPwXv62S01DZ8nKbMqen93VW6Hq0nhqmeSDipNo4JzFB4pXiLFG/xWcYg9
	 uDRU2KqK1OnXZeGMvWl7/ePYo75dl3SuiGMjQ2VfzBH9M+l5UVtMifmeXAy1CpBssDE9z
	 8TA0vfTKF9mH66DwvrUX9/FEJRrJxNuIvOQZUIPtwyw11X8U3Xix8j4ELSVJu4TiR2WiV
	 BfWQGVEHVsHFYZ1NVJYlUVG/7zSjl5teSjLDSoSYxG/mpFe4q8bgZ3xoqMLAHVicAxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796730826;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=prwUH5V7YvwMwBOOgv6lv7ccvmoaHhQJOZ8USMg+lco=;
	b=lUDu8IUGB8qobm1pX43XOOQIa5Qz7KUgLREgxhWmz3+Ms/FgC44EXdQP/WOibNujd4AW
	 +u3mQ8fTe5TjOn6/yaAZtsQFXl6Dxn9AUrM36QZi3l6RwlUv483Q02aKGQ54t2qd5q/gw
	 5JHKivha8dVZD3nMlMoHvvGyFKfhrOF72V9u6bxBiY2RgiHlvgQlxhJ/nWHgwOhldNe4H
	 mo3xMaOzM42XTeKfo3X1NPWml6LXRmhgigmhAwD2Fdt4sr0BJh5YLR8+006Sdr3plgMAj
	 /VqRD3X10P9AM+6YwGJ6WYj369bha2BFoLPQcMVrxfxKC/UKFMuqOhPvYk9j1LlK77A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796730826;
	bh=prwUH5V7YvwMwBOOgv6lv7ccvmoaHhQJOZ8USMg+lco=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=MZTPY5D/AJdATRYy3J1W+DEV29AGkrUQ7XrOtthaDLYWg9ClkHwbTxn22Hx9Vo2zG
	 TUoUNVYaPAOa6fV081/IUrLPiOwpoOGbjZfn5T6VVRf/DjHCfO5XUeyqWU6MWnVK8t
	 fy/Ubsu1Cgp9R1nfLqksPd48AjoSQ5+HtuRdruSqFOIWEZHVKpS+LWLi5subEIjf/A
	 NJjFKILZlV3oxKASr+TNduLk3pb/Hzn01BsrlLlrr/Jeb+ugV5OZb2VIUbktX7Muxg
	 Ib+JXsE9ql5qsi0Oz/XNLtfnYDWa3i3Dut9MMChQ7z5mME+7YENRNdX7bvhZxm4ccf
	 CpZqEMIhNcHag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A42880CCA;
	Tue,  8 Dec 2026 11:53:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A1F8295F
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:53:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8826C605FD
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:53:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kx_gc1eO6sci for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 11:53:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 63988605E4
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 63988605E4
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:53:43 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c5587af3de8so60103666b.2
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 03:53:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796730822; x=1797335622;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YZe93uxvmhKq4jmDd7Kq0rpAw8PJ1pPW7eG98vYvalE=;
 b=RmwA+qLSWQHptBKHJQpLLlc7kEkm0MOrrXhEYgoBacLtLFLYPPItukHeOwBctcPPic
 ee0nQSQ3c/RAlN4uJtYeh13kA11IG9Sf8O2NFhUM62z4sSoNZ7D9X2tymmM1BTQuhfPQ
 8K2/uRJUYav4KQbGoQyF9+S9QfFzsVK+JnqiFfBOY2sl2KjFwJEZlDAG7BG3V/RkJTOc
 Iks7nnHmGnec/8N4njTm0fxfpgAh2LsTS7BHq3UrMDyrc1SqSKi//BDYqqWQIjC0EheH
 YyPwQleWm8pLlkn+yKKh8AQ29tbTsBrrHRpjdbEWNwWcX9endx2Bg34/e8lwb+mNkj+h
 uPHA==
X-Gm-Message-State: AB4q+uH6xGXDhEnyc3xFQmB1Gt3C/zCOyiInEQ1pI/IpEsPh1fQsgo88
 UDpGG2VKmrPVp+d5KYJU96mo5q4fiVRCreYS9fEMzeWnxGl23YsR2vuF1WN3hg==
X-Gm-Gg: AZFdTZdIb/9kXNwDOYDTAOZCytPKfQal55Sx79UsABKWpqQIbsdZn2dqbg8hrA+YV4G
 aeeg2JDzbduEt2sCsVfPZJrjJMVe6D9prgxWXA0ZUdbj9E5E/sV9jGO5zhAmD9GqlcKLGWbSd21
 k/f3aGssD9KplTMJxuwk91B4h2/0k4KSoYrxKhXoiMgbOWRx+RCs8Kxn1Fval9uKDVKHHLaPMH6
 IVTGo857wFL9ugCx3OPAqzcrW8DZXoFB/hMhdWjttKiw+EcNt9uRFLgP+t2RDRU2maX/LFW+OFm
 GJWz0iajfGYR+ob2HtKqh4t/H4htTJelXW5drZWA0SwzwhUJ7g9jx702/5DvQGwtmX+ZGO0gPT4
 UCXkHJDNbEChcZSxrlN+JpK8oABkl0qdIfN7KRC7tdsO/GIrjztEiArujQA7O/8D5yeLX7wB97A
 Yb3Le+EQgM3g2ufOIURTenO4YYMzvmVWpsAr2yl0oiaJqBHWlO7RhRMBfga21gi+pzk+DrRkSTW
 1iLFwbiSZQkQBA31h8R0hGLH/nfBZuXqz4ZREejYxmZ57p7eHis1ZiVMCORlY8aq78GOcZiBET8
 Nx2myjrAkaRbaMzrzzOtSBS/L8/c0DZii3/mySxQ4Lg7RFA1/pY+rovYXqPyjl45T+los+299wX
 kZQuqMuTYUm0l1QAoz2BF1787pjgy2/w=
X-Received: by 2002:a17:906:c14d:b0:c55:86e7:717b with SMTP id
 a640c23a62f3a-c5586e7885emr89296266b.29.1796730822032; 
 Tue, 08 Dec 2026 03:53:42 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c558f8b0d43sm5019366b.60.2026.12.08.03.53.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:53:41 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 12:53:40 +0100
Message-Id: <20261208115340.2720885-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208115340.2720885-1-yegorslists@googlemail.com>
References: <20261208115340.2720885-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/mxml: bump to version 4.0.7
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Pierre-Jean Texier <texier.pj2@gmail.com>, Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mini-XML 4.0 is not source or binary compatible with 3.x and installs
as libmxml4 (header in include/libmxml4/, mxml4.pc) so that both
versions can be installed side by side. Both reverse dependencies
support it: lua-lsdbus since 0.9.0 and zynaddsubfx with the backport
from the previous commit.

Update hash of NOTICE (update in year).

https://github.com/michaelrsweet/mxml/releases/tag/v4.0.0
https://github.com/michaelrsweet/mxml/releases/tag/v4.0.7

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - bump to 4.0.7 instead of 4.0.6

 package/mxml/mxml.hash | 4 ++--
 package/mxml/mxml.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/mxml/mxml.hash b/package/mxml/mxml.hash
index 412977dff0..1d5ce49272 100644
--- a/package/mxml/mxml.hash
+++ b/package/mxml/mxml.hash
@@ -1,4 +1,4 @@
 # Locally computed
-sha256  0c663ed1fe393b5619f80101798202eea43534abd7c8aff389022fd8c1dacc32  mxml-3.3.1.tar.gz
+sha256  5e2204b7271327e618ab181cf036d4d72dcc393201933060cd34d73d486ee5cc  mxml-4.0.7.tar.gz
 sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE
-sha256  7dedb0043b0bbed7880bcc9724b3a3dae4d5ab2dce98a7904703109572b626e3  NOTICE
+sha256  0790d949eb83f12c5c6e3ad945c868b1134546db82beeb44b1821674cf2928d9  NOTICE
diff --git a/package/mxml/mxml.mk b/package/mxml/mxml.mk
index d224cf5308..b9a7d89fa2 100644
--- a/package/mxml/mxml.mk
+++ b/package/mxml/mxml.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-MXML_VERSION = 3.3.1
+MXML_VERSION = 4.0.7
 MXML_SITE = https://github.com/michaelrsweet/mxml/releases/download/v$(MXML_VERSION)
 MXML_LICENSE = Apache-2.0 with exceptions
 MXML_LICENSE_FILES = LICENSE NOTICE
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
