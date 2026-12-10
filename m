Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD86606A331
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sdnykKcU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5R4PQU/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6257640DAA;
	Thu, 10 Dec 2026 22:39:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g90OBzBzirdK; Thu, 10 Dec 2026 22:39:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1F67440CAA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942349;
	b=sUvkRFNe/K00hdwH1XXadxxeR/tLWtWKz+h6nwmRDhhsbhfcCErSQL9OXP+GP4wT36VI
	 mROaehJaH4kycp/bDAIu99tj8DzZZ2lglAzZZGn+WU+QqGe/yErP7Euh2Bb95DnXHVX1Z
	 ISCRmaRD+5pMrEf4skaoRnIC/mZNDCoUWdSzNu8BGwIUgaOlu8JUlKJ9JoKzMIppCccp3
	 Em0XlYd7oO7IpeDCCguPJ2jCk7XfuwLi3EFkTxkdYOv4HyfIjMnOJfifiKyr0OOomsb3R
	 bu0WEN9nWaNiSgS8nvdTXushYTh+4myZVkexJQWfyHn831roUw3BSTwKVLWRhKqTsCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942349;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tLquRhauuV+TGaXUT6BddE99arec4f20PhWGsPQJtYI=;
	b=lbZa8DtSSNJkAg0kU32MKuFowEoYCS7tfiC857LyH3WQTkRkHtiGXiS1jwVU6L6Nr74A
	 iMSIMKeGHehvE5uWaTQJB8ACRik0igNSYquv7gl2MOkdMvI9BqjOJm1tO+yU9fnf9wkbJ
	 APlBcAdoyzGYHUsIEjdJZAl9z1E8Ch/q3I8D+xVqj7b0lCcMlykcuztKjtwxACO4AmXEc
	 CgwB+77s7RjPDYANEXQpBe9RfDdBf6yhlEAhczxdbscuTASAmMUjgBwbMzWKciu8Rn/CB
	 aQM1jxodeJYoZLHcZp3Hx+U8fvwK75a4RJsBwHRFZXeK9ZWLe0I4a7VD8iIfU8X/40g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O5R4PQU/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942349;
	bh=tLquRhauuV+TGaXUT6BddE99arec4f20PhWGsPQJtYI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=sdnykKcUTX8MsYlmMabKJcV4iLs/vy5/gnvdS7uV0+emQensWohEujgzXeL5ckVFl
	 eNUF/MUheJ1uqeTwiZ5oGfJuAqnxqpVXSi2fmoclTZ8Aq6xqk7KB6ZntbAFqKhqBLY
	 ApJ1ThTG8E6c0Q0TsybBJWRZZMQogMv5VxTxgwEm0pPwE2M98/ZAYJ2oZhMZwEyI8F
	 7kyFDl8EaHT98dkTbdFLjTCeiYWQgsXl8BWGV0rlif7VWfP3RFFIH3klyUer8PMoil
	 A2y1iod3CU494yB3zRo4NRU0lNWLv0hLrpSPUh0iAFr/03vfESTGICr+8u4R/cHFXA
	 xhiSRHEXEhe4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F67440CAA;
	Thu, 10 Dec 2026 22:39:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 11DCDD3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0021840C6F
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xaqZLnAPLlZy for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F4EE40D49
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=O5R4PQU/
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0F4EE40D49
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:02 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-8629ef8613aso184092a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942342; x=1797547142; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9K6jqA06M880BvO17PsxSrj+5IZXpa1Deh9P6GPCA/Y=;
 b=O5R4PQU/NOzgeGj8QmmXTnvR+lEVsXjAnAnDUYasuN7sGv18GOMdbzcfdOkklyPPEs
 Gdg8HHHBPoBlcG0EA8FbO1sGblfQ2LIgEjQiWer3o6tTuASkAtcbsMry93d4kl29c1/m
 MbCyR3YBdvbWHoUh+/WRCwrPCIgWI5QDLBAHqNQAvbncA+IxapXJPO6U9b3jMzArRpKv
 j0m+lLQAjN3bSKX5GB3HvFnwbpjPRKa4oI7jL7Ln3GCdKbROsxowi+FSuMRHk41FfH5H
 zCj3io/61uWawL3lE4Ef3wXT1N1YE1tWAXPuuBgOCs/Jzqv6x2tQqf6UalXcaqG09of6
 kCjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942342; x=1797547142;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9K6jqA06M880BvO17PsxSrj+5IZXpa1Deh9P6GPCA/Y=;
 b=wlXB6ysGAFd/cz/pG7yvsyAS+WP7gWoDGzzZgt7PKUJX99JPTRxVcKjrClh+AyVYA7
 ACz8PmbMueRse3xsRiELt9Ta79QdNfo5Wh/cOHCHmgb7DJi2yBtqAOjpDJg4c1OWbfe2
 iPM7/xBc4NiDNuj/fXTwHyBLoIkKLhkIy2zDkuKK7mubav/kKBxKM++e6W7hYjB6zVSK
 XozGj8OJqu+fktaaNsn9IVZFY2y4TZ0BJMUIk2IR4SKNfwb040ad0+ej5VtFeaYFrwDz
 mA3AaqH3SOiUeixH98a6AtFsTR2yhJ6rPEascPDTob6fziY8tWig2Ff+C2Ia0XN+IOAK
 SbXQ==
