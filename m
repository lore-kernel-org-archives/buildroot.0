Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C5E606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qXSSkWlo;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=kZxn8fRk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 383FE60858;
	Wed,  9 Dec 2026 21:48:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6RcDo4rBVD6r; Wed,  9 Dec 2026 21:48:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1DA7460AEA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852925;
	b=duaXt+c7lt+RgQTSBNeHTC3MUX1MXp6DDI6TChuETBgwQeLFvIMbu+xNvUIpQxczAov5
	 /tOwvCKJ8JxwDjhnjlN/YzpfZSfv5sfEcQ3RtYSji+b2u4y5dk6s9hA52JgHplr7roFDh
	 erG+nKtQ7gx1Di+tKPmzIVId5mGN3iBO9K3LUHn3y92/fWsdjSTCxZOYO7os4aHTq9Id9
	 wixIpJz+y+zUOv/sWb3mXD7I3VtujkMHN4zndtII/K3ggKuQlZf0elQCPFPXvC1CM+r2a
	 YYkzfBcmghT6R6oq8wQ8+GSAERRRuwmM5S90U/+XArv8AiCCtP7lHzP4RsxLOzpkHkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852925;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0ghoit5IX62Pw2cuX9RBA4bfre0LEAgeU4QcawJewNg=;
	b=n/Xox1hjHNMwVlaMQMh95UTwQSdJgdDJBwV+kHmGdrK5ycVamaOvY+/z7t1EWI3u+JCV
	 69c8wQIcSTumEuRY01ESWhpLh2ynMQRcihbXzK3VuZ15dE2saVz0jxs3VEpIMWVlmU3zw
	 OG2WhdoxPMPRznuMe5kfXckpPfxC8i1CruVgGV/1R7pEmTwZ50keNDzoNcwS/9QZZVyjY
	 u1yFt1w2n+BtUrhGw21PUy/03DcTkhcG3o0M0uWeUim/miRQ5P2DKBaDu1UrJ76HjJW4e
	 VcwzttwiYd3CkxENlIwCVJUatZ75GbVCoe8ttMwYmSu0LTOzmsyZmYlLPbGhSJnNPew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=kZxn8fRk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852925;
	bh=0ghoit5IX62Pw2cuX9RBA4bfre0LEAgeU4QcawJewNg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qXSSkWlohqZWoYile81oWCmiKRhtMO0AvSO4FnqCg8tP9Al+8fDcZFbGwzusbBm9c
	 T93kj5chkHmh+P0t6jQoa6h8q3X//qGk8J3sRvuMa+xBlWqu99bkTz/JVge+Egl6kE
	 jNnGibAH36bfA3d2AaSaDmsTsfd5d+hLWWhxtbpuesmb0KcKt95E7FwZf6vbt8WQRN
	 skkwAWvca3mApghLkP7NyQAhYsv83kMo/QTzfqXeW4BtOj6y4GmqCEFXVMSERN8PIp
	 /19ubxNTahQXTOgBUQrqgjmoIBfvMisrddVSNC2nT8FPuZwqK/OT1kiFkhvIEe3luh
	 9nDo/QwFb0yxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1DA7460AEA;
	Wed,  9 Dec 2026 21:48:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 578DB2BD
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:48:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5550E608D6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:48:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M98ql-yjqR3C for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:48:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74CB760858
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=kZxn8fRk
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 74CB760858
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796852917;
 bh=H49fKYUKyUCUOs/PB1q2hzBAfho1PxDNNhK2mm9vSVY=;
 h=From:To:Cc:Subject:Date:From;
 b=kZxn8fRkqeDlry7I2yI3jWZLLExbsX7evoR1dNup6X+iTNVW+kbBGhynjtn5mBQCT
 RIVVByHa/imT39IEssYvIZnTW3cKs4lHiXKPMhGgRlgV50w0GWeEDJX59JCjEHod/S
 ehP2QiuuLgfa9F+mlqlmO9lgVVwdhJzJsXBX1XIWl/01XVE1No/+sKq7r3htOOjR6R
 6A4X5Op6dmaYcn/b54k1E4oyshXBqxhsyEWS3xfYy+I7i7TG+Z79JccVvxorKgd6MQ
 1pkRv5mdHXimdD0L+cVr/4a+anPPiqd/m9sRS6o4r0q4cB4JfkWYAETjx3YVkA4HdN
 iTZaXblZqagTw==
