Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F2B606A330
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aFn2kqKQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMwJ3ZJk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9ACD740E04;
	Thu, 10 Dec 2026 22:39:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9unLBGpEh3a1; Thu, 10 Dec 2026 22:39:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E93C740DE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942366;
	b=fEMQDJg71kq4exls89VudFcffnqQJTVz+MStj7jTqK6bc3lT4bamH7/PK0T3KulR25ia
	 JwKLcgMQUaYfMFONrUzYta6LWCzpj+MFAxvVxS0bYwEtP6VBAorP/XcLSzV6LC+P2mUMs
	 YEqDrqemO/cPt/P+GPRfkqasfCVuURCYv2IWCsDuS6IeQxl149ASbq5gOwfBvheYHdVds
	 gnOqWdz110D3GgH55aAsOn8a3M2I++fu3NFSUO7R0TOZzfpHH0TkL2u5UNUOrTsNA2dD/
	 wg8dbZ8+E4dR1vLUm/6zNPoZeS+9WWCqXCryCYl2IP9Tnn1cK67FgKuTMWP2dx/V78w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942366;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LPFdTCRDQo2l1IG0wcncuWNvnTyCdMmshz7ZQd02Mxc=;
	b=J4dcOaE1D6g0g1uqs6Gc/TZY8c6B/eaaixme0mucfDGFX8IlhRjg7+TU4Ic0HqS7KXXA
	 8M0JyGIrc74X/td519xK9dhq89a58TAY3BiW6qqFRwv1xmf9YxcqoLSxwrWUFsYfK0tNP
	 dg8w2ziRcKZZACP3kNIBDcYt1mY3jQmyBdqzcb8PrtRRZOEsViMCTQwR+Yx7uRpD4o867
	 P4y5nZkINeQXRcMfOxosbPmAwk7oCAuLNMboaRpmQDm7edYBeW9sNL5DYBKWMPrZqwTOL
	 zUVNaCg6JJvEa4kVuyPNHq2ssz/Q7PpvKlwvutui6CLIEibIXacxeXAX4YgGLKRM5rg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMwJ3ZJk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942366;
	bh=LPFdTCRDQo2l1IG0wcncuWNvnTyCdMmshz7ZQd02Mxc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=aFn2kqKQ2Or3PQTspvR5M1ysmYcukqogjCehZGSfep3dOt4Q9BIX5QCsTwHnml0K+
	 Px45tgNJo08yr59NS2xb2aX56jNSB/7GJgrXyV5W6zA/cp8QFDNkm/ijApigOfb03B
	 UeLcdAHXLekuRbUjh3yLtFbZc02FSjyfn94EwpApW2Elt8Ip8Ww+hLGrPKMz/+PODd
	 c5A5DzCSeKuyVu2mIJSbW30GCnd5KWczOIYUjA68zkQ6NZCgYVBx4sSi+qrj+coWxv
	 uwWohwUPhmY+A1lJfo69N/kaa5mgqSHJrZsJD+/fvLLrWi5Wks+lSsAcFcV7ADl9o3
	 oyIB4CkkW39PQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E93C740DE6;
	Thu, 10 Dec 2026 22:39:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EDFB1364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C3F4A40DE1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iZmBGq7ZzKi0 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ACA2440DD5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pMwJ3ZJk
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ACA2440DD5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:18 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-862b090e3c3so216740a34.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942357; x=1797547157; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7msbPMc1zkNDyMclwIgGgccoN1Dc/ZFjEdOdYDkdDDg=;
 b=pMwJ3ZJkUYA8sBdWwFGCQ7l8srmkbTnZyzsdPuj3Z7lamdDsiTDAEZlirnHZBk0nED
 p/48bWO6D2pE0l/skbiFkdoc4MitJhFSJ4FwmHuZAaQcothdYzdQGMEa5+veL00cvwus
 07C2wjop2Jlw4zA5IgQaD14s8h/rPvDPYiN4u8rEio5cNgk1slFLpH66ZkJOZxRm2DbE
 uSZX2RpOBA33M0TtGuMOY3skWY7GRLqT5PiKo1LodFXLWy9DInRbwS3g7oKW+79hh13F
 lsof5BKz7DxsNWzhhukzhKGdi9fLfT3muwN6P/WidXRjcr6CXe/JESRB+Jam/jdOcfpK
 b3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942357; x=1797547157;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7msbPMc1zkNDyMclwIgGgccoN1Dc/ZFjEdOdYDkdDDg=;
 b=vbGVrOkPk8n72qGIIwyxZBegnJEjsEl5HeUBp4tEl4WBr2o/W672uSiBf+FJ9MEV0M
 IWxyPLreNE92KLg5bqRtlH6Qn1Sn58jZvwpCsiKpxd2Q4BgUFuvtJXE+6Zjrq/vmJSJk
 nFWhYxMQ+Yno++Fc9VaDrUzgeiI8ykg+jUqxRbS2yKDIxxyS95BDNwxucMp6WbdOIqwk
 HY8uhFByVckG+AT5B8xVIjTB6Zgj125X9YkhkE7z/KwXUNAdaZnCjKiIWxl2V1Pq6TPY
 LjHmC031XLJdOXCLRBp307RNGzvV5Rt9i1aA71OQ3LFgRt5ZB31eRzkhBWmf78dCB4oK
 MgTQ==
