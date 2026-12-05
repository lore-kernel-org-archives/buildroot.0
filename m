Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F813606A334
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NxFP4HgX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=EapcMWSj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D62686066A;
	Sat,  5 Dec 2026 09:10:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MBe-AILvgQG1; Sat,  5 Dec 2026 09:10:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3A986065A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796461814;
	b=Uo6jBTmO2K3oSpLmc6xuUpACbztqzJDiYmaV46MeLUFhmYM/gKp/d17fseQEeBLhtPqc
	 /D6GPLFw8bhpS767FnSo9kWTwU0RhPU8ltcWvl8BwT99jqzJ1k0FdcCUf1DctfW8gNpNj
	 NXfeM7WcaEAYcu8KvdvfGYcTAQDKalpxn9VbKRQBfFSpfETrozcmNHJkECMnGEt9CV3eS
	 QQnaf8lMhkAYknHzFzk9KQ8psXj9Q/sDgO0xKsBcjeGdx9g4aNHZYptBLKX3BXBkOXQjz
	 mbGgZj5T3YB97DHymxAAaMIAZPde2QstY36mI7x0A/W0E1nVfNkYob5jS8q1lQ88FhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796461814;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lBZ6dXA+qey17S1D3Kb8NK7UUtur0z/INPNkVex0FLk=;
	b=QmRdis0rZKIqkI2+nMVe+NUcG2HWGpI9VvVMKTU8ab2SXR+xAEVBemhg2eZgq9upp7x+
	 c9HeNQPaR0spkqOv0Ay8xSLaZLenCzaHDC2YguK2uPAVpWEMg2Bhvm0jvgOOnwHk5EHsN
	 hVKJgOdm3C1m9u/9tBFVuv46r4sIRJEDU4XRO9pvU+NhD3vITAZJb9CVNQXnhvI556KDO
	 3MZLtAXsAAVPyUIA1SvrzPhnYfc186qm5lz+CATP3v2grew7rzJHV6p+0/aTRVUKu5k+R
	 v60vwgrfyx724UGdfIWmevFZ6DJjJ2eH7PA47CoLERBMGEanGIfGfKZDs1oFGz4cpGw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796461814;
	bh=lBZ6dXA+qey17S1D3Kb8NK7UUtur0z/INPNkVex0FLk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=NxFP4HgXbRic4MluyoX/TvNJ5PbCVN7rDwhyeRAd9udhNhULFzSGUs4xvyUy76iJh
	 +ulOFrNwsc6oRqIdg+mAlzD6Rk5DBBEUQvTbJq/mB0wNh6IrOtdb2AB3MkJg1WLFDo
	 CGy6vdY9Mt1aLACWm4H2vHZnMiDuZqriwQIQD4mHGxjlhyNVkJ/oXUiJREI3JrMFrF
	 sSakRKgf7KPzPCgoKVRq08eeqOUIbs9eTdsWxoGTXdjGuqPuNHqGip2qSQW9CoRr1F
	 EPWMkFZEKC8yuLnrhG55knsUKzGv8oRZIrdWe6wJNDaigofH09FsN9z42cDOr8EbJt
	 D21Ry2bHQZc6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3A986065A;
	Sat,  5 Dec 2026 09:10:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 660C7158
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:10:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 623F581F23
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:10:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pyOXKtE6nHhL for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:10:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5400281F0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=EapcMWSj
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5400281F0B
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796461809;
 bh=WKjQE7LsX63aXFhKp2/uDI16tu5md9Cr5gSALg7nRvM=;
 h=From:To:Cc:Subject:Date:From;
 b=EapcMWSjLIW/aQGs0atj3C4aH3OiocfXCxpRiLJdEu34hRfq21yeXjmE/eKJHacJ8
 ceD/INz6/C7IR6qscLpDId3Dghl5er0AcDzZ3+y/w+BUQlOB2rVybnfgwvEXs65+s5
 yg5DYRWu386Tiz4xl7xXaxXOvIieKTaTxEuZfTbNIhwUdDM1C6j5rVR0OYSgWgBOKx
 O9FK1zpbBXiDswihtAQ1pU8zYQXwO3ejy5+jYfEy7s+sZmSi+vJyKMwpCR0PXYXvzb
 qy3pHdNETj3OGzzq0GHAxdUujyBKGOp7nbW9Lh7SVdErNkNhWY0Aes3vvTIy/0lQ1K
 bINrz1QiKevxA==
