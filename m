Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85107606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 13:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ABQ2MBb0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 570AD60627;
	Mon, 30 Nov 2026 13:04:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JSGCSLt6b0oT; Mon, 30 Nov 2026 13:04:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 351BF6071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796043870;
	b=mkdk6MxtjRp/9roEE+3dpMekzWgL9maNxWRtf8YcVxnMabo/r12kCTngjBcRnKfI/dbd
	 eK3SyCIie3a7sNZsl8utSX1qTqHUGaDiMI+mh9hof9vtPyrXe/rNNdwMEfuM/+NIE14DZ
	 P1JHequBIM+aUYyp5CFKKTVXoYRmRigD0Cpm/1+WFuH3PEaBq8nnxpFoQOxU5EjF+fAgW
	 3KJcYDQQSTVzjXcFGi1XzNyrNQjzitaCxWUnYm3B6dCKwbBx6yFQqc8/pUFvMnUWIZO7f
	 IWxwWv2AQn3Tk0o1qolvMe0+AsQ79eAcex7JewNTAqscJJBiRFaJkVNp4eM6/ALX++w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043870;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QzbAZndOCur/irQIjOimU2VpadgMgIUVt+mYI4BNCbk=;
	b=GzhiOgulqU+2k0gIhoYKibRJ7tTBPA8i6vL+GHdBBNP4KyrsdTbHff9fCoylIwDhc6Ti
	 avA0IqpW5355f8bJiE/Uzt2F91RhojeSD8XVEW7ftXhMEO4EbdeQVho3LZD5kwbsI25Vr
	 Ev1q3Slx9mz8upOOqxIC+xNRV5/D38l8WZuC/VXEsU2MTno00K6sAFIxCjNwxA8YRywA4
	 3sG0x6hwUuBKJRlBT47BWXCdHsGMsEAAUNewnbXNGA/sCeDICKa1YyMDbm8EJAOZNebKq
	 8LK7Hx537CHSJa77EnACRxLkhP6p72OYziN9VYX3qnNuS4xU6rWhqkB/9hH4ZDfNLKg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796043870;
	bh=QzbAZndOCur/irQIjOimU2VpadgMgIUVt+mYI4BNCbk=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=ABQ2MBb0N6dRES2gf/Ny2xn1RJntZwCrfuR0NKoptvuRqnQk6d89/FuIF3e32t41Z
	 ou4c2jkWYMrzP0qf63Blu09qphQxO0jv3xLXU3Z4wusz7oWjkOXXPTix4cAZQ2HYsk
	 hnE7gNLSexCgVkTVLy8h7CKgiPiyCk3q6LFN9jzlFTgv/BfnfxSqFCO1mHUAPaOK83
	 qU+U8tfoJpuaVGb8VamUcwgZYQgnbk0Cl7rW6bZIows+uJ1eEg2EiuhOZnplD6G3+b
	 eY3D11z/2K2NeNnP/kcQJGiFo75IFfnQArDUtvgLpoZkpsqcSBKdISpRMK/k+1mxCu
	 rxE9Eul82bzPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 351BF6071E;
	Mon, 30 Nov 2026 13:04:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DDEF712
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 13:04:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1F64A403F6
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 13:04:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nbvnLW23s8pH for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 13:04:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D1F78403F5
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=thomas.perale@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D1F78403F5
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 13:04:26 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so90328755e9.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 05:04:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796043864; x=1796648664;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jzna8epJ7wuZESuE/sfqth2ZIMf60I4a5xwHTrk7tK8=;
 b=YNQMR/eEmxqLQ0LR/DRFaw1v219wQNuBzh+CQbfqdjIQd6VFrSC4snFf7dshKzLlZ6
 w3eVNHQb6Soh6Ku7i82WRepRRACRlewvJSNVN0zkKzd14nY1ICi/br2uCXohP42cn8XE
 i0xdwN47zV2mxl2PXdtxSRtXAKM+vLNXjA9FMkwL57FyrSZgsqidR4GPiw67ACcy6mdO
 9y7ShOOMVZ9URFNffsAYrZM+WjlhqbN6KcZ24uO1H+cdPJm2BRV4QsG7R3Onk6j/W2bM
 aZv1l7DPkK9w9R0K5a8Wu5s0XiFMc+vadKulHSw/622WK1P+izYHFMAH8c9CE84/7jbv
 /Q+Q==
