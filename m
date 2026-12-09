Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B43606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HHdyNiZJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NVqrfZUu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A470B6FB62;
	Wed,  9 Dec 2026 18:49:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x5TX7ccdUgcW; Wed,  9 Dec 2026 18:49:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 86CF66FBB7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842086;
	b=OC3xLm7e3FuQatfhwOSGtwITcHhTwH8nEw5o0loXNAowpkX1F9tY3nPugvAOaqRt7CuV
	 8+Q5uOtvKvjeXEVJLW0Fhy/gVkqNqQcPWHYY1XTnXI7QLelTNcV5IFh/0WNAnOLA/j5Fs
	 mhj9BKwYEND1rHsZMHWRXQz/HP/kbZ9HEwXT5I9VMoOEMC56PZxlUxA5JOKTQvt4CmxM+
	 9LHxoGu5d7VWWt7nSnwJUs4w6cPi9E+o5v0pI7TExq1XwCNYvKsK0occcbdWdlXfr8gbx
	 1o6NLi6VwNR6stxpVVYjFSM2PKctO8wNbEXLIPfso2ixwGeD+hhW7qqYjxfXaQrmxvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842086;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=XtfSf3bvXR9Oj0bZvSOE5z77o9GX2Gtg9+F+vSeJrA8=;
	b=ULbevjh9TcMlkInKySNYKMGc8RX/ouObaGsAc9DHGY9PwNcLXU1OMrQDNOzNid7q+jpe
	 On51cDIxd4V++s0IlD9Ks8nC8tVnRY9jpO7+abfIfAxOsANPVD0jA5omppEvtmg4Khzbd
	 FcLYpbfR7u9BVmEHGE9ihLNRUwCBas/xQA9ppYgjm4d5HshJCupBCLFdohQaayOrUBIUo
	 hzPzG6D7+/UBNuXo0LRBaXCxpqZdJWSZWtlDntaUoRcjoEPiFGvTQg/CleoAvNDDnlU29
	 9lFN8SvA3nMvJ4vhSSxZCtFg1dJzPRqGHUsyaqP0G+m8kKHRF3kSBVJaJq9dCkdD90g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842086;
	bh=XtfSf3bvXR9Oj0bZvSOE5z77o9GX2Gtg9+F+vSeJrA8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HHdyNiZJegt2VvHrCH8usFweBvPzm7PQCYBt8rvxyTO/zfnztwyH9UwMfJfjeuKGL
	 eOQ7KLxpd4CEraPFMsnZb1tSZ7v9L27uw7jRfmhm9GAHjyyZkSrLmetXjI5OZyTUuK
	 ABxsaI9y0zZk42wxXEdd/uPzwx6GufnYhp97PmZhOXrSvISGcwP7govKgUYiyAl4NZ
	 yiE2tydXW6/2laCQ9tC1mAlwAgfBUvH+H8s4BSljB7nxg1yxxg5pql61OzJxq8ei1X
	 cAmdbQzRQAs4a3IwlrkRE6o/JzADNyUTclLTW3ooIUaHdwIRXh76p30R9O9DdCZBes
	 9UIhGfkZdbUUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86CF66FBB7;
	Wed,  9 Dec 2026 18:48:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B8E8547A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:48:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AA96983F90
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:48:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U4-9II5aCkoV for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:48:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A90184ADD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=NVqrfZUu
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7A90184ADD
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:31 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhMxK8JWtleFbMhNx0XW6; Wed, 09 Dec 2026 19:47:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842049; bh=zPj75PleU65bYFA75k/MjhxAgqMmCqXXvMcYdjrwHbI=;
 h=From:To:Subject:Date:MIME-Version;
 b=NVqrfZUus826M1hGKST7sp0B546ZPZnP6k4yUYNQQizX3PUXoQpbttcp+BCIZI/HG
 iUmVePUSoS4eiQlrFyvrhhSLPvEk897VcZ+FKmU2M+O2QYfxw/oUd6OQ5ekNI2ajqx
 AbZdqICWLTajkbGDdA5z6wJRY9gqzSHj70lgSZ/5VvKi6RzccmRqicTf9lEXW4AMY6
 oHEzWAJZfutGn7Kf7ux9ybpXtjU/dVn6LXVe8gW8VYElpwJJ2jXTddCofcRL9mvkiY
 G89dNu1lX1cBcr1zpfRFHf2cBqKMf7ONZrCxeZNVPLqsRmm0jwWKmqrDiPOcrriEUq
 WxiwfzpROTqmQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Mike Frampton <mikeframpo@gmail.com>
