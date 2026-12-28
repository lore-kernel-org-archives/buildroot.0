Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD91606A335
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pkPDWGeD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EQDb2SbF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04AEA405DD;
	Mon, 28 Dec 2026 16:29:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pCSkx67gHW08; Mon, 28 Dec 2026 16:29:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DFE57405FB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798475358;
	b=nUr12XsLB54Dgr0sXkTcmxLWmEpGHcQ0TEylygbMQJU+lmqTkkZ0SwdBUeyKQ5GhWjAK
	 VXBKVvPnbKFmP3wsPCFA1elmJOFNPWFBl/llIZjGJiAE7u12ykqHC5PNZqfqDufA3R45F
	 XLkf2bFJRJx/NOTUPO9BlVNmB8Ezc0+Odb5xqCS7HdQMUhKIQNls3CKHEgFzAu4gs4clg
	 EJAlkkjkRLs1wSZ0aJgZ8R+FIvV+zIJ8j0CC4XWynut0bkn0fnnOYnOpYSvk1ikhONFFi
	 8hjiqcieqDkfqIkeSygpTIwdI/vPEKLjOIGm+fngj5Zy27zxiQvRLOHuBliBikVFkpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798475358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=LD5G/RfAPeGQnG5U/GrhaGRyQLXR0VECPLPYCM++TP0=;
	b=JxPva15i4XoMYPZQOTr7DXxMQrpcDTjl4+mjyfvig6rNu8deLaMd9AqcYlTLBWbXztFP
	 RI8JT3c7Ojg9xCvioAEM0J/dQ4D8315/tBXgz8uA+IRwEf82Vq9rNa4sOoGYwVF6b3mZM
	 S4nwf+4TDZ9i3C6XguRw5gsE3BTGed0Pz72YH3Xn5iJMFtYfy20TJujFdTuBaqcpN6cnw
	 O/+R3qjwwvi7fM2ZHLyyf2EeR30X5zusUPPjb+lVRRE0jCeH6SaxKNkKqTx197N+E69xb
	 4t7acHjdBSYJ4cOnP8395ez4x9DkO7Dhblcdxy9DCV/K3zcW7OllM3EXaY90YeNfNMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798475358;
	bh=LD5G/RfAPeGQnG5U/GrhaGRyQLXR0VECPLPYCM++TP0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pkPDWGeDhOvZ3C9ch+hy+fYh7t3IazMF0LPmgyykA/GiMnAtuuXBOu0TZR9srLeEH
	 AFdSeN3mCzHtIKA5VXFrgl1AmkA88PWrNjFR5B0hmJJj8z42042B22ik5yZxjcUIeu
	 EzRZRZETu7cdmkSwp3sXEWci099pMd5tPt5ymvj+MwfNrKy37VfhXtHr4qmMsEwcSL
	 Dd+V9qEI4rc/tQuf/RVsRPjhzUFyR/ZhCB1nbV/EsoBbIXkUogQrMZeEAJ4s4gNdep
	 D37Zidg6BCQUa6vyx8MLHj1V5FU0z4F1U2SSbapgmQUQIpIkqb1nWUyi4o0xjpauCS
	 9QPcTBelg7BZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFE57405FB;
	Mon, 28 Dec 2026 16:29:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A927243
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:29:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9AB3A80AC2
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:29:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R68sBgDXHrfK for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:29:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D2AF98084A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=EQDb2SbF
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D2AF98084A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:29:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDatxPAAWLOpziDatx6dIy; Mon, 28 Dec 2026 17:29:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798475347; bh=Tr88WukNZwj6f2pgp42tho87jeq25pXhIZKsUtX2cvw=;
 h=From:To:Subject:Date:MIME-Version;
 b=EQDb2SbF/osNCKU6T1Uj+kPCyHMaDSfOxLQNE304jbfl6HZlWxRSpgQZveU4TVcrw
 jmHbyOfnO7/lJDFOSZQ151qR7Yq3ej7tuhukV08ENIy1jlH6DZbfNIHWDjhW1EWXVc
 bwHwdhIuDI9U18Gt2mDCdaykyLu5jljQeGkKid5ZpMKvqECcL1bpBBfFC/5mbhZJo8
 /iGt0+r8wzS1QOiR/NQpy1JWE2isiHm566yhQNmvUUF88fsuxmvUE1ogjJMT1jMJhw
 XdERHJajyiRwN5ic7CQwqmNh6FCljWkZiaBNcr+sjxW0sl7f7Tb5B/BxMDxHsM+2jx
 aYOhm3UoUov5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Louis Aussedat <aussedat.louis@gmail.com>,
 Thomas Perale <thomas.perale@mind.be>
