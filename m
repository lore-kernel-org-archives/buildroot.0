Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA67A606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 11:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Sak83uJT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 55E6880C5D;
	Mon, 21 Dec 2026 11:05:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RtNT4HKwlInV; Mon, 21 Dec 2026 11:05:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8119880C55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797851111;
	b=cTHDpPEAX5xic+U4bl7GF5S/pYjkUI/M1f2Lz7p+jy7TxFbMxhmv1JalZDptwo+qJk47
	 pVt5ugZk5Zj9FqWj4MYTuhjDYZMIOVZM11o1nLvC0jVoR/HXDKYsuc8/+tgfrypOJVCDW
	 4KN4SDJ5OzJwXlI/qvWsrDp782sBtQ6XUCAfJJSl8WJZI0VNk+D5H+lNWLFTDoV9FhB/E
	 9QvjqmrBk/v97eTEJsU7Ye/XKGbiqjhuRdrs0yYiiI4MWz9td3Q68U6t5kE6u3q0RrS3+
	 Lkerh566NnXbnv3zJpfgHhoQt83lRBsBZf+vVFQomjN1f6+OY59DfUovf1QTnz1KkXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797851111;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PVCGvuJDIdCsN/spbcSIsHA7RZPCZyW9lyREcl1+1dI=;
	b=KAp9QrmcM3CoDi5u3VboXjz8y8H6MAgzGMLUY9CTphyZb9P61SsWhp0JmEvXywuXPCI0
	 w6xJxKLo/LKlb2xc/bPztNofj8RaSkjnCJmWQ0MAJYs0FeFHx+Z4zQO8JIfEkb2Zg2zlr
	 Q1dAQy7v+Xo6WhMGgAHINmP6ADMGtrmAryFjb4sY5DkR+vdhKFXt5Mpr4wgZ4Iz2z1lRN
	 DfaWTOhrNxpaYwYbAVC0W60SwYprsuggDLYIJP/B5Gwtz9lr9aUf4mvL+Z9UltDRFO8OZ
	 AJTfa7wvEyfltPeiDfQOOagDc/d0cd+99+0759fzhLkn+aeheJijOX2cFBLyKBmrIRg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797851111;
	bh=PVCGvuJDIdCsN/spbcSIsHA7RZPCZyW9lyREcl1+1dI=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=Sak83uJTDEHHe4IspF45I7LUpQMJ+Xfs2HiZc/aGKOf4uBAXFaQiQHKD4QPw6coRa
	 esKRDSYXy+6+lMPDKFESMrUGSsFxnYmly4CoD+ANcoEsADehsSrjNkvDgFOoTxB7de
	 fsYZcNxB4D72Es7xKBpaUUf0duthJp38g1DJYu5fLGjCXpHAb/62yPCo6BmGO/JfXw
	 Xl1M9S+sU6dVQ+R6EIju8ZDaqvIQVX/tlN24kLoZ5NyB7MT/nsy7fp6GRSWy68tS0y
	 E14/iuDPP75RCJn/EJAcsRIr0V8xEd2BTozLrvqdDOdyHPUcz610DkT95ZgMi3dr96
	 ly7amNcFmEzqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8119880C55;
	Mon, 21 Dec 2026 11:05:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EA38D3
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 11:05:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7FB6140585
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 11:05:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lWZpN5aaZwxj for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 11:05:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F07ED403F4
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=titouan.christophe@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F07ED403F4
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 11:05:07 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so26531135e9.2
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 03:05:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797851105; x=1798455905;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fJajLcm6an0WdAjQeOve2WSC+xQNlRuOLKPrLyQwrpw=;
 b=oNcFiIEw2Hyf8WYZAX//WYgJhBEdjUG4AvTZNimcNStOePz+tyAlCQCa+1AqA2sZ2X
 Cq5GQJwNGqAcmgG62OB6xXQpQPqB1bE0SBNMvbdYyvC7aKckNmaADaz4k3Sb6GCyC0Hf
 mT4lY+bg7EDXUtfjKwkZBMLH7UpWRz0ZjFPTLbtQyIw7GbyET/9uIt5zqW6a6Qe8RBax
 uuFoMMyMg46Wg0eXMD4j0egRfLmpsh7KUH0tZkV6N8fkgSnm4TQsK+SbcN/hmaoepWMb
 sd4QUO99BJGHdzl0ZQiSDymfLmpfVtM5feokrdWVaJd/xUWyVfFWR0oKfT+NMNW0Isll
 N4UA==