Date: Wed,  9 Dec 2026 19:47:27 +0100
Message-ID: <20261209184728.16110-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209184728.16110-1-giulio.benetti@benettiengineering.com>
References: <20261209184728.16110-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPjuilz57z1t0ARWe+/94MmLn2+MILEErH5Z1p5zzM2h/8TE4UBOl/XzcZc8hJAYjr7gEUGZN8f/gAUhW8dS1goLJpyvfeerlibMBVokQMLTHbQuc41h
 n6WsraneeffTibJDD2ANZIWUq/r1wGCbcbd3D7M/fYzjPaOKMpKRPC8dhNOJOq6LvCf/dMaBaYWnEdYngW5fboPOjaTLnCN0jz/CAmYxm/C7SSkkkhLX84uO
 Pf5hyZlo/oNaVLmIFOGJfhRx8Z9RnuxbsNfBxdqI4Hyf5apdu6ItVuQZU1AT28zpjhR+23gi4rd4zaxx3Q36gQ==
Subject: [Buildroot] [PATCH 2/2] package/qcom-db410c-firmware: bump to
 version 1036.1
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
	SPF_PASS,URI_HEX,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

r1036.1 is the latest firmware release for the DragonBoard 410c,
also used by meta-qcom. The archive layout is unchanged and the
license file is identical.

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/qcom-db410c-firmware/qcom-db410c-firmware.hash | 2 +-
 package/qcom-db410c-firmware/qcom-db410c-firmware.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/qcom-db410c-firmware/qcom-db410c-firmware.hash b/package/qcom-db410c-firmware/qcom-db410c-firmware.hash
index e8ac31eb39..0bb14fde46 100644
--- a/package/qcom-db410c-firmware/qcom-db410c-firmware.hash
+++ b/package/qcom-db410c-firmware/qcom-db410c-firmware.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  46953b974c5c58c7ca66db414437c0268b033ac9d28127e98d9c4e1a49359da5  linux-board-support-package-r1034.2.1.zip
+sha256  93070f58fa3aa6467baa881935c37c4da2df2a8af3248746931ce3d11a3a1200  linux-board-support-package-r1036.1.zip
 sha256  11e60ad6f83c2a86e40dca374c24230b53650dd3e0adf2e72c15f8cafedc2e5a  LICENSE
diff --git a/package/qcom-db410c-firmware/qcom-db410c-firmware.mk b/package/qcom-db410c-firmware/qcom-db410c-firmware.mk
index 50fc761b27..aaae066f3a 100644
--- a/package/qcom-db410c-firmware/qcom-db410c-firmware.mk
+++ b/package/qcom-db410c-firmware/qcom-db410c-firmware.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-QCOM_DB410C_FIRMWARE_VERSION = 1034.2.1
+QCOM_DB410C_FIRMWARE_VERSION = 1036.1
 QCOM_DB410C_FIRMWARE_BASE = linux-board-support-package-r$(QCOM_DB410C_FIRMWARE_VERSION)
 QCOM_DB410C_FIRMWARE_SOURCE = $(QCOM_DB410C_FIRMWARE_BASE).zip
 QCOM_DB410C_FIRMWARE_SITE = https://artifacts.codelinaro.org/artifactory/clo-549-96boards-backup/96boards/dragonboard410c/qualcomm/firmware
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