Date: Mon, 28 Dec 2026 17:29:07 +0100
Message-ID: <20261228172856.1749399-11-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFH1TS2EYyljqLcTrClfZ+75uVU+riKu1rSYmLuHLw5VNpXlVwfDr4VXWqN0LVZJzf5HT4G6FwWUZPyHyodcJiEaHYcPJGcKsZLXFodAot5miiL2cMk2
 zUR+wjeoosyic5vd6h38SfhOVBjJdeuZl6iP0h6XLYGaQ5HO9cjoMxnCbxkd0lPvG//pFHIzqifVjreTgT+nr7V8vMcotF/AZuYPeShAtK2592Ka3tNUxDTA
 lqbZOQhk+A/5tpuZ/ohiguA/SWG+mZxaOzAjKe0LbGnHlur8OXG4vOYXNqUEREnSe/Guwq2EcRio1Iv48JsbUyJzQHKEP6Gth+n9FPQzeAtsX50r99lvmFz4
 qgjWuHgP
Subject: [Buildroot] [PATCH 2026.08.x] package/rtl8189es: bump version to
 fix build up to Linux 7.3.0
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the bump of the latest kernel to Linux 7.1, rtl8189es fails to
build, because struct pppoe_hdr lost its zero-length tag[] array in
Linux 7.1 (commit 7717fbb14028 "net: pppoe: avoid zero-length arrays in
struct pppoe_hdr"):

core/rtw_br_ext.c:92:50: error: 'struct pppoe_hdr' has no member named 'tag'

The new version handles this and the other Linux 7.1 changes.

Fixes:
https://autobuild.buildroot.org/results/bddd65577cadf245cc6f1ea35da082f728841441

Fixes: cbe867b895d1 ("linux: bump latest version to 7.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
(cherry picked from commit 588f711cc897997f750554eca2d91ab67d9e93b0)
---
 package/rtl8189es/rtl8189es.hash | 2 +-
 package/rtl8189es/rtl8189es.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/rtl8189es/rtl8189es.hash b/package/rtl8189es/rtl8189es.hash
index 2eaa881d00..218feac40c 100644
--- a/package/rtl8189es/rtl8189es.hash
+++ b/package/rtl8189es/rtl8189es.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  e8beac10341e70779a7699cb806504d84107d59aee2b6c0919b1ffe5f8236bc4  rtl8189es-0a5d04114fac3c9f48a343cb905fbb6a3f9f5df5.tar.gz
+sha256  c65493802f1030756cd6978598819937b0a78f09d1210622c50847c040113848  rtl8189es-f4712611578312fcd67795a0d43d78eb70378238.tar.gz
diff --git a/package/rtl8189es/rtl8189es.mk b/package/rtl8189es/rtl8189es.mk
index 55536a5b59..26d8aee690 100644
--- a/package/rtl8189es/rtl8189es.mk
+++ b/package/rtl8189es/rtl8189es.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-RTL8189ES_VERSION = 0a5d04114fac3c9f48a343cb905fbb6a3f9f5df5
+RTL8189ES_VERSION = f4712611578312fcd67795a0d43d78eb70378238
 RTL8189ES_SITE = $(call github,jwrdegoede,rtl8189ES_linux,$(RTL8189ES_VERSION))
 RTL8189ES_LICENSE = GPL-2.0
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