X-KAS-Sym: v3:f51bdf72230551df:g2jM7hdByDYPaNm3hOpFkHRCbLoLo98GvV31sHmfHG3iP
 nS3sP1MYwRHbXkNxk6RSHSYXIiVByttc/tAoJ9DjWmHamfGHBOdAesTTgnUrBo9XU36JQgaO5mM
 Xf1zy+gwaXpPpEe76nWv+1DQgK0OO1h1RNjiOSE7VbR3Bj5GIbk/fJk5kG59Ctt5A7gANTgXSlE
 ywCpCuAbjWF7/4P0MXMXNwOiwY+UvB6xQnW6UJk9q06x9W+agC8sljPkjYBVhzXTtnbzmSwfC8F
 SEnq5+yhNL2mDUP7lwKj9MlzzGtfRmxY5VMWZtXqefPHXjcovcb2mCPuHmbR8TmGoCz4wzxw==:
 +32+wMxLEa0ArbsMCCPJSwJxyAP4ulOZIlcf5DtdMcluwvoIH8tXxzmDWYHDskFgErc2BQPA4kR
 SjdQ0zQn2TXlCsnEKFJE9CGV5GrhVwPykytJgEvqHfvVJAfDXAoWot/jFPQa5W/SLzjJYPRNRTs
 5zl4YriFy+AByRhDVPM9Y9+2nsyx5E1DHCoLbfHhmC4lpn40Ke+odt4RWYN2MBo/n7Zvu/KUxW8
 WEogdLNAT9qHGiVN47IFqWsmcgERjpSE/NKZfY+Wl4GYfZv0On5aRLdKDbMCKvACZ0XrIc5Uvng
 vIRWVUg7vH2zN96cgBB6srT8vce4Fc9qi1GBpY9yMwlzzj5+Gk/9nHcIlUhwyJeeqsbIM6k5Z8U
 k/d5Kvbxr9efCZbMmhuyaOOWJg2KMrbWR51Wuwk0ohxjKOr7b8DERg+q1RmhUSD2OCLPagzmXbK
 YbWnpysv53YOuH9Op1Chyu/FT9dHs5idOs2bOFPRLIZ8AFdSIBhCd7MXHGn7dMzEGabGOkmGOdM
 qU2A8GydX0P5BUc1RuJ4wnsXM1Rkayc90gYHzv35jkF0IoggrTu3sXwIZiMZME1g9MoA3oJVM/g
 7G7C6mp8fDmn624ZSMtA1u8p5PQXaSFF4lNAmYgAg5aP4oJxvZh/epPCD/Mi
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 2FFA1A4C317B;
 Sat,  5 Dec 2026 10:10:09 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:36596)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZlmS-000000002ht-2QwR;
 Sat, 05 Dec 2026 09:10:08 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 10:10:08 +0100
Message-ID: <20261205091008.24818-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/libmicrohttpd: bump to version
 1.0.11
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Will Newton <will.newton@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changelog since 1.0.10:

Thu Nov 19 11:50:38 PM CET 2026
    Fix hang until timeout when epoll() would return exactly
    a full batch of events. Optimize header parsing, resulting
    in non-trivial speed-up for request handling. Both
    issues reported and fixed by Ken Zangelin, thanks a lot!
    Releasing GNU libmicrohttpd 1.0.11. -CG

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/fea618d5841ce7f11c329dc103750be3b64bcf0d

 package/libmicrohttpd/libmicrohttpd.hash | 2 +-
 package/libmicrohttpd/libmicrohttpd.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/libmicrohttpd/libmicrohttpd.hash b/package/libmicrohttpd/libmicrohttpd.hash
index 2515518996..4c16b8b1fa 100644
--- a/package/libmicrohttpd/libmicrohttpd.hash
+++ b/package/libmicrohttpd/libmicrohttpd.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  04bfe8ef75db7d629a33de767599765cecadc56274a39822d5d081030d577685  libmicrohttpd-1.0.10.tar.gz
+sha256  f227a044b75688e449b58ddedf0582255cc562899ff69f173a8ef76439744b4e  libmicrohttpd-1.0.11.tar.gz
 sha256  7399547209438c93f9b90297954698773d4846cea44cde5ca982c84c45952a3b  COPYING
diff --git a/package/libmicrohttpd/libmicrohttpd.mk b/package/libmicrohttpd/libmicrohttpd.mk
index 8756adb4c6..bd1bc3c263 100644
--- a/package/libmicrohttpd/libmicrohttpd.mk
+++ b/package/libmicrohttpd/libmicrohttpd.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBMICROHTTPD_VERSION = 1.0.10
+LIBMICROHTTPD_VERSION = 1.0.11
 LIBMICROHTTPD_SITE = $(BR2_GNU_MIRROR)/libmicrohttpd
 LIBMICROHTTPD_LICENSE_FILES = COPYING
 LIBMICROHTTPD_CPE_ID_VENDOR = gnu
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
