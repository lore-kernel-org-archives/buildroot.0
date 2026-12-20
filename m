Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47D1606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UauGEugT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Oj9ZkFCW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C22326060D;
	Sun, 20 Dec 2026 21:30:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aFBf-0OdCHTR; Sun, 20 Dec 2026 21:30:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D72CD60615
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802253;
	b=T2rqUnMnLKcEQAe6KH0za5DLeGBamuijoq+S9LniyNdp0frTwst5SmOz6xLcMYHYL+NF
	 7ki7oS5XwfOywb4yaW+D8jn5P5fNpSbAmepH2QtUPgisjCU4YRfT8CEsF+3OCWcyoaZq/
	 pnryUNC3y6C3PFQ/3Eez7s0cNKKwvF+XKzskPBAEIPAgkgwAn7CnPJUfuFhgPpyXMvci7
	 /Qb8lgLdmQWNoM3SvDaUXU5TcjZQshQHab5BdgHVeqnsi2VOFAE+j9NbBe01teQVYuBZX
	 ZRPuBUL9iOqavIvIlKWm9Y2UfzxOtqYx4X9+7uz9Ssb4DF/oBPI1mNNbZejcDFPui8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802253;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=qAqS1fDW66dWoSRvACIjTheeQm3DwrKwXYn1kfMJRN8=;
	b=lZC7aOEA7nhErIC7RQufTwyAMjl7AnoZKwLuZxJ1fkPhCmOGFwkcImzSwkjzN0hQrSXJ
	 F4TPlTnYWisOc1sFogauIFOK0kGz+y+kNN6622p6D3ozdyaIMKJrIwYphyjfB1qJDXzdt
	 JOnWBsYMqRNWEvpQtnGpU9mct8Q6UwlZZp9XThi1Bh6ew64cLlrwcafC14QjAFydhcJxX
	 mR2gL6eSw7tsKUn37Ap++WFCeyZ2fVdrCc9qFrPFtFqYz4bPTqiznW4Li0XCQekh5ZTOW
	 Ul7wTXzD91v8PSsrNEZtYMVDiTuDRhCfo6q8JY5tlBmPk6CFgitIGBqTuqMHSoO/8MA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802252;
	bh=qAqS1fDW66dWoSRvACIjTheeQm3DwrKwXYn1kfMJRN8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=UauGEugT2f9RBF0j4wXaZXysbIf5kS/nQIyt7+GFTbj0nny5LtPKCjed5ZCzdYw05
	 9rV9HjY92IdVo36TcCQvVgXVT+CYvmIlvPYUctercTYDn06/SlP7VnrFrljx2vCZek
	 8Lkf/hqBXpU1rL7snNVb2MV4vQ4iAvtx2jmZ1bw02RODFQFvSK7e+3VwixqLTHLmA/
	 KEjpeIldSbFoVvOr8yseTrVi+DHB2mbKOu8aEOSXOPP88hLyyI5hgpWaAcDcASLuGx
	 HrbHj05WkNgxiVeDNd/6Dkm6PgNLBeoOIbvEer5mWJeXJbIm8Tq2Ip3nI32KuieFs8
	 7UuRw01oAMgaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D72CD60615;
	Sun, 20 Dec 2026 21:30:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 20F8E9DF
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 069B24062B
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id whM4vYTNCfUv for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:30:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1AD554062A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=Oj9ZkFCW
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1AD554062A
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802142;
 bh=bCtnoHjnuzGbU9Civp0hiZQC620EPIDFOjIsCLiQJhw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=Oj9ZkFCWPu0LWHadSBe0LXaGKzde/GuTAvKQ/1spmN5hcSi2x7VjP3WJEPQWAaBdU
 QHsQnvWftyYmb7Te7DDYxcG56noQr2xLIeyH9BFbXxNJUuotYh+m30Ag5nWAv5TCmZ
 PZhWcnqz8LKKb3peiDD1zOPpxA4mB3LhMMth52HGZD+M4OkwLJh31wzgbX2Ek6Y9aG
 geUH9D2Dkpf74LCDHW0kicLoWJwz3TxoSjQ35EGy4XpYl1n8tDIqxFYUKM4Se+4Hqy
 Qtyi6a8K2vaG7PBQetMwa4Xz8D2SL4oymc2nPu2c8RnMR2BJneuQLHsIto9oT7AnD1
 WFoOYvg2ZgvpA==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 HabGRQVtw47jJktJ6UgiXjQgdB6XqTjs74zrIdSwLaNdsf3rLAG6/wQlWzfbPZZNnbKhO4bThh0
 2v18M7DjlRCjVIQbEyiRfFKTbyVgwxvjLIpYQSHaB+Gb9gEM8q32609M0neETJNiC6QTeSZrCFq
 sLNBWI7B4rWgA53vQFYknw/aKabpNXJMCw8o9WpxMOObmq3uKgJpfDo35D3pP2AWLjFT4gon+W3
 Z86WkamWKY/86AeoR6oexxYV+zgcPkP8C58nFmFasQffaBoJbhoIM0WcQZV3JH8NY/1tEQ3peiv
 wsHREJwlsBn7lVS825dc3Im4HE9FMHciV2CxWgoX/k9e3hY4b1/ZOSpFrkahXhKRvwgpAOSqKEK
 dQ0zhlRK29M1edfud1hlmOk+Fr1llpSU1gev/gz29EO2DG9k5DdUjBCmQJJx7Jjo+HRnCyYPeds
 migz8Abm6/6wbB/7yHW7Yj1xfmZWUTqsSk5B1U5qZr0YxeDuIc9fqVfL2TYGFi7d5mSmS0lcaQw
 le1ViN9q8ObEGx3VFXsKTTbDYgFOyPH8wjjNoasu43Zw4Wz5Xz4x/3MMox+HflYWsqwiF1xNDLp
 QID+V9G0QDeASrCCSY9JXXgJsbSc2O97E5gZxxkrDQrparD5/8bf3h8e7bL7j2n6SlGeaPZDyqG
 RG1KZj/QsUquOAuU8j2TbIVvgzlDzJa7109Tpa1E736EF6zlbNbKszc4iiu23dmBX
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id B053BA4C2EEA;
 Sun, 20 Dec 2026 22:29:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSg-000000006Fb-35M0;
 Sun, 20 Dec 2026 22:28:58 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:53 +0100