X-Gm-Message-State: APuU4Z/lFz5DzwFlj9KzXdUmx1ilVRoD9q6Cyraw4AJeQePLUd9FX9XT
 UZcmLKJ1cGi1vLcHavDxmimr664OYRFtShdyZKSa66BPkWsmXhzVxxZfXNSKXzsahmowzOc9u9D
 PhJNg
X-Gm-Gg: AZFdTZduVnysch8j5dVnG/vD6Du2xK5UMk9zoXutnqiNDCKX8y35N5av2I5/6NZDofZ
 dZ+g17rcyB/JeBxdkSFGmzw4e2h3GDsYR2ZHu91l1U/uaW962GW7BPy8Ufu6GiC0gNnzEyTJVle
 QXPv7/bocUa05EaJ7agFmzFZ5jPpaD5NorIHBNxJ+AhsCHhvsZD6NAc5wUgpczULWuFlb0DV+OU
 rLmiszWwrLxsAGibYinKC9dvlz37NPBEN+JpxIJpUNh9f4kIhmMGu8UPUkXBpE0MBxepRbZADQQ
 X3jlSqcgDQpn8QSqiLrn5cKq5Y33zuqFRhR3q93GfjIC4foIrf33LQIBNkPFBjP3ZCW9rbM7rJS
 HCv1IdFHYfrgYulA7w/lYmkUq4kHXBs+HrSefLs+XwBfcDnIWRYX3ZK8qp3c6wREwjJl81M334S
 7TbL12bxxtf+d+FsbbP/OMJws3Otq2wgiQZvqfkMTb6vSBLcBV28BhhxNRGDvZE1A8hPuO7g6st
 qg/iLiBtHX4uJ76bOB4YaBRmUN0Um4Itm2Ok1X4+iNG2nwGTSp83mx879UBQPqRY7Tt0grY1GKv
 SZd4L1v/ROngq30MXdwsNQ==
X-Received: by 2002:a05:600c:19d0:b0:4bb:c483:ecaf with SMTP id
 5b1f17b1804b1-4bbc483edc0mr66780915e9.4.1796043862368; 
 Mon, 30 Nov 2026 05:04:22 -0800 (PST)
Received: from arch ([79.132.229.115]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb905f1489sm633842765e9.0.2026.11.30.05.04.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:04:21 -0800 (PST)
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 14:04:20 +0100
Message-ID: <20261130130420.222096-1-thomas.perale@mind.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 1/1] package/wireshark: security bump
 to version 4.4.20
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Perale via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Perale <thomas.perale@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following security issues:

- wnpa-sec-2026-111 RTSE protocol dissector crash. Issue 21585. CVE-2026-130469.
- wnpa-sec-2026-112 NBAP protocol dissector crash. Issue 21630, Issue 21632. CVE-2026-130468.
- wnpa-sec-2026-114 ERF file parser crash. Issue 21635. CVE-2026-130466.
- wnpa-sec-2026-115 Ascend file parser large loop. CVE-2026-130465.
- wnpa-sec-2026-116 MsgPack and NNTP protocol dissector crashes. Issue 21746. CVE-2026-130464.
- wnpa-sec-2026-117 Android Logcat file parser crash. Issue 21639. CVE-2026-130463.
- wnpa-sec-2026-118 Multiple protocol dissector and file parser hangs. Issue 21747. CVE-2026-130462.
- wnpa-sec-2026-119 IEEE 1609.2 protocol dissector crash. Issue 21640. CVE-2026-130461.
- wnpa-sec-2026-120 Multiple protocol dissector crashes. Issue 21749. CVE-2026-130460.
- wnpa-sec-2026-121 Tektronix K12xx file parser large loop. CVE-2026-130459.
- wnpa-sec-2026-122 IrDA protocol dissector crash. Issue 21658. CVE-2026-130458.
- wnpa-sec-2026-123 Matter protocol dissector crash. Issue 21675. CVE-2026-130457.
- wnpa-sec-2026-124 ERF file parser crash. Issue 21682. CVE-2026-130456.
- wnpa-sec-2026-125 Kafka protocol dissector infinite loop. Issue 21684. CVE-2026-130455.
- wnpa-sec-2026-126 IEEE 1905 protocol dissector crash. Issue 21683. CVE-2026-130454.
- wnpa-sec-2026-127 OpenWire protocol dissector crash. Issue 21676. CVE-2026-130453.
- wnpa-sec-2026-129 Multiple protocol dissector infinite loops. Issue 21752. CVE-2026-130451.
- wnpa-sec-2026-130 Multiple protocol dissector crashes. Issue 21753. CVE-2026-130450.
- wnpa-sec-2026-131 TLS protocol dissector memory leak. Issue 21693. CVE-2026-130449.
- wnpa-sec-2026-132 Exported PDU protocol dissector crash. Issue 21695. CVE-2026-130448.
- wnpa-sec-2026-133 Exported PDU protocol dissector crash. Issue 21702. CVE-2026-130447.
- wnpa-sec-2026-134 ACN protocol dissector crash. Issue 21754. CVE-2026-130446.
- wnpa-sec-2026-135 Multiple protocol dissector crashes and infinite loops, and memory leaks. Issue 21755. CVE-2026-130445.
- wnpa-sec-2026-136 Multiple protocol dissector crashes. Issue 21757. CVE-2026-130442.
- wnpa-sec-2026-137 Multiple protocol dissector crashes. Issue 21758. CVE-2026-130443.
- wnpa-sec-2026-138 Multiple protocol dissector crashes. Issue 21759. CVE-2026-130440.
- wnpa-sec-2026-139 Multiple protocol dissector crashes. Issue 21760. CVE-2026-130439.
- wnpa-sec-2026-140 Dissection engine crash. Issue 21726. CVE-2026-130441.
- wnpa-sec-2026-141 Multiple protocol dissector crashes. Issue 21762. CVE-2026-130438.
- wnpa-sec-2026-142 PROFINET protocol dissector crash. Issue 21745. CVE-2026-130444.
- wnpa-sec-2026-143 Multiple protocol dissector crashes. Issue 21763. CVE-2026-130437.
- wnpa-sec-2026-144 Multiple protocol dissector memory leaks. Issue 21764. CVE-2026-130436.
- wnpa-sec-2026-146 Protocol dissector crashes. Issue 21768. CVE-2026-130434.
- wnpa-sec-2026-147 SCTP protocol dissector heap disclosure. Issue 21712.
- wnpa-sec-2026-148 iLBC audio codec crash. Issue 21779.
- wnpa-sec-2026-149 AMR audio codec crash. Issue 21772.

For release note, see:
https://www.wireshark.org/docs/relnotes/wireshark-4.4.20.html

(alternative to commit 0ef30085a250786b9747a80d1c929f1c00b08026)
Signed-off-by: Thomas Perale <thomas.perale@mind.be>
---
 package/wireshark/wireshark.hash | 6 +++---
 package/wireshark/wireshark.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/wireshark/wireshark.hash b/package/wireshark/wireshark.hash
index b17f4bcf17..4b59e30674 100644
--- a/package/wireshark/wireshark.hash
+++ b/package/wireshark/wireshark.hash
@@ -1,6 +1,6 @@
-# From https://www.wireshark.org/download/src/all-versions/SIGNATURES-4.4.19.txt
-sha1  46c2805407197048d90dc7eac9f0a4a19d13815a  wireshark-4.4.19.tar.xz
-sha256  0499dddc0aeea500bc65196714e1e01097742efbc479a2d67a9a8b5dd57d6d04  wireshark-4.4.19.tar.xz
+# From https://www.wireshark.org/download/src/all-versions/SIGNATURES-4.4.20.txt
+sha1  abe99d7634885b4fc5fdff59727325f5ea5db2f9  wireshark-4.4.20.tar.xz
+sha256  4965dbf1a9565ce1e38114fc1d286beee7faacc9a566fd12d8d951448f16c8dc  wireshark-4.4.20.tar.xz
 
 # Locally calculated
 sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  COPYING
diff --git a/package/wireshark/wireshark.mk b/package/wireshark/wireshark.mk
index c394f85beb..9773d0b919 100644
--- a/package/wireshark/wireshark.mk
+++ b/package/wireshark/wireshark.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-WIRESHARK_VERSION = 4.4.19
+WIRESHARK_VERSION = 4.4.20
 WIRESHARK_SOURCE = wireshark-$(WIRESHARK_VERSION).tar.xz
 WIRESHARK_SITE = https://www.wireshark.org/download/src/all-versions
 WIRESHARK_LICENSE = wireshark license
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
