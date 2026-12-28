Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8CF606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pClShJYv;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OFxSq2ig
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03BF880A7B;
	Mon, 28 Dec 2026 16:10:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id owxVOkNms0Jk; Mon, 28 Dec 2026 16:10:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 280A6809C4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474214;
	b=ethxe6j0Xu5TxrK8uPy1N0fFCkiGaTQ10Pe2x+UVXcMFENTXw2PqNq6OkFIeTMnWk4TA
	 dN8m+RTzMThG5vu6FBN/QeOu+Hc5j2ZNGmC+ln6B2Zys4IHv9YamxWqWBorqWPG3Xlmit
	 s8jTMld0JU6yTbEhJZF8EwZRfKgyh/XkaiaasAQ0WZogimEYNcXQksnHRmuStauZZNnI7
	 qKyhBd4cicCqZ7TiShKjd5voki7Ej3XQRZ0Z1rz+eI+vSjcb8NAQ5rJhKJyVM8yFTdjOX
	 LSOWEWfGWfYBCJxwWCcTdbYzZDwHuHLd9cEuYI1bVehApb46FEMjxvb6UXtMc4uw6VQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474214;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=0Z4FKMPI86YKaBZLr7rD2YmQDKIhG46s6ijTKrFoY34=;
	b=NFTx8cXyvEDFk6d1DVvYRolzXz0yQ6tEjEdAruz6EVwFRDZY5Tx4i36OoML2PpnJq2Rr
	 TEh8gDYuZ/zfPg3Z7uVCiDdOvfFVjIJFKNKTvrnmKJsglMt/28ph7DBPmGzF4O4Zm6Uej
	 gSDk6oSZEmZXgTx9Zeh2h5F6v6RSy88BnFa2sPB/5u0D1BkgBYWBEwopElpbt10sLQLK2
	 jasXscsZQ5FvIaqe/+RHQSsciytqKnFtpVqI7WBviwfX+YSCSsOzM1gENfZElcGUyirTY
	 0EzdWKWsv1jVFSrsrz0bw8v5hmpb0OpiJKbx0namaTCXAa/lPEtovwXf2paqk08S8Kg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474214;
	bh=0Z4FKMPI86YKaBZLr7rD2YmQDKIhG46s6ijTKrFoY34=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pClShJYvMJTdsL4JrldRBPkcuIq4OrTRwMb25Pn8euwKx/mPCZsoRG4SRfj2j+rG6
	 Itj9o1V+dDG3HJTpWd0emXEnjaTIL88DapyxYn673i4wechdZIj4JUG9TMSbfbolRW
	 i7cwhKGnUuFup9tJSyQ2lvAKJFOB8WJ1KQf/Fo8OFqav1fm08KZ/x5fAzZe1m02BUL
	 jtlb7kCBIJ2FalzMtzFh1XvfZcsncWRIwTIPntw0xuI4jXSwevZhM/88WWirF/JrOE
	 UXf22q2J7iW020++gY0RGXiQvkTGa1BCpW/qYCTzR4T3K5CKxxeEVJXRA/JoGqsgqb
	 n2rzAeL1cC0xQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 280A6809C4;
	Mon, 28 Dec 2026 16:10:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D95942FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BEE0640149
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BnoDnyg98Inp for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AEE4140147
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OFxSq2ig
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AEE4140147
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDIXxLFJSFYYXiDIXxZmna; Mon, 28 Dec 2026 17:10:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798474209; bh=3xRH6TG4W/2WOQmY/m8fdWBm8CSiDis78R22ckPM52M=;
 h=From:To:Subject:Date:MIME-Version;
 b=OFxSq2igFpPOGOcKB6KeH78lqh9EGvZSPeZfaYIlGFiJZwocylD5yQRZ3+xuEMqQw
 zIgqKnRCiKDVgVCNmArG53UEuCYNacpIvbho9s4potls9UkjAs1akM+lOaBaAEboLa
 HhuYWcuJNT2WKBXQujR7qE8HEP7CgWUtXz9/FhRtbVzYDVRjQnE8YgBLty/fMwmrkH
 qTrutjIcWbRPQkBhoavdjfN8IoIiqS82IMsvFNg8Q4wGBGXuB2GUPn3FgFa13USTWU
 +WXA2vUQHK3qysy7kTJI6WI96TTPNLg0vzkYWu5tD0WhQEqkxNia1DlkAQWI+M2gPR
 cY4a5m8qcc2Fg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Mon, 28 Dec 2026 17:10:08 +0100
Message-ID: <20261228170951.1736492-05-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfETFxQwDCTk9e4HN6bHdd6YT/QiU8Dws6vSx9GY8q03s3figNY8XSgA7wQVKYJ5g9SdyXUdgQEKbT++QjkU78NZOIMhTkOyJtC1T/kyoRdXI2N97tlGu
 2jGA+CO/MIVdkTP3j36pYmGnezbmGIOs5pB605Ao2bQkQWp5MvrHyEE1PEFnGaJ/Kg4GZ8k5XVSE1z2v+UUPopXtoO2wpVSb+kBUX9DkiUcvA9aeXJjmDWjT
 6meU33yAos17dHjUalSwqzUL4kXQpgzm+HjoF6xO5ysRf/Zcbxq8/H8e7S8rnDmXryI5t3F1y3uv4+UHGWpqrA==
Subject: [Buildroot] [PATCH] package/rtl8188eu: bump to version 2026-12-28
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This version fixes the build with Linux 7.4, which removed ndo_do_ioctl
from struct net_device_ops and changed the cfg80211 key ops to take an
enum nl80211_key_type instead of bool pairwise:

os_intfs.c:1090:30: error: 'const struct net_device_ops' has no member named 'ndo_do_ioctl'; did you mean 'ndo_eth_ioctl'?

Fixes: b13b064aaa1d ("linux: bump latest version to 7.4")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rtl8188eu/rtl8188eu.hash | 2 +-
 package/rtl8188eu/rtl8188eu.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/rtl8188eu/rtl8188eu.hash b/package/rtl8188eu/rtl8188eu.hash
index 39cc6ecc74..6664370afe 100644
--- a/package/rtl8188eu/rtl8188eu.hash
+++ b/package/rtl8188eu/rtl8188eu.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  123bb495c4bc1383a0065d47a58088b6f00e49b240dc253f11751365895449d2  rtl8188eu-3baea5afbb67da6078fe1b4931e44d119bbe15d3.tar.gz
+sha256  e92e8d8dc5ef71bb140d225c15c19c76281f87b712b31d656856a6ef07fdb758  rtl8188eu-627a054e7911baacf6aa1092699f65747a83bd10.tar.gz
 sha256  af8067302947c01fd9eee72befa54c7e3ef8a48fecde7fd71277f2290b2bf0f7  COPYING
diff --git a/package/rtl8188eu/rtl8188eu.mk b/package/rtl8188eu/rtl8188eu.mk
index 37332b95af..aa09d47f63 100644
--- a/package/rtl8188eu/rtl8188eu.mk
+++ b/package/rtl8188eu/rtl8188eu.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-RTL8188EU_VERSION = 3baea5afbb67da6078fe1b4931e44d119bbe15d3
+RTL8188EU_VERSION = 627a054e7911baacf6aa1092699f65747a83bd10
 RTL8188EU_SITE = $(call github,benetti-engineering,rtl8188eu,$(RTL8188EU_VERSION))
 RTL8188EU_LICENSE = GPL-2.0, proprietary (rtl8188eufw.bin firmware blob)
 RTL8188EU_LICENSE_FILES = COPYING
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