X-Gm-Message-State: APuU4Z/tqxJW9KoXBNY23qTjilw0xPFUbKOQNioFadrirQq3aEB1wDyu
 AbBO9+j8EdcQGffA8+wEMm6PTIpk3a1Tpg8PcFa5cF3pg3G68pszhVELrGGdR846kcs=
X-Gm-Gg: AZFdTZfJufmifQBh0PWCGRq2yJoyqJ8vrvDNkAsHi+A1Gl01D03H1A5sNjyX0K2hvTq
 GkJCfYPdKUM5HgJn2BXUEeJAjkIUqG3jm831x8960xu7llkMIhKnWgptxwhSmHPHxR96EVu10ii
 mY1tE+5Mo+JumoIMXLKVB+ydZShKJxfTB+SiZjBbIikbi6spfXTnjq9OyIoIEz6HBvbB+lv4oZO
 UNqzDdkWpi8NrFdvaG/hSmNimmS01qQ6HZP3XnR9U8oL7ASasPqP1xcMb65WwoXDOwu1hNbmWBx
 2ZmAdxOXhqaPyYrV0aLtMIGjfJ1dGFhITHV9kP2qg+gH+6y0T7KhjcpyTmjl3KUlSM14o6PIte1
 VvE+qHOOekQR941fJkM8zIr9QvaORblwzKsEUoRRYK4BzAfjGqpX8b/e/waDfm3nLFOyflckVaM
 bf69dtxjWyRvkhgVMVW4IiMH+222d5RpE00/a/n7HuWS+yf44id4NvcDEs4SNQXBU1CH90ikTzU
 CcP2HQdiHj4wqP/14T4Gigd92OB++AmOjmMUIkevEDUMYxX+kGgysvzFH2/bLid9SxZl0d76v+y
 nsW9MkBeedJGO1Wf5GNaqwLrUTDC5ttwVrGutCiuNYQjL+Hjb39lX+8fFYjFn8UfS4W91/8P32n
 Z9WpjYTE8QNZjV12TRqrLAbCmTtnGUdCSq/1lxdqbTcx3KzaHsnebwq8jDR1xh/FaieJdUEZIgN
 NN9VcyDIrqoYCziK3uP3tQ1UpqIe7nQyyo1zA++abAt/sLhYCbAhg/YfMGLejkKaldHTBpJIPfm
 ip7MksMoYJOPxHRuJncc5gw
X-Received: by 2002:a05:6830:91f:b0:862:c3f1:6353 with SMTP id
 46e09a7af769-8645bfb2f7emr1244852a34.11.1796942341953; 
 Thu, 10 Dec 2026 14:39:01 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:28 -0700
Message-ID: <20261210223840.3536640-14-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-humanfriendly: bump to version
 10.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 "Yann E. MORIN" <yann.morin@orange.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-humanfriendly/python-humanfriendly.hash | 2 +-
 package/python-humanfriendly/python-humanfriendly.mk   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/python-humanfriendly/python-humanfriendly.hash b/package/python-humanfriendly/python-humanfriendly.hash
index 35f9395325..ffb5cc4b36 100644
--- a/package/python-humanfriendly/python-humanfriendly.hash
+++ b/package/python-humanfriendly/python-humanfriendly.hash
@@ -1,3 +1,3 @@
 # From https://pypi.org/project/humanfriendly/#humanfriendly-10.0.tar.gz
-sha256  6b0b831ce8f15f7300721aa49829fc4e83921a9a301cc7f606be6686a2288ddc  humanfriendly-10.0.tar.gz
+sha256  d3bb27038cff25c78e64cf09b3cd55bc7016f30f8e255d11022cc5883af17784  humanfriendly-10.1.tar.gz
 sha256  4ac48f4117809f2734066150450f120b3bb110ac1d3b32170795e0560dbbc1f5  LICENSE.txt
diff --git a/package/python-humanfriendly/python-humanfriendly.mk b/package/python-humanfriendly/python-humanfriendly.mk
index fcf3b47924..659ecfd300 100644
--- a/package/python-humanfriendly/python-humanfriendly.mk
+++ b/package/python-humanfriendly/python-humanfriendly.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_HUMANFRIENDLY_VERSION = 10.0
+PYTHON_HUMANFRIENDLY_VERSION = 10.1
 PYTHON_HUMANFRIENDLY_SOURCE = humanfriendly-$(PYTHON_HUMANFRIENDLY_VERSION).tar.gz
-PYTHON_HUMANFRIENDLY_SITE = https://files.pythonhosted.org/packages/cc/3f/2c29224acb2e2df4d2046e4c73ee2662023c58ff5b113c4c1adac0886c43
+PYTHON_HUMANFRIENDLY_SITE = https://files.pythonhosted.org/packages/af/9c/22d36cbbf9eeccdd158cffb58e8f2468471fa3e5cf04167d87665481bc92
 
 PYTHON_HUMANFRIENDLY_LICENSE = MIT
 PYTHON_HUMANFRIENDLY_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