X-Gm-Message-State: APuU4Z+zFdqdgdLc6XBywNQD9IerHLGZBQWoZhs98ptnLW0oGXbHIgn8
 c1GsgRmHeCioBVB6qCdIspNQqVEuO7UFnKJPoWQkkGrDXm1FOXJ7uu6v/hQPxyaKOC4=
X-Gm-Gg: AZFdTZdF9mbGGLSDjQ8BLGim1hcVpPDI55+JReDwvzsaaWFhQHaaImBZvwxj9vxKAdg
 zrIjOSI/Hjgi37LLLmEoY5oEJEMsZ8NW9i+psStzmysABCvzsIWVRTjW2nKNnwKrNbqGaqjFi1t
 +025rlu89xit3zFnXPPrM4K2XRHlQ8qNueM6S8wwCnTVitqcy/xATv5JI0UOuMLy9UtfqloRLZQ
 s8zCDlCDJ4Car04nvtQUA6fxJR4N2pGlbcu8+EZNAxt6pFxNA9RSE85laQAzWJyXpsC50gQenL1
 cQ6RXY1RvMjCO+upkOC8aW6WJe3pnBDMFQ8/tNzrSnRvtzHXdtsDn/k7m/bqb4dipcLUW1DKIku
 IYEIqZK61z4piXiJ1LGa0FVq3Xs72S8tBa45uAYb5fYWJrOYgTL5460Ko+liXjKQS8Lvsll18aB
 4fXP8m0snFK5FTwR60vRYmgYrzkvJM7hBhiAvD9MdJTBSG8jUOe7E0sH95jY/gTZHWi5kjeswOd
 UbNkqd3h/dSmvAwe6TFt6CJ/W50/n1BuHEe6Rt9ttfV9Lt+cdUEoHalCU8UD8z5aw7riRDqoDh5
 1YscLILHYJqCpqvs8aEg7GNu9NgROzyLmh6VR5nK7uADedbzd0Ab6xdR0PiH4Xmx7tHPoLX9bNA
 FR9gz2Jgp/PDJoad4c1t6H77DNA41ymy5sJ987mCnXvM3kanQoMhSGfxWx1v/tjcZ6UGbvE/GWg
 DoU8PGnkt61CB6tviEyUDYAUKH8JcasMx3XB6TSGKfFR05Er/At6OaiZ94g00so68M1uEBaj85n
 L4zUiKRXj8SgMXrqf+y3ihe
X-Received: by 2002:a05:6830:914:b0:862:aca4:1158 with SMTP id
 46e09a7af769-8645bfa85demr1290950a34.22.1796942357469; 
 Thu, 10 Dec 2026 14:39:17 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:38 -0700
Message-ID: <20261210223840.3536640-24-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pymodbus: bump to version 3.16.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Falco Hyfing <hyfinglists@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pymodbus/python-pymodbus.hash | 4 ++--
 package/python-pymodbus/python-pymodbus.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pymodbus/python-pymodbus.hash b/package/python-pymodbus/python-pymodbus.hash
index d0de4f0614..02fa40e76e 100644
--- a/package/python-pymodbus/python-pymodbus.hash
+++ b/package/python-pymodbus/python-pymodbus.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pymodbus/json
-md5  3b5cb50df8ca176257ac699393b802e4  pymodbus-3.16.2.tar.gz
-sha256  64057981fac117ed4b75ea8ef6035369f6ae803247700a5efdf75d76a2be8aef  pymodbus-3.16.2.tar.gz
+md5  e7af70e644d25b96363b351107bcc827  pymodbus-3.16.3.tar.gz
+sha256  4f1c36b764304356e13a74732f85175c5f661aceaa25b7e7dd0faa340ac03a15  pymodbus-3.16.3.tar.gz
 # Locally computed sha256 checksums
 sha256  572a4d6fa7541553f70cc6d494fbcbee7eb7d3f2fbd16080d39b20cccda26f0b  LICENSE
diff --git a/package/python-pymodbus/python-pymodbus.mk b/package/python-pymodbus/python-pymodbus.mk
index d79451b478..d0b15a812e 100644
--- a/package/python-pymodbus/python-pymodbus.mk
+++ b/package/python-pymodbus/python-pymodbus.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYMODBUS_VERSION = 3.16.2
+PYTHON_PYMODBUS_VERSION = 3.16.3
 PYTHON_PYMODBUS_SOURCE = pymodbus-$(PYTHON_PYMODBUS_VERSION).tar.gz
-PYTHON_PYMODBUS_SITE = https://files.pythonhosted.org/packages/44/e8/910c866f041769d323df554835965571b054b10e1a3265427d246c4d2ccb
+PYTHON_PYMODBUS_SITE = https://files.pythonhosted.org/packages/a8/47/968782f74b2c7aaaddd36c42d72a91fa820f764fff26444856926af14fb8
 PYTHON_PYMODBUS_SETUP_TYPE = setuptools
 PYTHON_PYMODBUS_LICENSE = BSD-3-Clause
 PYTHON_PYMODBUS_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
