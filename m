Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0352606A331
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 10:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jvvIfx5V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejHjt4qL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8417B80DEA;
	Mon, 14 Dec 2026 10:44:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GIFx1HaTS2ld; Mon, 14 Dec 2026 10:44:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 235E380E0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245071;
	b=MweaSeOXAMtyPW/PuQ0b3c0GDeb74VQkmQxFuoQ00UlVWSmv3TaCnF80i2slZMhvI2cO
	 YPyMlfxd8X1eY8i5jQt4Xm5qNUWaHZAKafvEtVXsbq4Zz1Ec6nOZuGUmyJbdZ+gvchXDE
	 +uOUcZ19z53x3YN8ewsWUI4McHXgcQiJFi1FOnJZcCmQiwzHnSwRW3krcc3u+Z8U5duVi
	 KCPHBQeRLF6C5VzjLQxAgqX2no+WcEStPWXio9eiG1s2yEhsY8tLWPZ8mnm8tmwT4cmgo
	 HyGNtFdaGSKPd9zQdYQnbbY7KZPe5dZNo1cK/3A+mRiFxkHK6Zl9qPG6eBrWZsUqLwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245071;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DhPNYK5m2AVa70y1YwyESGpde6wpE8JAVuuMu2ZFQTU=;
	b=bFAuFiqB3+5PsMxuaXZKlR6Ci95fv0nNtogZiOjhMb4YvWS19dQGkCRtlsWzaUUDzwKl
	 HJ/OPnLfTwvwiIrimwHYBhNM39rrR+rs/KKWMFoVyYz3wypdTQGKucc4ZvyHg5VrIhaal
	 KkYlk8oNjQHMg1uDimOWpRs2knzEFwyX84Yg3Vi5xHUcAkYHFc7y/n3zDbu9lavDqNh0Q
	 7ZJFpw2ujaRyO1VQtdzXVG5FxhhC3CpQMJO1wyM5UHu29/SNRzp2EMtk2Hztr1LckvYVS
	 BnMWp9Rjoj2eDsKqPN6Q74pii9avG/XO/rI9BJ0WfjkKZFC/R9JhNJtWtHFe3fo1Pnw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797245071;
	bh=DhPNYK5m2AVa70y1YwyESGpde6wpE8JAVuuMu2ZFQTU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jvvIfx5Vy6MZw4lIPGtpriVkElz0uv9db30/1ruiHkl9+5DiONewbiHxLFuLJhAHU
	 +waBkbqX4OXHakk6Z2woGD5fG6A2/VltpUDFbJi4gzEZ79OYDXa+LM+jimnX+U3bPl
	 WWDywSttUgEbZd7SOJnQpTmAXI3oqd+BC2gsYHRjoq+ZiCFT8AVpwUUf3dzOl0yfTL
	 laraaWq4I+96sg+YYVO71xkS1GLez/CoKAtuE2NBrPGZARHSZxIql5NNp6VSV0Orbx
	 Tulq3T6wDDH3WsqnFmnTvDgDHtWKWjMzrop0UOJomtsnUNybjVmCHtBFbgNX0YRAQC
	 Ly8cs2YqMp/Rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 235E380E0B;
	Mon, 14 Dec 2026 10:44:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 429E8D3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:44:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 34401401F4
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:44:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aFSvMGWJYCn7 for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 10:44:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 17D09401CC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com;
 envelope-from=shirokovalexs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ejHjt4qL
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 17D09401CC
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:44:27 +0000 (UTC)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6b87408c797so4515089a12.1
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 02:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245066; x=1797849866; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1L8J5Z1CQdLnWUwqcdh4knCP+nWZpRMIg8t4nmCQfLQ=;
 b=ejHjt4qLn0xPhTTvGNc6J7rpvuo0zk4HUZRw7dDJJIoyd+SKjkakkTxUlV6meSwmEZ
 yMl2VwJpXGc7MUytvtv37kyhsr6d5xsUH9d/yc0zpcmzqMMrzor90VnI7LbqszJhFCRI
 q63wJ3k95BxHesfSIPN3USTF8Q/Zlgvr42DX49T8PygCRwsHSabB18EGmIlQCoQytdnm
 jeoEXsfRwTGHRBGaZONZ6sGKmaSgdYySf0U952UHSZa5UrFImHZXKF1Le3MAstDvO5gn
 8Aj+nLMj58EnHIEvdn9RrOnvQN9FyOfej5m/JQ0v0oLMV6wRgMUdgs/jygB/kUQ2H7WG
 JX9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245066; x=1797849866;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1L8J5Z1CQdLnWUwqcdh4knCP+nWZpRMIg8t4nmCQfLQ=;
 b=aFy4ZmDEGvR6sjui6JM2CwCN8To3M29DeOR6gwUp7n26FUVQDcnfiM5r+gA2HdlV73
 Lz73EstWgjDibZdPLBZwcbJlmFcHwhXZZZB5H9VUbokOpUqq9UWOlTh4UDqEbo+B65rl
 NhMWGZ/MmYmUMmHp2L8YxcJz1zLWGIKb8ic4NlUs/uxpWm4X4Wo304zDW8tWyq0AW3nu
 YWeEaF27b8EUEMM5lEdYqA2rXzy9WOLYyEp/nhfx/q14R7YalTcWf6/fhoXNV9es5lbo
 7bhLMYaAQolgoZt9hKrZNibbzvGY89J/gmMixSDDEYdEU7vaTEL9Dafr2MrYpRpSFrte
 j8iQ==