Message-ID: <20261220212856.356252-10-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -----
Subject: [Buildroot] [PATCH 10/12] package/php-xdebug: bump version to
 3.6.0alpha1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 =?UTF-8?q?Herv=C3=A9=20Codina?= <herve.codina@bootlin.com>,
 Nicolas Carrier <carrier.nicolas0@gmail.com>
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

http://xdebug.org/announcements/2026-02-03
http://xdebug.org/announcements/2026-06-08
https://xdebug.org/announcements/2026-09-08

The bump between versions 3.5.3 and 3.6.0alpha1 contains 110 commits:
https://github.com/xdebug/xdebug/compare/3.5.3...3.6.0alpha1

Several of them add support for php 8.6.
Instead of backporting all of them we bump directly to 3.6.0alpha1.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/php-xdebug/php-xdebug.hash | 2 +-
 package/php-xdebug/php-xdebug.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/php-xdebug/php-xdebug.hash b/package/php-xdebug/php-xdebug.hash
index 9149545a6e..c20d60ab4a 100644
--- a/package/php-xdebug/php-xdebug.hash
+++ b/package/php-xdebug/php-xdebug.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  f6daf55a5c7adadb07dd2af25ff78b1cc9b1c58d6cc442a463eba015b678aabf  xdebug-3.5.0.tgz
+sha256  5f464dfbba2f2aec384f9a10cb42cbfb2b3c07274b70491c46080b707271fcde  xdebug-3.6.0alpha1.tgz
 sha256  bc2aee27f3f0806be39e329d284ddbbfb14602a49af261df305dd6122d988eb0  LICENSE
diff --git a/package/php-xdebug/php-xdebug.mk b/package/php-xdebug/php-xdebug.mk
index 85a00d10fb..06a7548ff7 100644
--- a/package/php-xdebug/php-xdebug.mk
+++ b/package/php-xdebug/php-xdebug.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PHP_XDEBUG_VERSION = 3.5.0
+PHP_XDEBUG_VERSION = 3.6.0alpha1
 PHP_XDEBUG_SOURCE = xdebug-$(PHP_XDEBUG_VERSION).tgz
 PHP_XDEBUG_SITE = https://xdebug.org/files
 PHP_XDEBUG_INSTALL_STAGING = YES
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
