Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CA3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 18:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rPuquk2i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=EOLrBZv4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A84B40CC2;
	Thu, 10 Dec 2026 18:57:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c6nYGit-VpTh; Thu, 10 Dec 2026 18:57:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 35E8A40C6C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796929050;
	b=PIVaCYAq8u+gwjcvCvVnhdFcEbUQEGfN1c7XyzmqG9pcHcjE2XmMJQAb5qTQTZUDfK3N
	 EZdHMnpR2jUBTIuxp4M1OFv/Z6KLUPolN7Daml6bOIILKR55SEuMQqew9dMTabKoXIpm9
	 60g9I37d2KH0Z4QaSkeFmrxXZr2gDDSEex+fOk3YUbqpapAXH6nkz7LIZmJf/v9rcdgL0
	 Ty8id4mlRpaN9DP5Awj8hrJr0UOLKKnxbwWWXubROE3jxPmJwz+N7cs7p8eW6OX2TZ5YT
	 XXMSUBSSPSPo0y6jZsTweNYIXPy20Xx8xoSbUvOnFHwiHyWmCKqzMoULl6sGy+h2LTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796929050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ygZXJmWswxIj3b8j3Hr8/g7kLZoG9/Ua7dKwPHCTOGQ=;
	b=PW+34JNuAIseyblIF9VsT4KohwculLK6waOVPJwdMxEbrhkuEvXhUy3gtrpeum+t+VYI
	 6e4hjmvU16MCaXWKh83RXAG92Erac7a0xPcfIQGFigX22QotXEGnH0d5dr6oJO7x9XcC+
	 ipTlKIUiCsFFAUqV1lupfVvmyCbVBMzXuv0iRIEVIHUxXDt3NicMwP8bG46HxLkI2GBg/
	 E+aVndLbfG+r18jLWQRd/pPqf43LkHVhHh+PCpfeD32Tj6/YUrBF+GJnjFBXnnxXXIxVl
	 Bx7P94+SvNsbck6k6wAZ2BmMMk1XUvVwEd4k4ZzH1EY3IpUDqS7FvfbD/EDeyfP9hWg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=EOLrBZv4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796929050;
	bh=ygZXJmWswxIj3b8j3Hr8/g7kLZoG9/Ua7dKwPHCTOGQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=rPuquk2iRFGJAilBTlxyOqumUQrxsV0gJUoQbIkitGtmKAkCaVzpRVdE71LpbeuG9
	 NAiNjeunDBO4Z4AfHpSIizyKhYcCiDKi0w/DyBxWW2ZPh8hjL8uPX6ddZBAL1MIwi4
	 CAQK6tkbRoaZfOAhBOYwJbPVkX+r64sN8xxM2fFzzKKw6s+5clALAXGSsept1n0KIo
	 nCahMSCgJNs5fROWUaB1CYcnuYHBgOkQosnjt8qkJn/9KL11ar40JhG4Ft1V3gIerG
	 zXCyjznX0C3ZQ+X9gqQTi1uNC7+n95u64hjU8AjI1Y+lbpsE/trheDeB7XeqTL/5wg
	 u92QK5gF09hDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35E8A40C6C;
	Thu, 10 Dec 2026 18:57:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E5FC8426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:57:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E336C40BA1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:57:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4wRsZMKIpxWf for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 18:57:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A9E1040BA0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EOLrBZv4
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A9E1040BA0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:57:26 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so22621766b.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796929045; x=1797533845; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Tgm9b3pYSI/xc5oCP/Eyi60ndV/YQjxjv3XFoMrLfWY=;
 b=EOLrBZv4J/Nq7gZCQ8bLjRGZ3QF4x45ff487HxDKzPJomBuu5LmVClaqY7siz9NqWb
 K3Ro35+hE+YTlPcSB461YDKeIIRroze7QUc4g9izGS4HGzKZ/jzBIxXJem157G/gv00O
 HMaTaUlvDHVutK2vLnMEAQT0BmKXZb08/XnC5480GGMZfPy5FQgGEcRlR5ULfJED5g6c
 lq+Ene84S0A3ad/Ngs6QQqfXtq6Vhy5Kdzl5YRZeIn6y9pXCAADYa3TVnY+YGbIMT+M8
 SndxdpJpG57pDeEK1cipOj3DwF9w8rctxidYjgkHNap+W8TkNMbseP/PxnGFwJK6E3sv
 yscw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796929045; x=1797533845;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tgm9b3pYSI/xc5oCP/Eyi60ndV/YQjxjv3XFoMrLfWY=;
 b=uo171/1l8XG5/lbYEykPxISwoTYZVKAMxEtB0VHJi61Ba9lhI/TauVH+RGbvoFQ/mE
 fuYwhmUrkpIckw9K1oQZaJq5a+I6eocw+XSWb+/fnrXW47NZq3zfx72xz0x78OVzOqUG
 wx/HoJCUJmigScYZ0m86fto76k4mOiTk/52Lp0at2R7W+Ryr+hBUM4ycq0+twCGMrUwE
 TXGcJTBRBMrNgH8vdwNoVnzHdreY0RYAYH8RIya7E/a7mmI/Sm9hogEOPPkfnL0JM0d1
 fcUR93j125Wk52MwZGswRwgA7YnBFZ2X8uhPzo29Coj54a/BykHlIJQ6Uxf/492uU6Sh
 tsFA==