X-Gm-Message-State: AB4q+uGhvCHhUa2A1LZS/4lviXisuywyck28Uy4hBAo8nVqa5v8TvxkU
 5HMsMO0qBvS9DX0qtqNQbgNBQRig+SldxGIT/VqZYJfauPVWoAhWGlg9Y4oe
X-Gm-Gg: AZFdTZfkoZ0NZ6Ye1bBNxBberw+qrKQrSvBoG2ax9MyCPUbNGiYnw17bVCD8IaHacaS
 RxulVQixVIGahArsCg6G/1mRzajOi0BwkLKn+tMRxeySk5hiFhO0MKslIIeP0ey+6rcS1KKa4aR
 Oi3GMoCIm9krD42H0en6/11wjRJ1yBBKN7Ow1zqHnos2g9Fe2JbSLS/JVYZeGtqVTN/UdelWpWV
 aCEv4dL1HShIdQrCbks1gAzpd3tS9glOz5vS71DqoU//U0+Q9N/yF/FM9RWZG6+ZuAN/U2SONpn
 48/L/cDeyZnBSkilKhBf1AozJ4i/G/l6Ili/9b5RW0cxtuKjXuxmgePnj/xUjgSCqS/QbUy9yFG
 TN1Fcf7mPdhtcyKCUGjLlKIjFbbNF6XB2QXBzPnY52lEPLm32kSc5HWHlMpEEXFRkExzte/i++O
 gtK7q1PnTWU+IAyiAvviX794QyPtoazXxpVZ4kUFvQ15By8byz05zEe5GV5BRavCZz0+0b5hghA
 Y1RRbtfglQoDBB1Hnk7iGEWsZRogQqO+U1GqShvr6VlobBEV7pS6F8po0tmSIt/+OZsYgilxWul
 zXNeMkVEKQQr6bOTNlZtUxYuMdTGwz1YzmTYSrQ/f/jYnK0BNJk=
X-Received: by 2002:a05:6402:370d:b0:6ba:6fc6:b27 with SMTP id
 4fb4d7f45d1cf-6c36cc3aea4mr3167676a12.16.1797245065559; 
 Mon, 14 Dec 2026 02:44:25 -0800 (PST)
Received: from devhost1 (77-236-0-65.static.play.pl. [77.236.0.65])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40e0faa0dsm2010056a12.32.2026.12.14.02.44.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:44:25 -0800 (PST)
From: Alexander Shirokov <shirokovalexs@gmail.com>
To: buildroot@buildroot.org
Cc: Alexander Shirokov <shirokovalexs@gmail.com>
Date: Mon, 14 Dec 2026 11:44:07 +0100
Message-ID: <20261214104422.400236-1-shirokovalexs@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/broot: bump to version 1.63.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changelog: https://github.com/Canop/broot/blob/v1.63.0/CHANGELOG.md

Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>
---
 package/broot/broot.hash | 2 +-
 package/broot/broot.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/broot/broot.hash b/package/broot/broot.hash
index bfe724c3c1..3879a81677 100644
--- a/package/broot/broot.hash
+++ b/package/broot/broot.hash
@@ -1,3 +1,3 @@
 # Locally generated
-sha256  053931463684c7f5b912c1b55b1bf49dbb325dd4cc45c5995b45ff476da41381  broot-1.62.0-cargo6.tar.gz
+sha256  fe791e4e6f31bd0101c3c3dc272c660324cd91883d2e55d6103b5d8453c4ebc4  broot-1.63.0-cargo6.tar.gz
 sha256  89461664ce2aee7d80ea8fba7118fe7abd490d76ba435cf1d81d3128e060711f  LICENSE
diff --git a/package/broot/broot.mk b/package/broot/broot.mk
index c979c2de51..532e7b3add 100644
--- a/package/broot/broot.mk
+++ b/package/broot/broot.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-BROOT_VERSION = 1.62.0
+BROOT_VERSION = 1.63.0
 BROOT_SITE = $(call github,Canop,broot,v$(BROOT_VERSION))
 BROOT_LICENSE = MIT
 BROOT_LICENSE_FILES = LICENSE
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