X-Gm-Message-State: AB4q+uE3/6TpgXu2Wp3M58DocIskeTGY2/thzt60d8OBSHUFNeiK31Ws
 1Z2t983DdQVeZpktdy1TZS1+fWrXDz9XQ+yAJTyGEhncj8lu/XVrd9mf42kTqfMBh8ZlF4aFH3x
 BhS4w
X-Gm-Gg: AZFdTZeibVJTmY29OHIQX+nnuVazX/r0pthzqFC7BZfzhN3LF0KYc3VreBeCWNE8ipe
 C77xxKM5+7M3pIHKj4PODcIV3ggWIit8tC5sYeoay8ZxxON3m9F/mxbEQrUQ9moC1oHjqQiHwQ0
 U4EifIMzpeJLIKPtWaiFC9F4/byH+FZgmG3WejdGQhcXdOiw57o8Qei2uumiLNDniZIMb0k9NGx
 EpzA+ecNgyTgICe6kcFQ0Vpx1F2ilU3ECEb6QmF1mj8Siw/oie7dqYAbY26TMPE90rqkbI5vs8O
 /XzC/dsQzJgCmpjqGnYeTCEHDMQDgZ0vNP2zIt/+5tBVTBzKmZngrIfqJ/GIYQHeaNWPOonE5vM
 +8tSjZb+3r+RDkDAW6k2QVC9nnpgsJCUZ+JuqHpMH0OhkxYifA7R89bS0kqhO4uG7yMzGVuBekI
 Ri8XE9uIP9Z4QhxHhLxsPupR1yAYdWXvK0Q1LhTqeUXFdFOK+2PPgnVCvmzk6Jwm5ZexWi+1MeV
 3JQ+CAc9VQRIYMrUx5kS6DzDidkOXXf5R7nwC+sz6xjBoDuqUIbRhjZlVfq4Eo2hYvNSYDT6zsi
 8uuDRO26AZp62L82hiqH3r5Z3f2PQFcwpMo16u++r1QV1tQ5OVMnTL/Xk7L8U8g=
X-Received: by 2002:a05:600c:1d02:b0:4bc:67b9:d1ed with SMTP id
 5b1f17b1804b1-4bdb2569145mr108004505e9.35.1797851105356; 
 Mon, 21 Dec 2026 03:05:05 -0800 (PST)
Received: from dragon.home ([2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4fe89esm191938355e9.15.2026.12.21.03.05.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:05:05 -0800 (PST)
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 raphael.melotte@mind.be, Titouan Christophe <titouan.christophe@mind.be>
Date: Mon, 21 Dec 2026 12:04:51 +0100
Message-ID: <20261221110451.190759-1-titouan.christophe@mind.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH for 2025.02.x] package/php: security bump to
 v8.3.38
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Titouan Christophe via buildroot <buildroot@buildroot.org>
Reply-To: Titouan Christophe <titouan.christophe@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes the following vulnerabilities:
- CVE-2026-151113
- CVE-2026-150630
- CVE-2024-8928
- CVE-2026-150739
- CVE-2026-150387
- CVE-2026-151070
- CVE-2026-151083
- CVE-2026-150691
- CVE-2026-150690
- CVE-2026-151112
- CVE-2026-150728
- CVE-2026-151055
- CVE-2026-151056
- CVE-2026-128988
- CVE-2026-150185

See the release notes: https://www.php.net/ChangeLog-8.php#8.3.38

(alternative to commit 1f2ede05e0f66e49e887aace08afeda1f48468d2)
Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>
---
 package/php/php.hash | 2 +-
 package/php/php.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/php/php.hash b/package/php/php.hash
index bb2f6c7026..422592be14 100644
--- a/package/php/php.hash
+++ b/package/php/php.hash
@@ -1,5 +1,5 @@
 # From https://www.php.net/downloads.php
-sha256  0237af84478b7a7649d3964153f1b8653d622550b846f56d63062de683fb86bb  php-8.3.37.tar.xz
+sha256  c66ae4a604629c44af9a702a60961053cbc989c3b1796c5d8f525a5a8f0ea415  php-8.3.38.tar.xz
 
 # License file
 sha256  b42e4df5e50e6ecda1047d503d6d91d71032d09ed1027ba1ef29eed26f890c5a  LICENSE
diff --git a/package/php/php.mk b/package/php/php.mk
index 1d8e7d9a19..fbe97db1ea 100644
--- a/package/php/php.mk
+++ b/package/php/php.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PHP_VERSION = 8.3.37
+PHP_VERSION = 8.3.38
 PHP_SITE = https://www.php.net/distributions
 PHP_SOURCE = php-$(PHP_VERSION).tar.xz
 PHP_INSTALL_STAGING = YES
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