X-KAS-Sym: v3:f51bdf72230551df:M4ZbFC1PMcY7oP2x1oAjFvBpjiYEey0hIy8fAyydb4K48
 zlDEnlnvix7thnUBo23QsOmQzfJqwPwBlbVwTH66SDAwA/BJFcQ1TksLI6x3iHepDPFP0tfMmCi
 aNN6tUTC6MRsrrA+ivd9e8FotETn92G3LSMl08jUBg3fp6OYXS5oENZEuIvLkXeh/qrTjCKIe2b
 lXZY4Cs7mtgK06yME2bjc2tq4yn+bm+cLz8Q2FyFTlcdmie0fTE/H2ZZtQcFmcCOl6uqbFKJ+/L
 aTAylHZpxqZJSz+xlqe1qj7iEnSN7cqG9j/ILbmUqpna7TRZpyZqyULm93VOEQ7vvKQl4vRA==:
 igVi/dibgO+MKQIoWb8/5KJSvoz91Otf9++k0ZGgAMrTugTrTlnFNiI164Y4IcIqKlh5U6Fz1Ma
 ffTRi6xIGgMMoYEu+XZnaqXpgxprPGzLLfVPN1086Kq3LPqvu+h9BQwsKQ7MoxbivPlo2Rm76Ny
 VtexxCivAuL0iAddqv4+kHcrRccFAMg5wQHFUotw/N9IheVEiWwAKq+PaFxd2ejaVVNkTDHtekI
 0N26DLTbvIhUXVzetyzsRwsiWbrqMdj8QBW6x3VotAMrKKA+omlKy3h3MNBXKmvQZlKe7PC0ajx
 ORH4P2twCPGSsQ2hif1JX1hec9Mkst2Xhr56xdhmOpXZrFZD9ZsNV4m68TL1Gqqc+mNiLWDLvL+
 dIM9r0r82M7Ho4hiCrqVeBp79OP97PIWchPf6Zxw0LEpgc+AknfuJNCQK/w+1u8OcvTxZmwM7eo
 dhu29VCrmATkQnRGqSgJLJ4OqSaJpzlKviB8TJE3PG6eWhSkkYLtsWJKX2K2F5TXpQk8sOjKVMu
 ue2NgLc5qYRP3XJjhM00GRbJcl/LtkLXHitI5HF2ww1gFlsMe12Rkk+DfhwlPsxbs1Kxvq0OD+B
 5yy9SSjrwwUeNu6WwKRfBmtcuiOoY72svi5ROG7IK/O7aYk=
Received: from fli4l.lan.fli4l (p5b3a0ee0.dip0.t-ipconnect.de [91.58.14.224])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 9C4B4A4C2EBE;
 Wed,  9 Dec 2026 22:48:37 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:39156)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbPWf-000000003Wq-2pi9;
 Wed, 09 Dec 2026 22:48:37 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 22:48:37 +0100
Message-ID: <20261209214837.3967289-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/dropbear: security bump version to
 2026.95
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://matt.ucc.asn.au/dropbear/CHANGES

Fixes CVE-2026-146431 and other security bugs.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/c831caf306db9575ecdd2083057b5bb1d776a7e9

with the exception of an ICE in target
bootlin-m68k-5208-uclibc/build/dropbear-2026.95/.stamp_built
https://gitlab.com/bkuhls/buildroot/-/jobs/18820712734

which would be fixed by
https://patchwork.ozlabs.org/project/buildroot/patch/20260607130219.1350128-8-jeanmichel.hautbois@yoseli.org/

but this patch is marked as "Handled Elsewhere" in patchworks.

 package/dropbear/dropbear.hash | 2 +-
 package/dropbear/dropbear.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/dropbear/dropbear.hash b/package/dropbear/dropbear.hash
index 3c48dfe958..9e42a80af9 100644
--- a/package/dropbear/dropbear.hash
+++ b/package/dropbear/dropbear.hash
@@ -1,5 +1,5 @@
 # From https://matt.ucc.asn.au/dropbear/releases/SHA256SUM.asc
-sha256  e098034a843699200c8c977a991fff73159735bf795d5f72ef672c41a6b1ae81  dropbear-2026.94.tar.bz2
+sha256  931b8ed5e8f5493951af656bf0e52164e7cc49a073f8942fabb580472680ad36  dropbear-2026.95.tar.bz2
 
 # License file, locally computed
 sha256  a99ce657d790b761c132ee7e0de18edb437ae6361e536d991c6a12f36e770445  LICENSE
diff --git a/package/dropbear/dropbear.mk b/package/dropbear/dropbear.mk
index 63d910b48d..5a97c46064 100644
--- a/package/dropbear/dropbear.mk
+++ b/package/dropbear/dropbear.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-DROPBEAR_VERSION = 2026.94
+DROPBEAR_VERSION = 2026.95
 DROPBEAR_SITE = https://matt.ucc.asn.au/dropbear/releases
 DROPBEAR_SOURCE = dropbear-$(DROPBEAR_VERSION).tar.bz2
 DROPBEAR_LICENSE = MIT, BSD-2-Clause, Public domain
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