X-Gm-Message-State: AB4q+uEN/Ted/7VU+/bmQXJ/ApTZ5ViE3qdM1GDbLOOd7DuxtuqAOsvR
 zjgt5GkvjSCZowlVDecSVmbdpXoDUBXmGh6T8XuLVgfEnRjLAumuNSBOkR7cPg==
X-Gm-Gg: AZFdTZe40SSRZUiHZi8VpHpXXCYt6mEbvDXqe4j942LnALlgcNZJN8Ous6I6c89p/CR
 aoNNKuIi9m4qcJmzktCh1nn0LTj8xxPxIJhvFldaeUlkReUOR/Cbnhr4Gqa0pqkBC9Myd3D6bXR
 EFCf+gxTrPmeNpVKl0nQkDnSjdTQFJP+5i8C9eMPoOEAxALkQIm09FRfh/fu/Id9RUcoi0yl/4X
 Z/jLjcanl0g8PtDAnlLb+P8VZvCSMuSp82yA+mZSOuQGn1BYOt0rqn6KP1XpfKLydK5NUNXaf0n
 F/5UqNimzei3QsIka9p8HCUFn5rvpzjm68523UxFBRJhzmQmPCyH/0HuqfsWLu8XV3vosXRWcow
 cIpMvljxFOppO90sK7iR9koQ4a/m9TD1OjVauDLnJt1rnjjr/Jo0mH7T19u8f3uxEM70Q9bJ0ki
 wYW0tKS1XvtuZJtcN8NlI70YQFzXbZJwl7RqqfFelahArpVtO8VoJZHccovm1wkK7ejpTrRHuo3
 ODMPPAkL524s1g4cW4xmoo22CpisvK1gomhdvZ68/wsBdvR5n5m0V9N9ygwK7odiRz4TIX7FLdL
 doRXctvuKh49ktoTsdB/CaQvVycqNVGWZxCK/6TqDV1c1SmIcBT7zrxdy8/JsPe5YjBsk4+k22J
 OhwlG9fEk
X-Received: by 2002:a17:907:7ba2:b0:c51:40e:847a with SMTP id
 a640c23a62f3a-c55d095ee75mr17168266b.0.1796929044922; 
 Thu, 10 Dec 2026 10:57:24 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bc66desm5124366b.71.2026.12.10.10.57.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:57:24 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 19:57:22 +0100
Message-Id: <20261210185723.3478021-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/swupdate: add optional xz support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

swupdate 2025.12 added XZ decompression (CONFIG_XZ). Its Makefile.deps
sets HAVE_XZ=y when the variable is not passed, so CONFIG_XZ can be
enabled without xz being a dependency of swupdate, and the build fails
unless xz happens to be built first:

  core/cpio_utils.c:21:10: fatal error: lzma.h: No such file or directory

Pass HAVE_XZ and add xz to the dependencies when it is enabled, like for
the other optional libraries.

This issue has been present since commit 4ed01e7ed303 ("packge/swupdate:
bump to version 2025.12"), which brought in CONFIG_XZ. It therefore
affects 2026.08 and later, and the 2026.08.x and 2026.11.x branches.

Fixes: 4ed01e7ed30379b0c1167a2173361269184a3c5d ("packge/swupdate: bump to version 2025.12")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/swupdate/swupdate.mk | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/package/swupdate/swupdate.mk b/package/swupdate/swupdate.mk
index 9d68c3b72c..cf3cb022a2 100644
--- a/package/swupdate/swupdate.mk
+++ b/package/swupdate/swupdate.mk
@@ -157,6 +157,13 @@ else
 SWUPDATE_MAKE_ENV += HAVE_WOLFSSL=n
 endif
 
+ifeq ($(BR2_PACKAGE_XZ),y)
+SWUPDATE_DEPENDENCIES += xz
+SWUPDATE_MAKE_ENV += HAVE_XZ=y
+else
+SWUPDATE_MAKE_ENV += HAVE_XZ=n
+endif
+
 ifeq ($(BR2_PACKAGE_ZCHUNK),y)
 SWUPDATE_DEPENDENCIES += zchunk
 SWUPDATE_MAKE_ENV += HAVE_ZCK=y
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
